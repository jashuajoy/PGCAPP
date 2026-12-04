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

namespace PGCAPP_New.PGC
{
    public partial class PGC_Details : System.Web.UI.Page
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
            if (Session["Utype"].ToString() == "1" || Session["Utype"].ToString() == "2" || Session["Utype"].ToString() == "4" || Session["Utype"].ToString() == "5" || Session["Utype"].ToString() == "6")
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
                txt_DPhone.Enabled = false;
                txt_GreDate_CalendarExtender.EndDate = DateTime.Now;
                txt_GreDate.Text = DateTime.Now.ToString().Substring(0, 10);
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

        protected void DDL_Office_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("Officer_MobileNo_Qry", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2).Value = DDL_State.SelectedValue;
                    cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4).Value = DDL_District.SelectedValue;
                    cmd.Parameters.Add("@Deptcode", SqlDbType.SmallInt).Value = DDL_Department.SelectedValue;
                    cmd.Parameters.Add("@Officecode", SqlDbType.SmallInt).Value = DDL_Office.SelectedValue;
                    cmd.Parameters.Add("@GetMobileNo", SqlDbType.VarChar, 200).Direction = ParameterDirection.Output;
                    con.Open();
                    cmd.ExecuteNonQuery();
                    txt_DPhone.Text = cmd.Parameters["@GetMobileNo"].Value.ToString();
                }
            }
            catch (Exception ex)
            {
                MyErrors err1 = new MyErrors();
                string a = "USER NAME: "+ Session["loginid"].ToString()+ " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
                string errno = err1.Err_Insert(a);
                Session["ErrNo"] = errno;
                Response.Redirect("~/ErrorPage.aspx");
            }
       
        }

        protected void DDL_Priority_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("Fetch_TimeBound_Qry", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@pcode", SqlDbType.SmallInt).Value = DDL_Priority.SelectedValue;
                    
                    cmd.Parameters.Add("@TimeBoundDays", SqlDbType.SmallInt).Direction = ParameterDirection.Output;
                    con.Open();
                    cmd.ExecuteNonQuery();
                    txt_NDays.Text = cmd.Parameters["@TimeBoundDays"].Value.ToString();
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

        protected void Cmd_Save_Click(object sender, EventArgs e)
        {
            try
            {
                if (Session["Statecode"].ToString() != DDL_State.SelectedValue)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('InValid State Code')", true);
                    return;
                }
                if (Session["Distcode"].ToString() != DDL_District.SelectedValue)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('InValid District Code')", true);
                    return;
                }
                if (DDL_State.SelectedValue == "0")
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select State ....')", true);
                    return;
                }
                else if (DDL_District.SelectedValue == "0")
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select District ....')", true);
                    return;
                }
                else if (DDL_Taluk.SelectedValue == "0")
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select Taluk ....')", true);
                    return;
                }
                else if (DDL_Hobli.SelectedValue == "0")
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select Hobli ....')", true);
                    return;
                }
                else if (DDL_Village.SelectedValue == "0")
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select Village ....')", true);
                    return;
                }
                else if (txt_GreMobile.Text.Length != 10)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Mobile No ....')", true);
                    return;
                }
                else if (!Regex.IsMatch(txt_GreMobile.Text, "^[0-9]+"))
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Mobile No with 10-Digits ....')", true);
                    return;
                }
                else if (txt_GreDate.Text.Length != 10)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Date ....')", true);
                    return;
                }
                else if (!Regex.IsMatch(txt_GreDate.Text, "^[0-9]+"))
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Date DD/MM/YYYY ....')", true);
                    return;
                }
                else if (txt_Gname.Text.Length == 0)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Enter Name ....')", true);
                    return;
                }
                else if (CheckSpecialChars.checkChar(txt_Gname.Text))
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Name should not contain Special Characters ....')", true);
                    return;
                }
                else if (txt_Subject.Text.Length == 0)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Enter Subject ....')", true);
                    return;
                } 
                else if (CheckSpecialChars.checkChar(txt_Subject.Text))
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Subject should not contain Special Characters....')", true);
                    return;
                }
                else if (DDL_Priority.SelectedValue == "0")
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select Priority ....')", true);
                    return;
                }
                else if (DDL_Category.SelectedValue == "0")
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select Category ....')", true);
                    return;
                }
                else if (DDL_Department.SelectedValue == "0")
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select Department ....')", true);
                    return;
                }
                else if (DDL_Office.SelectedValue == "0")
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select Office ....')", true);
                    return;
                }
                else if (!Regex.IsMatch(txt_NDays.Text, "^[0-9]+"))
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Enter Time Bound Days ....')", true);
                    return;
                }
                
                else if (Regex.IsMatch(txt_Inward.Text, "^[@='!$%&*();:<>?\\{}~|`]+$")) 
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Inward no. ....')", true);
                    return;
                }
                else
                {
                    //Validates the PDF file 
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
                            string a = "USER NAME: NA FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
                            string errno = err1.Err_Insert(a);
                            Session["ErrNo"] = errno;
                            //ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Some Technical Problem is Occured. Contact Administrator with Error No: " + errno + "')", true);
                            Response.Redirect("ErrorPage.aspx");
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
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Scanned file should be pdf format only..')", true);
                        return;
                    }

                    try
                    {
                        // Inserts Public PGC Details in pgc_details
                        string pgcno, appno;
                        using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                        {
                            SqlCommand cmd = new SqlCommand("PGCDetails_Insert", con);
                            cmd.CommandType = CommandType.StoredProcedure;
                            cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2).Value = DDL_State.SelectedValue;
                            cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4).Value = DDL_District.SelectedValue;
                            cmd.Parameters.Add("@Tcode", SqlDbType.VarChar, 7).Value = DDL_Taluk.SelectedValue;
                            cmd.Parameters.Add("@HPcode", SqlDbType.VarChar, 10).Value = DDL_Hobli.SelectedValue;
                            cmd.Parameters.Add("@Vcode", SqlDbType.VarChar, 13).Value = DDL_Village.SelectedValue;
                            cmd.Parameters.Add("@Ino", SqlDbType.VarChar, 50).Value =txt_Inward.Text;
                            cmd.Parameters.Add("@PGCName", SqlDbType.NVarChar, 100).Value = txt_Gname.Text;
                            cmd.Parameters.Add("@PGCDate", SqlDbType.VarChar, 15).Value = txt_GreDate.Text;
                            cmd.Parameters.Add("@PGCSub", SqlDbType.NVarChar, 2500).Value = txt_Subject.Text;
                            cmd.Parameters.Add("@AppTele", SqlDbType.VarChar, 15).Value = txt_GreMobile.Text;
                            cmd.Parameters.Add("@Priortycode", SqlDbType.SmallInt).Value = DDL_Priority.SelectedValue;
                            cmd.Parameters.Add("@TimeBoundDays", SqlDbType.SmallInt).Value = txt_NDays.Text;
                            cmd.Parameters.Add("@ActionDeptcode", SqlDbType.SmallInt).Value = DDL_Department.SelectedValue;
                            cmd.Parameters.Add("@Officecode", SqlDbType.SmallInt).Value = DDL_Office.SelectedValue;
                            cmd.Parameters.Add("@Categorycode", SqlDbType.SmallInt).Value = DDL_Category.SelectedValue;
                            cmd.Parameters.Add("@Sectioncode", SqlDbType.SmallInt).Value = 0;
                            cmd.Parameters.Add("@Scanned_Image_Path", SqlDbType.VarChar, 300).Value = "";
                            cmd.Parameters.Add("@Scanned_Image_Type", SqlDbType.VarChar, 50).Value = "";
                            cmd.Parameters.Add("@PGstat", SqlDbType.VarChar, 2).Value = "P";
                            cmd.Parameters.Add("@createdby", SqlDbType.VarChar, 50).Value = Session["loginid"].ToString();
                            cmd.Parameters.Add("@Actdet", SqlDbType.NVarChar, 3000).Value = "Forwarded from " + Session["Deptname"].ToString() + " - " + Session["Officename"].ToString() + " on " + DateTime.Now.ToString();

                            cmd.Parameters.Add("@NewNum", SqlDbType.VarChar, 14).Direction = ParameterDirection.Output;

                            con.Open();
                            cmd.ExecuteNonQuery();
                            pgcno = cmd.Parameters["@NewNum"].Value.ToString();
                            appno = "Your PGC Application has been filled Successfully. PGC Application No.: " + cmd.Parameters["@NewNum"].Value.ToString()+" District Administration, Bidar";


                            // Your PGC Application has been filled Successfully.PGC Application No.: {#var#} District Administration, Bidar
                           //  Your PGC Application has been filled Successfullly.PGC Application No.: P1506202300007 District Administration, Bidar

                        }

                        string basepath = ConfigurationManager.AppSettings["PGCFilesPath"];
                        //string fname = pgcno + theFilename + thefileextension;
                        string fname = pgcno + fupload.getFileName() + fupload.getFileType();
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
                        //TO UPDATE scanned image path and type.
                        using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                        {
                            SqlCommand cmd = new SqlCommand("UpdatePGCDetailsScanned_Imagepath", con); 
                            cmd.CommandType = CommandType.StoredProcedure;
                            cmd.Parameters.Add("@pgcno", SqlDbType.VarChar, 14).Value = pgcno;
                            cmd.Parameters.Add("@Scanned_Image_Path", SqlDbType.VarChar, 300).Value = pgcno + fupload.getFileName();
                            cmd.Parameters.Add("@Scanned_Image_Type", SqlDbType.VarChar, 50).Value = fupload.getFileType();
                            con.Open();
                            cmd.ExecuteNonQuery();
                        }

                        // Inserts Success attempts into Login_Activity_Details
                        //using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                        //{
                        //    SqlCommand cmd = new SqlCommand("Login_Activity_Details_Insert", con);
                        //    cmd.CommandType = CommandType.StoredProcedure;
                        //    cmd.Parameters.Add("@Lid", SqlDbType.VarChar, 50).Value = "public..no-login";
                        //    cmd.Parameters.Add("@activity_date", SqlDbType.DateTime).Value = DateTime.Now;
                        //    cmd.Parameters.Add("@activity_code", SqlDbType.SmallInt).Value = 11;
                        //    cmd.Parameters.Add("@Client_IP", SqlDbType.VarChar, 50).Value = gen.getIP();
                        //    cmd.Parameters.Add("@Client_MAC", SqlDbType.VarChar, 50).Value = gen.getMac();
                        //    cmd.Parameters.Add("@Action_On", SqlDbType.VarChar, 200).Value = "New PGC " + pgcno + " and action taken off: " + DDL_Office.SelectedItem.Text; 

                        //    con.Open();
                        //    cmd.ExecuteNonQuery();
                        //}

                        string strActionOn = "New PGC : " + pgcno + " Created for Dirstrict: "+ DDL_District.SelectedValue+"/"+ DDL_District.SelectedItem.Text+ " Taluk: "+ DDL_Taluk.SelectedValue+"/"+DDL_Taluk.SelectedItem+" Hobli: "+ DDL_Hobli.SelectedValue+"/"+ DDL_Hobli.SelectedItem.Text+" Village: "+ DDL_Village.SelectedValue+"/"+ DDL_Village.SelectedItem.Text+ " and action taken off: " + DDL_Office.SelectedItem.Text; ;
                        gen.LoginActivityInsert(Session["loginid"].ToString(), 11, strActionOn);




                        //Beginning of Sending Real Time SMS
                        if (ConfigurationManager.AppSettings["SendSMSStatus"].ToString() == "YES")
                        {
                            //Your PGC Application has been filled Successfully. PGC Application No.: {#var#} District Administration, Bidar
                            //Template ID='1107161726467573605'
                            //Your PGC Application No.: {#var#} has been sent to PGC Section. District Administration, Bidar
                            //appno = "Your PGC Application has been filled Successfully. PGC Application No.: " + pgcno.ToString() + " District Administration, Bidar";

                            string Username = System.Configuration.ConfigurationManager.AppSettings["SMSUsername"].ToString();
                            string Password = System.Configuration.ConfigurationManager.AppSettings["SMSPassword"].ToString();
                            string Senderid = System.Configuration.ConfigurationManager.AppSettings["SMSSenderID"].ToString();
                            string MobileNo = txt_GreMobile.Text;
                            string SMSKey = System.Configuration.ConfigurationManager.AppSettings["SMSServiceKey"].ToString();
                            string SMSTemplateIDPGC = System.Configuration.ConfigurationManager.AppSettings["PGCSMSOTPTemplateID"].ToString();
                            string SMSTemplateIDOfficer = System.Configuration.ConfigurationManager.AppSettings["OfficerOTPTemplateID"].ToString();
                      
                            SMSHttpPostClient sms = new SMSHttpPostClient();
                            string SMSResult = sms.sendSingleSMS(Username, Password, Senderid, MobileNo, appno, SMSKey, SMSTemplateIDPGC);
                           
                            //// Sending SMS to Department Offier
                            ////PGC: {#var#} has been forwarded to your account. District Administration, Bidar
                            ////TemplateID:1107161726471354508
                            string Officersmsmsg = "PGC: " + pgcno + " has been forwarded to your account. District Administration, Bidar";
                            string SMSResult1;
                            if ((txt_DPhone.Text.Length == 10) && Regex.IsMatch(txt_DPhone.Text, "^[0-9 ]+$"))  //(!Regex.IsMatch(txt_GreMobile.Text, "^[0-9]+"))
                            {

                                SMSResult1 = sms.sendSingleSMS(Username, Password, Senderid, txt_DPhone.Text, Officersmsmsg, SMSKey, SMSTemplateIDOfficer);
                            }

                            ////Response.Write("Username=" + Username + "<br>");
                            ////Response.Write("Password=" + Password + "<br>");
                            ////Response.Write("Senderid=" + Senderid + "<br>");
                            ////Response.Write("MobileNo=" + MobileNo + "<br>");
                            ////Response.Write("msg=" + appno + "<br>");
                            ////Response.Write("SMSKey=" + SMSKey + "<br>");
                            ////Response.Write("SMSTemplateID=" + SMSTemplateID + "<br>");
                            ////Response.Write("SMSREsult=" + SMSResult + "<br>");

                            if (SMSResult.Substring(0, 3).ToString() == "402")
                            {
                                // Inserts OTP Details in OTP_Details
                                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                                {
                                    SqlCommand cmd = new SqlCommand("OTP_Details_Insert", con);
                                    cmd.CommandType = CommandType.StoredProcedure;
                                    cmd.Parameters.Add("@Mobileno", SqlDbType.VarChar, 10).Value = MobileNo;
                                    cmd.Parameters.Add("@OTPValue", SqlDbType.VarChar, 250).Value = appno + " And " + Officersmsmsg;
                                    con.Open();
                                    cmd.ExecuteNonQuery();
                                }
                                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('" + appno + "')", true);
                            }
                            else
                            {
                                appno = appno + " Problem in Sending SMS";
                                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('" + appno + "')", true);
                            }

                            //End of Real Time SMS
                        }
                        else
                        {
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('" + appno + "')", true);
                        }
                           

                        txt_Subject.Text = "";
                        txt_GreMobile.Text = "";
                        txt_Gname.Text = "";
                        txt_Inward.Text = "";
                        DDL_Department.SelectedValue = Server.HtmlEncode("0");
                        DDL_Office.SelectedValue = Server.HtmlEncode("0");
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('" + appno + "')", true);
                    }
                    catch (Exception ex)
                    {
                        MyErrors err1 = new MyErrors();
                        string a = "USER NAME: " + Session["loginid"].ToString() + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
                        string errno = err1.Err_Insert(a);
                        Session["ErrNo"] = errno;
                        //ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Some Technical Problem is Occured. Contact Administrator with Error No: " + errno + "')", true);
                        Response.Redirect("~/ErrorPage.aspx");
                    }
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