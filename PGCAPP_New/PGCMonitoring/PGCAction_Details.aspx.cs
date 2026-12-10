using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGCMonitoring
{
    public partial class PGCAction_Details : System.Web.UI.Page
    {
        PGCGen gen = new PGCGen();

        private static readonly HashSet<string> ValidTpTalukCodes =
            new HashSet<string>(StringComparer.Ordinal)
            {
                "1501001", "1501002", "1501003",
                "1501004", "1501005", "1501006",
                "1501007", "1501008", "1501009"
            };
        string Page_Token = "";
        private void AssignCSRFToken()
        {
            //Create a unique and random string
            string CSRF_Token = System.Guid.NewGuid().ToString();

            //First get the current page name
            string page_name = System.IO.Path.GetFileName(System.
                Web.HttpContext.Current.Request.Url.AbsolutePath);

            //Create the name of the session variable for the current page
            //string page_token = page_name + "_ID";
            Page_Token = "PGCMonitoring_" + page_name + "_ID";

            // Assign the CSRF token  to the session variable.
            Session[Page_Token] = CSRF_Token;

            //Finally assign the CSRF token to a hidden field
            hidCSRF.Value = CSRF_Token;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsValidTpMonitoringSession())
            {
                Session.Clear();
                Response.Redirect("~/SessionExpires.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            if (!IsPostBack)
            {
                PGCno.Value = "0";
                Page.Form.Attributes.Add("enctype", "multipart/form-data");
                Session.LCID = 2057;
            }

            if (!IsPostBack)
            {
                AssignCSRFToken();

                // Display the one-time success message after the save redirect.
                if (Session["PGCMonitoring_PGCActionDetails_SaveSuccess"] != null)
                {
                    Session.Remove("PGCMonitoring_PGCActionDetails_SaveSuccess");
                    ScriptManager.RegisterStartupScript(
                        this,
                        this.GetType(),
                        "PGCMonitoring_PGCActionDetails_SaveSuccess",
                        "alert('Action Details updated Successfully. ...');",
                        true);
                }
            }
            else
            {
                AssignCSRFToken();
            }
        }

        private bool IsValidTpMonitoringSession()
        {
            string[] requiredSessionKeys =
            {
                "isAuthenticated",
                "Statecode",
                "Distcode",
                "Talukcode",
                "Deptcode",
                "Offcode",
                "loginid",
                "Utype",
                "AuthToken",
                "ParentURL"
            };

            foreach (string key in requiredSessionKeys)
            {
                if (Session[key] == null ||
                    string.IsNullOrWhiteSpace(Session[key].ToString()))
                {
                    return false;
                }
            }

            bool isAuthenticated;
            try
            {
                isAuthenticated = Convert.ToBoolean(Session["isAuthenticated"]);
            }
            catch
            {
                return false;
            }

            if (!isAuthenticated ||
                Session["Statecode"].ToString() != "15" ||
                Session["Distcode"].ToString() != "1501" ||
                Session["Deptcode"].ToString() != "4" ||
                Session["Utype"].ToString() != "7")
            {
                return false;
            }

            string talukCode = Session["Talukcode"].ToString().Trim();
            if (!ValidTpTalukCodes.Contains(talukCode))
                return false;

            HttpCookie authCookie = Request.Cookies["AuthToken"];
            string sessionToken = Session["AuthToken"].ToString();

            if (authCookie == null ||
                string.IsNullOrWhiteSpace(authCookie.Value) ||
                !string.Equals(sessionToken, authCookie.Value, StringComparison.Ordinal) ||
                sessionToken.Length != 128)
            {
                return false;
            }

            string configuredHosts = ConfigurationManager.AppSettings["ParentURL"];
            string sessionHost = Session["ParentURL"].ToString().Trim();
            string currentHost = Request.Url == null ? string.Empty : Request.Url.Host;

            if (string.IsNullOrWhiteSpace(configuredHosts) ||
                string.IsNullOrWhiteSpace(currentHost) ||
                !string.Equals(sessionHost, currentHost, StringComparison.OrdinalIgnoreCase))
            {
                return false;
            }

            string[] allowedHosts = configuredHosts.Split(
                new[] { ' ', '\t', '\r', '\n', ',', ';' },
                StringSplitOptions.RemoveEmptyEntries);

            return allowedHosts.Any(host =>
                string.Equals(host.Trim(), currentHost, StringComparison.OrdinalIgnoreCase));
        }

        private bool IsApplicationAssignedToCurrentOfficer(string pgcNo)
        {
            if (string.IsNullOrWhiteSpace(pgcNo) ||
                pgcNo.Length != 14 ||
                !Regex.IsMatch(pgcNo, "^[a-zA-Z0-9]+$"))
            {
                return false;
            }

            using (SqlConnection con = new SqlConnection(
                ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
            {
                using (SqlCommand cmd = new SqlCommand(@"
            SELECT COUNT(1)
            FROM dbo.pgc_details
            WHERE pgc_no = @Pgcno
              AND state_code = @Scode
              AND district_code = @Dcode
              AND action_dept = @Deptcode
              AND Taluk_code = @Talukcode
              AND pgc_status = 'P'
              AND SUBSTRING(pgc_no, 1, 1) = 'P';", con))
                {
                    cmd.Parameters.Add("@Pgcno", SqlDbType.VarChar, 14).Value = pgcNo;
                    cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2).Value =
                        Session["Statecode"].ToString();
                    cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4).Value =
                        Session["Distcode"].ToString();
                    cmd.Parameters.Add("@Deptcode", SqlDbType.SmallInt).Value =
                        Convert.ToInt16(Session["Deptcode"]);
                    cmd.Parameters.Add("@Talukcode", SqlDbType.VarChar, 7).Value =
                        Session["Talukcode"].ToString();

                    con.Open();
                    return Convert.ToInt32(cmd.ExecuteScalar()) == 1;
                }
            }
        }

        protected void Cmd_Close_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/PGCTP/TPMainPage.aspx");
        }

        protected void Cmd_Save_Click(object sender, EventArgs e)
        {
            Session.LCID = 2057;
            if (txt_ActionDetails.Text.Length == 0)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Enter Action Details ....')", true);
                return;
            }
            else if (CheckSpecialChars.checkChar(txt_ActionDetails.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Action Details should not contain Special Characters....')", true);
                return;
            }
            else if (PGCno.Value=="0" )
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select PGC....')", true);
                return;
            }
            else if (!IsApplicationAssignedToCurrentOfficer(PGCno.Value))
            {
                ScriptManager.RegisterStartupScript(
                    this, this.GetType(), "alertmessage",
                    "alert('This application does not belong to your taluka or is no longer pending.');",
                    true);
                return;
            }
            else if (Stat.SelectedValue == "0")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select Status....')", true);
                return;
            }
            else
            {
                Session.LCID = 2057;
                try
                {

                    using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                    {
                        SqlCommand cmd = new SqlCommand("TP_PGCActionDetails_Insert", con);
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2).Value = Session["Statecode"].ToString();
                        cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4).Value = Session["Distcode"].ToString();
                        cmd.Parameters.Add("@Deptcode", SqlDbType.SmallInt).Value = Convert.ToInt16(Session["Deptcode"]);
                        cmd.Parameters.Add("@Talukcode", SqlDbType.VarChar, 7).Value = Session["Talukcode"].ToString();
                        cmd.Parameters.Add("@Pgcno", SqlDbType.NVarChar, 14).Value = PGCno.Value;
                        cmd.Parameters.Add("@Actdet", SqlDbType.NVarChar, 3000).Value = txt_ActionDetails.Text;

                        MyFileUpload fupload = new MyFileUpload();
                        fupload.MyFile(FileUpload1);
                        if(FileUpload1.HasFile)
                        {
                            //Response.Write("file type=" + fupload.getFileType() + "\n");
                            //Response.Write("file size=" + fupload.getFileSize() + "\n");
                            //Response.Write("content type status=" + FileUpload1.PostedFile.ContentType.ToLower().Equals("application/pdf") + "\n");
                            //Response.Write("content type=" + FileUpload1.PostedFile.ContentType.ToLower() + "\n");
                            //Response.Write("Is file=" + FileUpload1.HasFile + "\n");
                            if (fupload.getFileType().ToLower() == ".pdf" && FileUpload1.PostedFile.ContentType.ToLower().Equals("application/pdf") && fupload.getFileSize() < 1048576)
                            {
                                //if ((fupload.getFileSize() > 1048576))
                                //{
                                //    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('File size should be less than 1 MB')", true);
                                //    return;
                                //}
                                // to check pdf file header to know whether actual file is pdf or not
                                System.IO.BinaryReader r = new System.IO.BinaryReader(FileUpload1.PostedFile.InputStream);
                                string fileclass = "";
                                byte buffer;
                                buffer = r.ReadByte();  // first byte
                                fileclass = buffer.ToString();
                                buffer = r.ReadByte();  // second byte
                                fileclass += buffer.ToString();   // byte1+byte2 in string form
                                //  r.Close();   
                                //208207  =  .doc;  7173   =   .gif;  255216   =   .jpg;  6677   =   .bmp; 13780   =   .png;  3780 =.pdf  
                                if (fileclass != "3780")  // pdf
                                {
                                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Upload only PDF file.')", true);
                                    return;
                                }
                                else
                                {
                                    cmd.Parameters.Add("@Scanned_Image_Path", SqlDbType.VarChar, 300).Value = PGCno.Value + fupload.getFileName();;
                                    cmd.Parameters.Add("@Scanned_Image_Type", SqlDbType.VarChar, 50).Value = fupload.getFileType();
                                }
                            }
                            else
                            {
                                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('File should be pdf format with Less than eqaual to 1MB only..')", true);
                                return;
                            }
                        }
                        else
                        {
                            cmd.Parameters.Add("@Scanned_Image_Path", SqlDbType.VarChar, 300).Value = "";
                            cmd.Parameters.Add("@Scanned_Image_Type", SqlDbType.VarChar, 50).Value = "";
                        }
                        cmd.Parameters.Add("@PGstat", SqlDbType.VarChar, 2).Value = Stat.SelectedValue;
                        cmd.Parameters.Add("@createdby", SqlDbType.VarChar, 50).Value = Session["loginid"].ToString();
                        con.Open();
                        cmd.ExecuteNonQuery();

                        if (FileUpload1.HasFile)
                        {
                            string basepath = ConfigurationManager.AppSettings["ActionFilesPath"];
                            string fname = PGCno.Value + fupload.getFileName() + fupload.getFileType();
                            string FilePath = Path.Combine(basepath, fname);
                            if (!(fname.IndexOfAny(Path.GetInvalidFileNameChars()) > -1) && FilePath.StartsWith(basepath) && !(FilePath.IndexOfAny(Path.GetInvalidPathChars()) > -1))
                            {
                                FileUpload1.SaveAs(FilePath);
                            }
                            else
                            {
                                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Problem in Document Filename/Path...')", true);
                                return;
                            }
                        }  
                    }

                    // Inserts Success attempts into Login_Activity_Details
                    //using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                    //{
                    //    SqlCommand cmd = new SqlCommand("Login_Activity_Details_Insert", con);
                    //    cmd.CommandType = CommandType.StoredProcedure;
                    //    cmd.Parameters.Add("@Lid", SqlDbType.VarChar, 50).Value = Session["loginid"].ToString();
                    //    cmd.Parameters.Add("@activity_date", SqlDbType.DateTime).Value = DateTime.Now;
                    //    cmd.Parameters.Add("@activity_code", SqlDbType.SmallInt).Value = 10;
                    //    cmd.Parameters.Add("@Client_IP", SqlDbType.VarChar, 50).Value = gen.getIP();
                    //    cmd.Parameters.Add("@Client_MAC", SqlDbType.VarChar, 50).Value = gen.getMac();
                    //    cmd.Parameters.Add("@Action_On", SqlDbType.VarChar, 200).Value = "PGC Action of  " + PGCno.Value;

                    //    con.Open();
                    //    cmd.ExecuteNonQuery();
                    //}

                    //Login Activity Details History record                
                    string strActionOn = "Action on PGC: " + PGCno.Value; 
                    gen.LoginActivityInsert(Session["loginid"].ToString(), 10, strActionOn);


                    // Post/Redirect/Get: store a one-time success message and redirect
                    // so refreshing the page issues a GET instead of resubmitting this POST.
                    Session["PGCMonitoring_PGCActionDetails_SaveSuccess"] = true;
                    Response.Redirect(Request.RawUrl, false);
                    Context.ApplicationInstance.CompleteRequest();
                    return;

                }
                catch (Exception ex)
                {
                    MyErrors err1 = new MyErrors();
                    string a = "USER NAME: " + Session["loginid"].ToString() + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
                    string errno = err1.Err_Insert(a);
                    Session["ErrNo"] = errno;
                    Response.Redirect("~/ErrorPage.aspx");
                }
            }
        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    string hpgcno = GridView1.SelectedRow.Cells[1].Text;
                    if (!IsApplicationAssignedToCurrentOfficer(hpgcno))
                    {
                        PGCno.Value = "0";
                        ScriptManager.RegisterStartupScript(
                            this, this.GetType(), "alertmessage",
                            "alert('This application does not belong to your taluka or is no longer pending.');",
                            true);
                        return;
                    }
                    if (Regex.IsMatch(hpgcno, "^[a-zA-Z0-9]+$"))
                    {
                        PGCno.Value = hpgcno;
                    }
                    SqlCommand cmd = new SqlCommand("PGCDetails_Select", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@Pgccode", SqlDbType.VarChar, 14).Value = GridView1.SelectedRow.Cells[1].Text;
                    con.Open();
                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataSet dt = new DataSet();
                    dt.Clear();
                    sda.Fill(dt, "PGCDetails_Select");

                    DDL_State.DataSourceID = "SqlDataSource1";
                    DDL_State.DataBind();
                    DDL_State.SelectedValue = Server.HtmlEncode(dt.Tables["PGCDetails_Select"].Rows[0]["state_code"].ToString());

                    DDL_District.DataSourceID = "SqlDataSource2";
                    DDL_District.DataBind();
                    DDL_District.SelectedValue = Server.HtmlEncode(dt.Tables["PGCDetails_Select"].Rows[0]["District_code"].ToString());

                    DDL_Taluk.DataSourceID = "SqlDataSource3";
                    DDL_Taluk.DataBind();
                    DDL_Taluk.SelectedValue = Server.HtmlEncode(dt.Tables["PGCDetails_Select"].Rows[0]["Taluk_code"].ToString());

                    bool isBagalkot = DDL_State.SelectedValue == "15" && DDL_District.SelectedValue == "1501";

                    HobliRow.Visible = !isBagalkot;
                    PanchayatRow.Visible = isBagalkot;

                    if (isBagalkot)
                    {
                        DDL_Panchayat.DataBind();

                        string panchayatCode =
                            dt.Tables["PGCDetails_Select"].Rows[0]["Panchayat_Code"].ToString();

                        if (DDL_Panchayat.Items.FindByValue(panchayatCode) != null)
                            DDL_Panchayat.SelectedValue = panchayatCode;

                        DDL_Village.DataSourceID = "SqlDataSource11";
                        DDL_Village.DataBind();
                    }
                    else
                    {
                        DDL_Hobli.DataSourceID = "SqlDataSource4";
                        DDL_Hobli.DataBind();

                        DDL_Hobli.SelectedValue =
                            dt.Tables["PGCDetails_Select"].Rows[0]["Hob_pan_code"].ToString();

                        DDL_Village.DataSourceID = "SqlDataSource5";
                        DDL_Village.DataBind();
                    }

                    string villageCode =
                        dt.Tables["PGCDetails_Select"].Rows[0]["Village_code"].ToString();

                    if (DDL_Village.Items.FindByValue(villageCode) != null)
                        DDL_Village.SelectedValue = villageCode;

                    //DDL_Hobli.DataSourceID = "SqlDataSource4";
                    //DDL_Hobli.DataBind();
                    //DDL_Hobli.SelectedValue = Server.HtmlEncode(dt.Tables["PGCDetails_Select"].Rows[0]["Hob_pan_code"].ToString());

                    //DDL_Village.DataSourceID = "SqlDataSource5";
                    //DDL_Village.DataBind();
                    //DDL_Village.SelectedValue = Server.HtmlEncode(dt.Tables["PGCDetails_Select"].Rows[0]["Village_code"].ToString());

                    DDL_Category.DataSourceID = "SqlDataSource7";
                    DDL_Category.DataBind();
                    DDL_Category.SelectedValue = Server.HtmlEncode(dt.Tables["PGCDetails_Select"].Rows[0]["category_code"].ToString());

                    txt_Gname.Text = dt.Tables["PGCDetails_Select"].Rows[0]["pgc_name"].ToString();
                    txt_Inward.Text = dt.Tables["PGCDetails_Select"].Rows[0]["Inward_no"].ToString();
                    txt_GreDate.Text = dt.Tables["PGCDetails_Select"].Rows[0]["pgc_date"].ToString();
                    txt_Subject.Text = dt.Tables["PGCDetails_Select"].Rows[0]["psubject"].ToString();

                }
            }
            catch (Exception ex)
            {
                MyErrors err1 = new MyErrors();
                string a = "USER NAME: " + Session["loginid"].ToString() + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
                string errno = err1.Err_Insert(a);
                Session["ErrNo"] = errno;
                Response.Redirect("~/ErrorPage.aspx");
            }
           
        }

        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if(e.Row.RowType==DataControlRowType.Header)
            {
                e.Row.Cells[1].Text = "PGC No.";
                e.Row.Cells[1].HorizontalAlign = HorizontalAlign.Center;
                e.Row.Cells[2].Text = "Priorty";
                e.Row.Cells[2].HorizontalAlign = HorizontalAlign.Center;
                e.Row.Cells[3].Text = "Pending Days";
                e.Row.Cells[3].HorizontalAlign = HorizontalAlign.Center;
                e.Row.Cells[4].Visible = false;
                e.Row.Cells[5].Visible = false;
            }
            else if(e.Row.RowType==DataControlRowType.DataRow)
            {
                e.Row.Cells[1].HorizontalAlign = HorizontalAlign.Center;
                e.Row.Cells[2].HorizontalAlign = HorizontalAlign.Center;
                e.Row.Cells[3].HorizontalAlign = HorizontalAlign.Center;
                e.Row.Cells[4].Visible = false;
                e.Row.Cells[5].Visible = false;
                //we need to convert hyperlink field to template field for this to implement
                HyperLink link = (HyperLink)(e.Row.FindControl("HyperLink1"));

                if (e.Row.Cells[5].Text !=".pdf" || e.Row.Cells[5].Text == "&nbsp;")
                {
                    link.Text = "No File";
                    link.Enabled = false;
                }
                else
                {
                    string url = "~/PGCOfficers/RemainderImgLetter.aspx?pgc_no=" + EnCryptDecrypt.CryptorEngine.Encrypt(e.Row.Cells[1].Text, true) + "&scanned_image_path=" + EnCryptDecrypt.CryptorEngine.Encrypt(ConfigurationManager.AppSettings["PGCFilesPath"] + e.Row.Cells[4].Text, true) + "&scanned_image_type=" + EnCryptDecrypt.CryptorEngine.Encrypt(e.Row.Cells[5].Text, true);
                    //Response.Write("Url=" + url + "<br>");
                    //Response.Write("Url=" + (url!=null) + "<br>");
                    //Response.Write("Url LEngth" + url.Length + "<br>");
                    //Response.Write("Url contains=" + url.Contains("PGCOfficers/RemainderImgLetter.aspx?pgc_no=") + "<br>");
                    if (url != null  && url.Contains("PGCOfficers/RemainderImgLetter.aspx?pgc_no="))
                    {
                        link.Text = "Download";
                        link.NavigateUrl = url;
                        link.ImageUrl = "~/Imgs/pdfimg.png";
                        //link.Target = "_blank";
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('InValid pdf File ..')", true);
                    }
                }
            }
           
        }
        protected void GridView2_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.Header)
            {
                e.Row.Cells[0].Text = "PGC No.";
                e.Row.Cells[0].HorizontalAlign = HorizontalAlign.Center;
                e.Row.Cells[1].Text = "Sl No.";
                e.Row.Cells[1].HorizontalAlign = HorizontalAlign.Center;
                e.Row.Cells[2].Text = "Action Taken";
                e.Row.Cells[2].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[3].Visible = false; //file path
                e.Row.Cells[4].Visible = false; //file type
            }
            else if (e.Row.RowType == DataControlRowType.DataRow)
            {
                e.Row.Cells[0].HorizontalAlign = HorizontalAlign.Center;
                e.Row.Cells[1].HorizontalAlign = HorizontalAlign.Center;
                e.Row.Cells[2].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[3].Visible = false;
                e.Row.Cells[4].Visible = false;
                //we need to convert hyperlink field to template field for this to implement
                HyperLink link = (HyperLink)(e.Row.FindControl("HyperLink2"));
                if (e.Row.Cells[4].Text != ".pdf" || e.Row.Cells[4].Text == "&nbsp;")
                {
                    link.Text = "No File";
                    link.Enabled = false;
                }
                else
                {
                    string url = "~/PGCOfficers/RemainderImgLetter.aspx?pgc_no=" + EnCryptDecrypt.CryptorEngine.Encrypt(e.Row.Cells[0].Text, true) + "&scanned_image_path=" + EnCryptDecrypt.CryptorEngine.Encrypt(ConfigurationManager.AppSettings["ActionFilesPath"] + e.Row.Cells[3].Text, true) + "&scanned_image_type=" + EnCryptDecrypt.CryptorEngine.Encrypt(e.Row.Cells[4].Text, true);
                    if (url != null && url.Contains("PGCOfficers/RemainderImgLetter.aspx?pgc_no="))
                    {
                        link.Text = "Download";
                        link.NavigateUrl = url;
                        link.ImageUrl = "~/Imgs/pdfimg.png";
                        //link.Target = "_blank";
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('InValid pdf File ..')", true);
                    }
                }
            }
        }


        //protected void Cmd_Forward_Click(object sender, EventArgs e)
        //{
        //    Session.LCID = 2057;
        //    if (txt_ActionDetails.Text.Length == 0)
        //    {
        //        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Enter Action Details ....')", true);
        //        return;
        //    }
        //    else if (CheckSpecialChars.checkChar(txt_ActionDetails.Text))
        //    {
        //        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Action Details should not contain Special Characters....')", true);
        //        return;
        //    }
        //    else if (PGCno.Value == "0")
        //    {
        //        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select PGC ....')", true);
        //        return;
        //    }
        //    else if (!IsApplicationAssignedToCurrentOfficer(PGCno.Value))
        //    {
        //        ScriptManager.RegisterStartupScript(
        //            this, this.GetType(), "alertmessage",
        //            "alert('This application is no longer assigned to your office or is not pending.');",
        //            true);
        //        return;
        //    }
        //    else if (Stat.SelectedValue == "0")
        //    {
        //        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select Status....')", true);
        //        return;
        //    }
        //    else
        //    {
        //        Session.LCID = 2057;
        //        try
        //        {

        //            using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
        //            {
        //                SqlCommand cmd = new SqlCommand("ForwardBack_to_PGCSection_Qry", con);
        //                cmd.CommandType = CommandType.StoredProcedure;
        //                cmd.Parameters.Add("@Pgcno", SqlDbType.VarChar, 14).Value = PGCno.Value;
        //                cmd.Parameters.Add("@Actdet", SqlDbType.NVarChar, 3000).Value = Session["Deptname"] + " - " + Session["Officename"] + " on " + DateTime.Now.ToString() + " : " + txt_ActionDetails.Text;
        //                cmd.Parameters.Add("@createdby", SqlDbType.VarChar, 50).Value = Session["loginid"].ToString();

        //                MyFileUpload fupload = new MyFileUpload();
        //                fupload.MyFile(FileUpload1);
        //                //Response.Write("file type=" + fupload.getFileType() + "\n");
        //                //Response.Write("file size=" + fupload.getFileSize() + "\n");
        //                //Response.Write("content type status=" + FileUpload1.PostedFile.ContentType.ToLower().Equals("application/pdf") + "\n");
        //                //Response.Write("content type=" + FileUpload1.PostedFile.ContentType.ToLower() + "\n");
        //                //Response.Write("Is file=" + FileUpload1.HasFile + "\n");
                        
        //                if (FileUpload1.HasFile)
        //                {
                            
        //                    if (fupload.getFileType().ToLower() == ".pdf" && FileUpload1.PostedFile.ContentType.ToLower().Equals("application/pdf") && fupload.getFileSize() < 1048576)
        //                    {
        //                        //if ((fupload.getFileSize() > 1048576))
        //                        //{
        //                        //    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('File size should be less than 1 MB')", true);
        //                        //    return;
        //                        //}
        //                        // to check pdf file header to know whether actual file is pdf or not
        //                        System.IO.BinaryReader r = new System.IO.BinaryReader(FileUpload1.PostedFile.InputStream);
        //                        string fileclass = "";
        //                        byte buffer;
        //                        buffer = r.ReadByte();  // first byte
        //                        fileclass = buffer.ToString();
        //                        buffer = r.ReadByte();  // second byte
        //                        fileclass += buffer.ToString();   // byte1+byte2 in string form
        //                        //  r.Close();   
        //                        //208207  =  .doc;  7173   =   .gif;  255216   =   .jpg;  6677   =   .bmp; 13780   =   .png;  3780 =.pdf  
        //                        if (fileclass != "3780")  // pdf
        //                        {
        //                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Upload only PDF file.')", true);
        //                            return;
        //                        }
        //                        else
        //                        {
        //                            cmd.Parameters.Add("@Scanned_Image_Path", SqlDbType.VarChar, 300).Value = PGCno.Value + fupload.getFileName(); ;
        //                            cmd.Parameters.Add("@Scanned_Image_Type", SqlDbType.VarChar, 50).Value = fupload.getFileType();
        //                        }
        //                    }
        //                    else
        //                    {
        //                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('File should be pdf format with Less than eqaual to 1MB only..')", true);
        //                        return;
        //                    }
        //                }
        //                else
        //                {
        //                    cmd.Parameters.Add("@Scanned_Image_Path", SqlDbType.VarChar, 300).Value = "";
        //                    cmd.Parameters.Add("@Scanned_Image_Type", SqlDbType.VarChar, 50).Value = "";
        //                }
        //                con.Open();
        //                cmd.ExecuteNonQuery();

        //                if (FileUpload1.HasFile)
        //                {
        //                    string basepath = ConfigurationManager.AppSettings["ActionFilesPath"];
        //                    string fname = PGCno.Value + fupload.getFileName() + fupload.getFileType();
        //                    string FilePath = Path.Combine(basepath, fname);
        //                    if (!(fname.IndexOfAny(Path.GetInvalidFileNameChars()) > -1) && FilePath.StartsWith(basepath) && !(FilePath.IndexOfAny(Path.GetInvalidPathChars()) > -1))
        //                    {
        //                        FileUpload1.SaveAs(FilePath);
        //                    }
        //                    else
        //                    {
        //                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Problem in Document Filename/Path...')", true);
        //                        return;
        //                    }
        //                }
        //            }

        //            // Inserts Success attempts into Login_Activity_Details
        //            //using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
        //            //{
        //            //    SqlCommand cmd = new SqlCommand("Login_Activity_Details_Insert", con);
        //            //    cmd.CommandType = CommandType.StoredProcedure;
        //            //    cmd.Parameters.Add("@Lid", SqlDbType.VarChar, 50).Value = Session["loginid"].ToString();
        //            //    cmd.Parameters.Add("@activity_date", SqlDbType.DateTime).Value = DateTime.Now;
        //            //    cmd.Parameters.Add("@activity_code", SqlDbType.SmallInt).Value = 10;
        //            //    cmd.Parameters.Add("@Client_IP", SqlDbType.VarChar, 50).Value = gen.getIP();
        //            //    cmd.Parameters.Add("@Client_MAC", SqlDbType.VarChar, 50).Value = gen.getMac();
        //            //    cmd.Parameters.Add("@Action_On", SqlDbType.VarChar, 200).Value = "PGC Action of  " + PGCno.Value + " Forward back to pgc section";

        //            //    con.Open();
        //            //    cmd.ExecuteNonQuery();
        //            //}

        //            //Login Activity Details History record                
        //            string strActionOn = "PGC Action of  " + PGCno.Value + " Forward back to pgc section";
        //            gen.LoginActivityInsert(Session["loginid"].ToString(), 10, strActionOn);

        //            ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Your Application is Forwarded to PGC Section. ...')", true);
        //            GridView1.DataSourceID = "SqlDataSource6";
        //            GridView1.DataBind();
        //            PGCno.Value = "0";
        //            txt_Subject.Text = "";
        //            txt_ActionDetails.Text = "";
        //            GridView2.DataSourceID = "SqlDataSource8";
        //            GridView2.DataBind();

        //        }
        //        catch (Exception ex)
        //        {
        //            MyErrors err1 = new MyErrors();
        //            string a = "USER NAME: " + Session["loginid"].ToString() + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
        //            string errno = err1.Err_Insert(a);
        //            Session["ErrNo"] = errno;
        //            Response.Redirect("~/ErrorPage.aspx");
        //        }
        //    }
        //}

    }
}