using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Net.NetworkInformation;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New
{
    public partial class SendGrievance : System.Web.UI.Page
    {
        Random rand = new Random();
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

        void Grievance_Enable()
        {
            //txt_OTPMobile.Attributes.Add("Enabled", "true");
            //txt_OTPMobile.Attributes.Add("Enabled", "true");
            //txt_OTPMobile.Attributes.Add("Enabled", "true");
            //txt_OTPMobile.Attributes.Add("Enabled", "true");
            //txt_OTPMobile.Attributes.Add("Enabled", "true");
            //txt_OTPMobile.Attributes.Add("Enabled", "true");
            //txt_OTPMobile.Attributes.Add("Enabled", "true");
            //txt_OTPMobile.Attributes.Add("Enabled", "true");

            DDL_State.Enabled = true;
            DDL_District.Enabled = true;
            DDL_Taluk.Enabled = true;
            DDL_Hobli.Enabled = true;
            DDL_Village.Enabled = true;
            txt_GreMobile.Enabled = false;
            txt_GreDate.Enabled = false;
            txt_Gname.Enabled = true;
            txt_Subject.Enabled = true;
            FileUpload1.Enabled = true;
            Cmd_Save.Enabled = true;
            Cmd_Close.Enabled = true;
        }
        void Grievance_Disable()
        {
            DDL_State.Enabled = false;
            DDL_District.Enabled = false;
            DDL_Taluk.Enabled = false;
            DDL_Hobli.Enabled = false;
            DDL_Village.Enabled = false;
            txt_GreMobile.Enabled = false;
            txt_GreDate.Enabled = false;
            txt_Gname.Enabled = false;
            txt_Subject.Enabled = false;
            FileUpload1.Enabled = false;
            Cmd_Save.Enabled = false;
            Cmd_Close.Enabled = true;
        }
        void Grievance_Clearing()
        {
            //DDL_State.SelectedValue = 0;
            //DDL_District.SelectedValue = 0;
            //DDL_Taluk.SelectedValue = 0;
            //DDL_Hobli.SelectedValue = 0;
            //DDL_Village.SelectedValue = 0;
            txt_GreMobile.Text = "";
            txt_GreDate.Text = "";
            txt_Gname.Text = "";
            txt_Subject.Text = "";
        }
        protected void Page_Load(object sender, EventArgs e)
        {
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
                Panel2.Visible = false;
                Page.Form.Attributes.Add("enctype", "multipart/form-data");
                Grievance_Disable();
                // Enable or disable works according to bootstrap otherwise it functions normally asp.net
                //txt_OTPMobile.Attributes.Add("Enabled", "true");
                //txt_OTPMobile.Attributes.Add("Text", "");
                //cmd_GetOTP.Attributes.Add("Enabled", "true");
                //txt_OTPValidate.Attributes.Add("Disabled", "false");
                //txt_OTPCaptcha.Attributes.Add("Disabled", "false");
                //cmd_VerifyOTP.Attributes.Add("Disabled", "false");

                txt_OTPMobile.Enabled = true;
                txt_OTPMobile.Text = "";
                cmd_GetOTP.Enabled = true;
                txt_OTPValidate.Enabled = false;
                txt_OTPCaptcha.Enabled = false;
                cmd_VerifyOTP.Enabled = false;
                AssignCSRFToken();
                //img_captcha.ImageUrl = "~/Captcha.aspx";
                //Response.Write("new Session ID=" + Session.SessionID.ToString() + "<br>");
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

        protected void cmd_GetOTP_Click(object sender, EventArgs e)
        {
            if (txt_OTPMobile.Text.Length < 0 || txt_OTPMobile.Text.Length > 10)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Mobile No.  ....')", true);
                return;
            }
            else if (!Regex.IsMatch(txt_OTPMobile.Text, "^[0-9]+"))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Your Mobile No.  ....')", true);
                return;
            }
            else if (ConfigurationManager.AppSettings["SendSMSStatus"].ToString() == "YES")
            {
                txt_OTPMobile.Enabled = false;
                cmd_GetOTP.Enabled = false;
                txt_OTPValidate.Enabled = true;
                txt_OTPCaptcha.Enabled = true;
                cmd_VerifyOTP.Enabled = true;
                Session["OTPValue"] = rand.Next(100000, 999999).ToString();
                //OTP to File your PGC Application is {#var#}. District Administration, Bidar
                //Template ID='1107161726454598590'
                string Username = System.Configuration.ConfigurationManager.AppSettings["SMSUsername"].ToString();
                string Password = System.Configuration.ConfigurationManager.AppSettings["SMSPassword"].ToString();
                string Senderid = System.Configuration.ConfigurationManager.AppSettings["SMSSenderID"].ToString();
                string MobileNo = txt_OTPMobile.Text;
                string SMSMsg = "OTP to File your PGC Application is " + Session["OTPValue"].ToString() + ". District Administration, Bidar";
                string SMSKey = System.Configuration.ConfigurationManager.AppSettings["SMSServiceKey"].ToString();
                string SMSTemplateID = System.Configuration.ConfigurationManager.AppSettings["SMSOTPTemplateID"].ToString();

                try
                {
                    //Beginning of Sending Real Time SMS

                    SMSHttpPostClient sms = new SMSHttpPostClient();
                    //string SMSResult = sms.sendOTPMSG("Mobile_1-DCBIDR", "dcbidr@1234", "DCBIDR", txt_OTPMobile.Text, SMSMsg, "e8b550fe-87d0-49d6-8a17-61653ac568f3", "1107161726454598590");
                    string SMSResult = sms.sendOTPMSG(Username, Password, Senderid, MobileNo, SMSMsg, SMSKey, SMSTemplateID);
                    if (SMSResult.Substring(0, 3).ToString() == "402")
                    {
                        Label14.Text = "OTP Sent to " + MobileNo;
                        // Inserts OTP Details in OTP_Details
                        using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                        {
                            SqlCommand cmd = new SqlCommand("OTP_Details_Insert", con);
                            cmd.CommandType = CommandType.StoredProcedure;
                            cmd.Parameters.Add("@Mobileno", SqlDbType.VarChar, 10).Value = MobileNo;
                            cmd.Parameters.Add("@OTPValue", SqlDbType.VarChar, 250).Value = Session["OTPValue"].ToString();
                            con.Open();
                            cmd.ExecuteNonQuery();
                        }
                        //Login Activity Details History record                
                        string strActionOn = "OTP: " + Session["OTPValue"].ToString() + " Sent to Mobile No: " + MobileNo;
                        gen.LoginActivityInsert(Session["loginid"].ToString(), 10, strActionOn);
                    }
                    else
                    {
                        Label14.Text = "Problem in Sending SMS";
                    }
                    //End of Real Time SMS

                    // For Testing of SMS
                    Label14.Text = "OTP Sent to " + MobileNo;
                }
                catch (Exception ex)
                {
                    MyErrors err1 = new MyErrors();
                    string a = "USER NAME: NA FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
                    string errno = err1.Err_Insert(a);
                    Session["ErrNo"] = errno;
                    Response.Redirect("ErrorPage.aspx");
                }
            }
            else
            {
                try
                {


                    txt_OTPMobile.Enabled = false;
                    cmd_GetOTP.Enabled = false;
                    txt_OTPValidate.Enabled = true;
                    txt_OTPCaptcha.Enabled = true;
                    cmd_VerifyOTP.Enabled = true;
                    //Session["OTPValue"] = rand.Next(100000, 999999).ToString();
                    // Session["OTPValue"] = "123456";
                    Session["OTPValue"] = ConfigurationManager.AppSettings["OTPDefault"].ToString();
                    string MobileNo = txt_OTPMobile.Text;
                    Label14.Text = "OTP Sent to " + MobileNo;

                    //Login Activity Details History record                
                    string strActionOn = "Default OTP: " + ConfigurationManager.AppSettings["OTPDefault"].ToString() + " Sent to Mobile No: " + MobileNo;
                    gen.LoginActivityInsert(MobileNo, 10, strActionOn);
                }
                catch (Exception ex)
                {
                    MyErrors err1 = new MyErrors();
                    string a = "USER NAME: NA FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
                    string errno = err1.Err_Insert(a);
                    Session["ErrNo"] = errno;
                    Response.Redirect("ErrorPage.aspx");
                }
            }
        }

        protected void cmd_VerifyOTP_Click(object sender, EventArgs e)
        {
            if (txt_OTPValidate.Text.Length ==0)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check your OTP ....')", true);
                return;
            }
            else if (txt_OTPCaptcha.Text.Length == 0)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check your Captcha ....')", true);
                return;
            }
            else if (txt_OTPCaptcha.Text != Session["CaptchaText"].ToString())
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check your Captcha ....')", true);
                return;
            }
            else if (txt_OTPValidate.Text != Session["OTPValue"].ToString()) // for Real Time
            //else if (txt_OTPValidate.Text != "123456")   // For Testing
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Enter Correct OTP ....')", true);
                return;
            }
            else
            {
                txt_OTPValidate.Enabled = false;
                txt_OTPCaptcha.Enabled = false;
                cmd_VerifyOTP.Enabled = false;
                ImageButton1.Enabled = false;

                //txt_OTPValidate.Attributes.Remove("Enabled");
                //txt_OTPValidate.Attributes.Add("Disabled", "true");
                //txt_OTPCaptcha.Attributes.Remove("Enabled");
                //txt_OTPCaptcha.Attributes.Add("Disabled", "true");
                //cmd_VerifyOTP.Attributes.Remove("Enabled");
                //cmd_VerifyOTP.Attributes.Add("Disabled", "true");

                txt_GreMobile.Text = txt_OTPMobile.Text;
                txt_GreDate.Text =DateTime.Now.ToShortDateString();
                Panel2.Visible = true;
                Grievance_Enable();
            }
        }

        protected void Cmd_Save_Click(object sender, EventArgs e)
        {
            if (DDL_State.SelectedValue=="0")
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
            else if (txt_GreMobile.Text.Length!=10 )
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Mobile No ....')", true);
                return;
            }
            else if (!Regex.IsMatch(txt_GreMobile.Text, "^[0-9]+"))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Mobile No with Digits ....')", true);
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
            //else if (Regex.IsMatch(txt_Gname.Text, "[@='!$%&*_;:<>?{}~|\\`]"))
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
            //else if (Regex.IsMatch(txt_Subject.Text, "[@='!$%&*_;:<>?{}~|\\`]"))   
            else if (CheckSpecialChars.checkChar(txt_Subject.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Subject should not contain Special Characters....')", true);
                return;
            }
            else
            {
                //Validates the PDF file 
                //string theFilename = "_" + DateTime.Now.Day.ToString() + DateTime.Now.Month.ToString() + DateTime.Now.Year.ToString() + "_" + DateTime.Now.Hour.ToString() + DateTime.Now.Minute.ToString() + DateTime.Now.Second.ToString() + "_" + DateTime.Now.Millisecond.ToString();
                //string thefileextension = Path.GetExtension(FileUpload1.FileName);
                //HttpPostedFile f = (HttpPostedFile)FileUpload1.PostedFile;
                //int filesize = f.ContentLength;
                MyFileUpload fupload = new MyFileUpload();
                fupload.MyFile(FileUpload1);
                //Response.Write("Hasfile=" + FileUpload1.HasFile + "<br>");
                //Response.Write("filetype=" + fupload.getFileType().ToLower() + "<br>");
                //Response.Write("contenttype=" + FileUpload1.PostedFile.ContentType.ToLower().Equals("application/pdf") + "<br>");
                if ((FileUpload1.HasFile &&  fupload.getFileType().ToLower() == ".pdf") && (FileUpload1.PostedFile.ContentType.ToLower().Equals("application/pdf")))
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
                    string pgcno,appno;
                    using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                    {
                        SqlCommand cmd = new SqlCommand("OnlineApplication_Insert", con);
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2).Value = DDL_State.SelectedValue;
                        cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4).Value = DDL_District.SelectedValue;
                        cmd.Parameters.Add("@Tcode", SqlDbType.VarChar, 7).Value = DDL_Taluk.SelectedValue;
                        cmd.Parameters.Add("@HPcode", SqlDbType.VarChar, 10).Value = DDL_Hobli.SelectedValue;
                        cmd.Parameters.Add("@Vcode", SqlDbType.VarChar, 13).Value = DDL_Village.SelectedValue;
                        cmd.Parameters.Add("@PGCName", SqlDbType.NVarChar, 100).Value = txt_Gname.Text;
                        cmd.Parameters.Add("@PGCDate", SqlDbType.VarChar, 15).Value = txt_GreDate.Text;
                        cmd.Parameters.Add("@PGCSub", SqlDbType.NVarChar, 2500).Value = txt_Subject.Text;
                        cmd.Parameters.Add("@AppTele", SqlDbType.VarChar, 15).Value = txt_GreMobile.Text;
                        cmd.Parameters.Add("@Scanned_Image_Path", SqlDbType.VarChar, 300).Value = "";
                        cmd.Parameters.Add("@Scanned_Image_Type", SqlDbType.VarChar, 50).Value = "";
                        cmd.Parameters.Add("@PGstat", SqlDbType.VarChar, 2).Value = "P";
                        cmd.Parameters.Add("@createdby", SqlDbType.VarChar, 50).Value = "Public";
                        cmd.Parameters.Add("@Actdet", SqlDbType.NVarChar, 3000).Value = "Received from Public on : " + DateTime.Now.ToShortDateString();

                        cmd.Parameters.Add("@NewNum", SqlDbType.VarChar, 14).Direction = ParameterDirection.Output;

                        con.Open();
                        cmd.ExecuteNonQuery();
                        pgcno = cmd.Parameters["@NewNum"].Value.ToString();
                        appno = "Your PGC Application No.: " + cmd.Parameters["@NewNum"].Value.ToString() + " has been sent to PGC Section. District Administration, Bidar";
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
                        cmd.Parameters.Add("@Scanned_Image_Path", SqlDbType.VarChar, 300).Value = pgcno +fupload.getFileName();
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
                    //    cmd.Parameters.Add("@Action_On", SqlDbType.VarChar, 200).Value = "Online PGC by public: " + pgcno;
                    //    con.Open();
                    //    cmd.ExecuteNonQuery();
                    //}

                    //Login Activity Details History record
                    string strActionOn = "Online-New PGC : " + pgcno + " Created for Dirstrict: " + DDL_District.SelectedValue + "/" + DDL_District.SelectedItem.Text + " Taluk: " + DDL_Taluk.SelectedValue + "/" + DDL_Taluk.SelectedItem + " Hobli: " + DDL_Hobli.SelectedValue + "/" + DDL_Hobli.SelectedItem.Text + " Village: " + DDL_Village.SelectedValue + "/" + DDL_Village.SelectedItem.Text + " and Applicant Name: " + txt_Gname.Text;
                    gen.LoginActivityInsert(txt_GreMobile.Text, 11, strActionOn);

                    //Sending SMS Enable Status in WebConfig
                    if (ConfigurationManager.AppSettings["SendSMSStatus"].ToString() == "YES")
                    {
                        //Beginning of Sending Real Time SMS
                        //Your PGC Application No.: {#var#} has been sent to PGC Section. District Administration, Bidar
                        //Template ID='1107161726461168476'
                        //appno = "Your PGC Application No.: " + cmd.Parameters["@NewNum"].Value.ToString() + " has been sent to PGC Section. District Administration, Bidar";
                        //Your PGC Application No.: {#var#} has been sent to PGC Section. District Administration, Bidar
                        //string SMSResult = sms.sendOTPMSG("Mobile_1-DCBIDR", "dcbidr@1234", "DCBIDR", txt_OTPMobile.Text, SMSMsg, "e8b550fe-87d0-49d6-8a17-61653ac568f3", "1107161726454598590");

                        string Username = System.Configuration.ConfigurationManager.AppSettings["SMSUsername"].ToString();
                        string Password = System.Configuration.ConfigurationManager.AppSettings["SMSPassword"].ToString();
                        string Senderid = System.Configuration.ConfigurationManager.AppSettings["SMSSenderID"].ToString();
                        string MobileNo = txt_GreMobile.Text;
                        string SMSKey = System.Configuration.ConfigurationManager.AppSettings["SMSServiceKey"].ToString();
                        string SMSTemplateID = System.Configuration.ConfigurationManager.AppSettings["PublicPGCSMSOTPTemplateID"].ToString();
                        SMSHttpPostClient sms = new SMSHttpPostClient();

                        string SMSResult = sms.sendOTPMSG(Username, Password, Senderid, MobileNo, appno, SMSKey, SMSTemplateID);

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
                                cmd.Parameters.Add("@OTPValue", SqlDbType.VarChar, 250).Value = appno;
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
                    

                    
                    Grievance_Disable();
                }
                catch(Exception ex)
                {
                    MyErrors err1 = new MyErrors();
                    string a = "USER NAME: NA FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
                    string errno = err1.Err_Insert(a);
                    Session["ErrNo"] = errno;
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Some Technical Problem is Occured. Contact Administrator with Error No: " + errno + "')", true);
                    Response.Redirect("ErrorPage.aspx");
                }
            }
        }

        protected void Cmd_Close_Click(object sender, EventArgs e)
        {
            Response.Redirect("Login.aspx");
        }

       
    }
}