using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGC
{
    public partial class PGC_Remainders : System.Web.UI.Page
    {
        PGCGen gen = new PGCGen();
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
            Page_Token = page_name + "_ID";

            // Assign the CSRF token  to the session variable.
            Session[Page_Token] = CSRF_Token;

            //Finally assign the CSRF token to a hidden field
            hidCSRF.Value = CSRF_Token;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["loginid"] == null || Session["AuthToken"] == null || Request.Cookies["AuthToken"] == null
                           || !Session["AuthToken"].ToString().Equals(Request.Cookies["AuthToken"].Value))
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
            }
            if (Session["Statecode"] == null || Session["Distcode"] == null)
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
            }
            if (Session["Utype"].ToString() == "2" || Session["Utype"].ToString() == "4" || Session["Utype"].ToString() == "5" || Session["Utype"].ToString() == "6")
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
            }

            //CSRF Checking
            if (Session["ParentURL"] == null)
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
            }

            if (!(System.Configuration.ConfigurationManager.AppSettings["ParentURL"].ToString().Contains(Session["ParentURL"].ToString())))
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
            }

            if (IsPostBack == false)
            {
                Page.Form.Attributes.Add("enctype", "multipart/form-data");
                Session.LCID = 2057;
                DDL_State.DataSourceID = "SqlDataSource1";
                DDL_State.DataBind();
                DDL_State.SelectedValue = Server.HtmlEncode(Session["Statecode"].ToString());
                DDL_State.Enabled = false;
                DDL_District.DataSourceID = "SqlDataSource2";
                DDL_District.DataBind();
                DDL_District.SelectedValue = Server.HtmlEncode(Session["Distcode"].ToString());
                DDL_District.Enabled = false;
                AssignCSRFToken();
            }
            else if (IsPostBack == true) { AssignCSRFToken(); }
            else
            {
                if (hidCSRF.Value.ToString() != Session[Page_Token].ToString())
                {
                    Session.Clear();
                    Response.Redirect("~/sessionexpires.aspx");
                }
                else
                {
                    AssignCSRFToken();
                }
            }
        }

        protected void chkSelectAll_CheckedChanged(object sender, EventArgs e)
        {
            CheckBox chkAll = (CheckBox)GridView1.HeaderRow.FindControl("chkSelectAll");
            if (chkAll.Checked == true)
            {
                foreach (GridViewRow gvRow in GridView1.Rows)
                {
                    CheckBox chkSel = (CheckBox)gvRow.FindControl("chkSelect");
                    chkSel.Checked = true;
                }
            }
            else
            {
                foreach (GridViewRow gvRow in GridView1.Rows)
                {
                    CheckBox chkSel = (CheckBox)gvRow.FindControl("chkSelect");
                    chkSel.Checked = false;
                }
            }
        }

        

        protected void Cmd_Send_Click(object sender, EventArgs e)
        {
            if (DDL_District.SelectedValue == "0" || DDL_State.SelectedValue == "0")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select State/District ....')", true);
                return;
            }
            if (txt_Remarks.Text.Length == 0 || CheckSpecialChars.checkChar(txt_Remarks.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Enter Remarks ....')", true);
                return;
            }
            if (DDL_Priority.SelectedValue == "0")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select Priority ....')", true);
                return;
            }
            if (GridView1.Rows.Count == 0)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Pendency. No PGC Application Found ....')", true);
                return;
            }

            try
            {
                MyFileUpload fupload = new MyFileUpload();
                fupload.MyFile(FileUpload1);
                if ((FileUpload1.HasFile && fupload.getFileType().ToLower() == ".pdf") && (FileUpload1.PostedFile.ContentType.ToLower().Equals("application/pdf")))
                {
                    if ((fupload.getFileSize() > 1048576))
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('File size should be less than 1 MB')", true);
                        return;
                    }
                    // to check pdf file header to know whether actual file is pdf or not
                    System.IO.BinaryReader r = new System.IO.BinaryReader(FileUpload1.PostedFile.InputStream);
                    string fileclass = "";
                    byte buffer;
                    try
                    {
                        buffer = r.ReadByte();  // first byte
                        fileclass = buffer.ToString();
                        buffer = r.ReadByte();  // second byte
                        fileclass += buffer.ToString();   // byte1+byte2 in string form
                    }
                    catch (Exception ex)
                    {
                        MyErrors err1 = new MyErrors();
                        string a = "USER NAME: " + Session["loginid"].ToString() + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
                        string errno = err1.Err_Insert(a);
                        Session["ErrNo"] = errno;
                        Response.Redirect("~/ErrorPage.aspx");
                    }
                    //  r.Close();   
                    //208207  =  .doc;  7173   =   .gif;  255216   =   .jpg;  6677   =   .bmp; 13780   =   .png;  3780 =.pdf  
                    if (fileclass != "3780")  // pdf
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Upload only PDF file.')", true);
                        return;
                    }
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Upload Scanned file should be pdf format only..')", true);
                    return;
                }

                //Saving Details
                string pgcnos = "";
                string message = "";
            
                CheckBox chkAll = (CheckBox)GridView1.HeaderRow.FindControl("chkSelectAll");
                foreach (GridViewRow gvRow in GridView1.Rows)
                {
                    CheckBox chkSel = (CheckBox)gvRow.FindControl("chkSelect");
                    if (chkSel.Checked == true)
                    { pgcnos = pgcnos + gvRow.Cells[1].Text + ","; }
                }

                //Response.Write("pgcnos=" + pgcnos);
                if (pgcnos.Length>0)
                {
                    int remcount;
                    using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                    {
                        SqlCommand cmd = new SqlCommand("Remainder_Insert", con);
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.Add("@PGC_Nos", SqlDbType.VarChar).Value = pgcnos;
                        cmd.Parameters.Add("@Scanned_Image_Path", SqlDbType.VarChar, 300).Value = pgcnos.Substring(0, 5) + fupload.getFileName();
                        cmd.Parameters.Add("@Scanned_Image_Type", SqlDbType.VarChar, 50).Value = fupload.getFileType();
                        cmd.Parameters.Add("@Remarks", SqlDbType.VarChar, 500).Value = txt_Remarks.Text;

                        cmd.Parameters.Add("@Count", SqlDbType.SmallInt).Direction = ParameterDirection.Output;

                        con.Open();
                        cmd.ExecuteNonQuery();
                        remcount = Int32.Parse(cmd.Parameters["@Count"].Value.ToString());
                        if (remcount>0)
                        {
                            string basepath = ConfigurationManager.AppSettings["RemainderFilesPath"];
                            //string fname = pgcno + theFilename + thefileextension;
                            string fname = pgcnos.Substring(0, 5) + fupload.getFileName() + fupload.getFileType();
                            string FilePath = Path.Combine(basepath, fname);
                            if (!(fname.IndexOfAny(Path.GetInvalidFileNameChars()) > -1) && FilePath.StartsWith(basepath) && !(FilePath.IndexOfAny(Path.GetInvalidPathChars()) > -1))
                            {
                                FileUpload1.SaveAs(FilePath);
                                //ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Document Uploaded....')", true);
                            }
                            else
                            {
                                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Problem in Document Filename/Path...')", true);
                                return;
                            }
                        }
                       
                        message = "Total " + cmd.Parameters["@Count"].Value.ToString() + " Remainders are successfully sent to departments";    
                    }

                    // Inserts Success attempts into Login_Activity_Details
                    //using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                    //{
                    //    SqlCommand cmd = new SqlCommand("Login_Activity_Details_Insert", con);
                    //    cmd.CommandType = CommandType.StoredProcedure;
                    //    cmd.Parameters.Add("@Lid", SqlDbType.VarChar, 50).Value = Session["loginid"];
                    //    cmd.Parameters.Add("@activity_date", SqlDbType.DateTime).Value = DateTime.Now;
                    //    cmd.Parameters.Add("@activity_code", SqlDbType.SmallInt).Value = 14;
                    //    cmd.Parameters.Add("@Client_IP", SqlDbType.VarChar, 50).Value = gen.getIP();
                    //    cmd.Parameters.Add("@Client_MAC", SqlDbType.VarChar, 50).Value = gen.getMac();
                    //    cmd.Parameters.Add("@Action_On", SqlDbType.VarChar, 200).Value = "PGC Remainders sent of pgc: " + pgcnos;

                    //    con.Open();
                    //    cmd.ExecuteNonQuery();
                    //}

                    //Login Activity Details History record                
                    string strActionOn = remcount+" PGC Remainders sent of pgc: " + pgcnos; ;
                    gen.LoginActivityInsert(Session["loginid"].ToString(), 14, strActionOn);

                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('" + message + "')", true);
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Mark PGC to send remainders...')", true);
                    return;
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

        protected void Cmd_Close_Click(object sender, EventArgs e)
        {
            Response.Redirect("PGCMainpage.aspx");
        }
    }
}