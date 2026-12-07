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
            DDL_Panchayat.Enabled = true;
            DDL_Village.Enabled = true;
            DDL_Scheme.Enabled = true;
            DDL_SchemeIssue.Enabled = pnlSchemeIssue.Visible && DDL_SchemeIssue.Items.Count > 1;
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
            DDL_Panchayat.Enabled = false;
            DDL_Village.Enabled = false;
            DDL_Scheme.Enabled = false;
            DDL_SchemeIssue.Enabled = false;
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
            //DDL_Panchayat.SelectedValue = 0;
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
            if (DDL_State.SelectedValue == "0")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(),
                    "alertmessage",
                    "javascript:alert('Select State ....')", true);
                return;
            }
            else if (DDL_District.SelectedValue == "0")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(),
                    "alertmessage",
                    "javascript:alert('Select District ....')", true);
                return;
            }
            else if (DDL_Taluk.SelectedValue == "0")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(),
                    "alertmessage",
                    "javascript:alert('Select Taluk ....')", true);
                return;
            }
            else if (DDL_Panchayat.SelectedValue == "0")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(),
                    "alertmessage",
                    "javascript:alert('Select Gram Panchayat ....')", true);
                return;
            }
            else if (DDL_Village.SelectedValue == "0")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(),
                    "alertmessage",
                    "javascript:alert('Select Village ....')", true);
                return;
            }
            else if (DDL_Scheme.SelectedValue == "0")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(),
                    "alertmessage",
                    "javascript:alert('Select Scheme or Don\\'t know / Not sure ....')",
                    true);
                return;
            }
            else if (IsBagalkotDistrict && DDL_Scheme.SelectedValue != "UNKNOWN" && DDL_SchemeIssue.SelectedValue == "0")
            {
                ScriptManager.RegisterStartupScript(
                    this, this.GetType(),
                    "alertmessage",
                    "alert('Select Related Issue ....')",
                    true);

                return;
            }
            else if (txt_GreMobile.Text.Length != 10)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(),
                    "alertmessage",
                    "javascript:alert('Check Mobile No ....')", true);
                return;
            }
            else if (!Regex.IsMatch(txt_GreMobile.Text, "^[0-9]+"))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(),
                    "alertmessage",
                    "javascript:alert('Mobile No with Digits ....')", true);
                return;
            }
            else if (txt_GreDate.Text.Length != 10)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(),
                    "alertmessage",
                    "javascript:alert('Check Date ....')", true);
                return;
            }
            else if (!Regex.IsMatch(txt_GreDate.Text, "^[0-9]+"))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(),
                    "alertmessage",
                    "javascript:alert('Check Date DD/MM/YYYY ....')", true);
                return;
            }
            else if (txt_Gname.Text.Length == 0)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(),
                    "alertmessage",
                    "javascript:alert('Enter Name ....')", true);
                return;
            }
            else if (CheckSpecialChars.checkChar(txt_Gname.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(),
                    "alertmessage",
                    "javascript:alert('Name should not contain Special Characters ....')",
                    true);
                return;
            }
            else if (txt_Subject.Text.Length == 0)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(),
                    "alertmessage",
                    "javascript:alert('Enter Subject ....')", true);
                return;
            }
            else if (CheckSpecialChars.checkChar(txt_Subject.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(),
                    "alertmessage",
                    "javascript:alert('Subject should not contain Special Characters....')",
                    true);
                return;
            }
            else
            {
                // ---------------------------------------------------------
                // 1. Validate uploaded PDF
                // ---------------------------------------------------------

                MyFileUpload fupload = new MyFileUpload();
                fupload.MyFile(FileUpload1);

                if ((FileUpload1.HasFile &&
                     fupload.getFileType().ToLower() == ".pdf") &&
                    (FileUpload1.PostedFile.ContentType.ToLower()
                        .Equals("application/pdf")))
                {
                    // Retain existing 1 MB limit
                    if (fupload.getFileSize() > 1048576)
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(),
                            "alertmessage",
                            "javascript:alert('File size should be less than 1 MB')",
                            true);
                        return;
                    }

                    // Validate actual PDF header
                    System.IO.BinaryReader r =
                        new System.IO.BinaryReader(
                            FileUpload1.PostedFile.InputStream);

                    string fileclass = "";
                    byte buffer;

                    try
                    {
                        buffer = r.ReadByte();
                        fileclass = buffer.ToString();

                        buffer = r.ReadByte();
                        fileclass += buffer.ToString();
                    }
                    catch (Exception ex)
                    {
                        MyErrors err1 = new MyErrors();

                        string a = "USER NAME: NA FORM NAME: " +
                            Path.GetFileNameWithoutExtension(Request.Path).ToString() +
                            " EXCEPTION DESCRIPTION: " + ex.ToString();

                        string errno = err1.Err_Insert(a);
                        Session["ErrNo"] = errno;

                        Response.Redirect("ErrorPage.aspx");
                        return;
                    }

                    // 3780 represents PDF header
                    if (fileclass != "3780")
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(),
                            "alertmessage",
                            "javascript:alert('Upload only PDF file.')", true);
                        return;
                    }

                    // Reset stream position after reading header
                    FileUpload1.PostedFile.InputStream.Position = 0;
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(),
                        "alertmessage",
                        "javascript:alert('Scanned file should be pdf format only..')",
                        true);
                    return;
                }

                try
                {
                    // ---------------------------------------------------------
                    // 2. Prepare Scheme details
                    // ---------------------------------------------------------

                    bool isUnknownScheme = DDL_Scheme.SelectedValue == "UNKNOWN";

                    object schemeId = DBNull.Value;
                    object schemeIssueId = DBNull.Value;

                    if (!isUnknownScheme)
                    {
                        int parsedSchemeId;

                        if (!int.TryParse(
                            DDL_Scheme.SelectedValue,
                            out parsedSchemeId))
                        {
                            throw new Exception("Invalid Scheme selection.");
                        }

                        schemeId = parsedSchemeId;
                    }

                    // Issue is applicable only to Bagalkot known schemes.
                    if (IsBagalkotDistrict && !isUnknownScheme)
                    {
                        int parsedIssueId;

                        if (!int.TryParse(
                            DDL_SchemeIssue.SelectedValue,
                            out parsedIssueId))
                        {
                            throw new Exception("Invalid Scheme Issue selection.");
                        }

                        schemeIssueId = parsedIssueId;
                    }

                    // ---------------------------------------------------------
                    // 3. Insert grievance using routed procedure
                    // ---------------------------------------------------------

                    string pgcno = "";

                    // Retain original SMS message for now.
                    // SMS template changes will be handled separately.
                    string appno = "";

                    using (SqlConnection con = new SqlConnection(
                        ConfigurationManager.ConnectionStrings["PGCCon"]
                            .ConnectionString))
                    {
                        SqlCommand cmd = new SqlCommand(
                            "OnlineApplication_Insert_Routed", con);

                        cmd.CommandType = CommandType.StoredProcedure;

                        cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2)
                            .Value = DDL_State.SelectedValue;

                        cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4)
                            .Value = DDL_District.SelectedValue;

                        cmd.Parameters.Add("@Tcode", SqlDbType.VarChar, 7)
                            .Value = DDL_Taluk.SelectedValue;

                        cmd.Parameters.Add("@PanchayatCode", SqlDbType.VarChar, 10)
                            .Value = DDL_Panchayat.SelectedValue;

                        cmd.Parameters.Add("@Vcode", SqlDbType.VarChar, 13)
                            .Value = DDL_Village.SelectedValue;

                        cmd.Parameters.Add("@Scheme_ID", SqlDbType.Int)
                            .Value = schemeId;

                        cmd.Parameters.Add("@Scheme_Issue_ID", SqlDbType.Int)
                            .Value = schemeIssueId;

                        cmd.Parameters.Add("@IsUnknownScheme", SqlDbType.Bit)
                            .Value = isUnknownScheme;


                        cmd.Parameters.Add("@PGCname", SqlDbType.NVarChar, 100)
                            .Value = txt_Gname.Text.Trim();

                        // Procedure expects dd/MM/yyyy
                        cmd.Parameters.Add("@PGCDate", SqlDbType.VarChar, 15)
                            .Value = DateTime.Now.ToString("dd/MM/yyyy");

                        cmd.Parameters.Add("@PGCSub", SqlDbType.NVarChar, 2500)
                            .Value = txt_Subject.Text.Trim();

                        cmd.Parameters.Add("@AppTele", SqlDbType.VarChar, 15)
                            .Value = txt_GreMobile.Text;

                        cmd.Parameters.Add("@Scanned_Image_Path", SqlDbType.VarChar, 300)
                            .Value = "";

                        cmd.Parameters.Add("@Scanned_Image_Type", SqlDbType.VarChar, 50)
                            .Value = "";

                        cmd.Parameters.Add("@PGStat", SqlDbType.VarChar, 2)
                            .Value = "P";

                        cmd.Parameters.Add("@Createdby", SqlDbType.VarChar, 50)
                            .Value = "Public";

                        cmd.Parameters.Add("@Actdet", SqlDbType.NVarChar, 3000)
                            .Value = "Received from Public on : " +
                                     DateTime.Now.ToShortDateString();

                        SqlParameter outputParameter =
                            cmd.Parameters.Add("@NewNum", SqlDbType.VarChar, 14);

                        outputParameter.Direction = ParameterDirection.Output;

                        con.Open();
                        cmd.ExecuteNonQuery();

                        pgcno = Convert.ToString(outputParameter.Value);
                    }

                    if (string.IsNullOrEmpty(pgcno))
                    {
                        throw new Exception(
                            "PGC number was not generated by the routed procedure.");
                    }

                    // ---------------------------------------------------------
                    // 4. Retrieve actual assigned office and route
                    // ---------------------------------------------------------

                    string actualRoute = "";
                    string assignedOffice = "";

                    using (SqlConnection con = new SqlConnection(
                        ConfigurationManager.ConnectionStrings["PGCCon"]
                            .ConnectionString))
                    {
                        string query = @"
                    SELECT TOP 1
                        r.Actual_Route,
                        o.Office_Name_Eng
                    FROM PGC_Routing_Log r
                    LEFT JOIN office_mast o
                        ON o.State_Code = r.State_Code
                        AND o.District_Code = r.District_Code
                        AND o.Dept_Code = r.Assigned_Dept_Code
                        AND o.Office_Code = r.Assigned_Office_Code
                    WHERE r.PGC_No = @PGCNo
                    ORDER BY r.Routing_Log_ID DESC";

                        using (SqlCommand cmd = new SqlCommand(query, con))
                        {
                            cmd.Parameters.Add("@PGCNo", SqlDbType.VarChar, 14)
                                .Value = pgcno;

                            con.Open();

                            using (SqlDataReader reader = cmd.ExecuteReader())
                            {
                                if (reader.Read())
                                {
                                    actualRoute =
                                        Convert.ToString(reader["Actual_Route"]);

                                    assignedOffice =
                                        reader["Office_Name_Eng"] == DBNull.Value
                                        ? ""
                                        : Convert.ToString(reader["Office_Name_Eng"]);
                                }
                            }
                        }
                    }

                    if (string.IsNullOrEmpty(actualRoute))
                    {
                        throw new Exception(
                            "Routing details not found for PGC No: " + pgcno);
                    }

                    // ---------------------------------------------------------
                    // 5. Prepare confirmation and existing SMS message
                    // ---------------------------------------------------------

                    string confirmationMessage;

                    if (actualRoute == "PDO")
                    {
                        confirmationMessage =
                            "Your PGC Application No.: " + pgcno +
                            " has been forwarded to " + assignedOffice +
                            ", Bagalkot District.";
                    }
                    else if (actualRoute == "PGC_SECTION")
                    {
                        confirmationMessage =
                            "Your PGC Application No.: " + pgcno +
                            " has been received by PGC Section, Bagalkot District.";
                    }
                    else
                    {
                        throw new Exception(
                            "Unexpected routing result: " + actualRoute);
                    }

                    // Keep existing SMS text/template unchanged for now.
                    appno = "Your PGC Application No.: " + pgcno +
                            " has been sent to PGC Section. District Administration, Bidar";

                    // ---------------------------------------------------------
                    // 6. Save uploaded PDF
                    // ---------------------------------------------------------

                    string basePath = ConfigurationManager.AppSettings["PGCFilesPath"];

                    if (string.IsNullOrWhiteSpace(basePath))
                    {
                        throw new ConfigurationErrorsException(
                            "PGCFilesPath is not configured in Web.config.");
                    }

                    if (!Directory.Exists(basePath))
                    {
                        Directory.CreateDirectory(basePath);
                    }

                    string fname =
                        pgcno + fupload.getFileName() + fupload.getFileType();

                    string fullBasePath = Path.GetFullPath(basePath);
                    string filePath = Path.GetFullPath(Path.Combine(fullBasePath, fname));

                    string basePathPrefix =
                        fullBasePath.TrimEnd(Path.DirectorySeparatorChar,
                                             Path.AltDirectorySeparatorChar)
                        + Path.DirectorySeparatorChar;

                    if (!string.Equals(Path.GetFileName(fname), fname,
                                       StringComparison.Ordinal) ||
                        !filePath.StartsWith(basePathPrefix,
                                             StringComparison.OrdinalIgnoreCase))
                    {
                        throw new Exception("Invalid document filename/path.");
                    }

                    // Save the uploaded PDF exactly once.
                    FileUpload1.SaveAs(filePath);

                    // ---------------------------------------------------------
                    // 7. Update scanned image path and type
                    // ---------------------------------------------------------

                    using (SqlConnection con = new SqlConnection(
                        ConfigurationManager.ConnectionStrings["PGCCon"]
                            .ConnectionString))
                    {
                        SqlCommand cmd = new SqlCommand(
                            "UpdatePGCDetailsScanned_Imagepath", con);

                        cmd.CommandType = CommandType.StoredProcedure;

                        cmd.Parameters.Add("@pgcno", SqlDbType.VarChar, 14)
                            .Value = pgcno;

                        cmd.Parameters.Add("@Scanned_Image_Path", SqlDbType.VarChar, 300)
                            .Value = pgcno + fupload.getFileName();

                        cmd.Parameters.Add("@Scanned_Image_Type", SqlDbType.VarChar, 50)
                            .Value = fupload.getFileType();

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }

                    // ---------------------------------------------------------
                    // 8. Insert Login Activity Details
                    // ---------------------------------------------------------

                    string strActionOn =
                        "Online-New PGC : " + pgcno +
                        " Created for District: " +
                        DDL_District.SelectedValue + "/" +
                        DDL_District.SelectedItem.Text +
                        " Taluk: " +
                        DDL_Taluk.SelectedValue + "/" +
                        DDL_Taluk.SelectedItem.Text +
                        " Gram Panchayat: " +
                        DDL_Panchayat.SelectedValue + "/" +
                        DDL_Panchayat.SelectedItem.Text +
                        " Village: " +
                        DDL_Village.SelectedValue + "/" +
                        DDL_Village.SelectedItem.Text +
                        " Scheme: " +
                        DDL_Scheme.SelectedItem.Text +
                        " and Applicant Name: " + txt_Gname.Text;

                    gen.LoginActivityInsert(
                        txt_GreMobile.Text, 11, strActionOn);

                    // ---------------------------------------------------------
                    // 9. Existing SMS functionality - unchanged
                    // ---------------------------------------------------------

                    if (ConfigurationManager.AppSettings["SendSMSStatus"]
                        .ToString() == "YES")
                    {
                        // Existing SMS configuration
                        string Username =
                            ConfigurationManager.AppSettings["SMSUsername"].ToString();

                        string Password =
                            ConfigurationManager.AppSettings["SMSPassword"].ToString();

                        string Senderid =
                            ConfigurationManager.AppSettings["SMSSenderID"].ToString();

                        string MobileNo = txt_GreMobile.Text;

                        string SMSKey =
                            ConfigurationManager.AppSettings["SMSServiceKey"].ToString();

                        string SMSTemplateID =
                            ConfigurationManager.AppSettings[
                                "PublicPGCSMSOTPTemplateID"].ToString();

                        SMSHttpPostClient sms = new SMSHttpPostClient();

                        string SMSResult = sms.sendOTPMSG(
                            Username,
                            Password,
                            Senderid,
                            MobileNo,
                            appno,
                            SMSKey,
                            SMSTemplateID);

                        if (SMSResult.Substring(0, 3).ToString() == "402")
                        {
                            // Existing OTP_Details insertion
                            using (SqlConnection con = new SqlConnection(
                                ConfigurationManager.ConnectionStrings["PGCCon"]
                                    .ConnectionString))
                            {
                                SqlCommand cmd = new SqlCommand(
                                    "OTP_Details_Insert", con);

                                cmd.CommandType = CommandType.StoredProcedure;

                                cmd.Parameters.Add("@Mobileno", SqlDbType.VarChar, 10)
                                    .Value = MobileNo;

                                cmd.Parameters.Add("@OTPValue", SqlDbType.VarChar, 250)
                                    .Value = appno;

                                con.Open();
                                cmd.ExecuteNonQuery();
                            }

                            ScriptManager.RegisterStartupScript(this, this.GetType(),
                                "alertmessage",
                                "javascript:alert('" + confirmationMessage + "')",
                                true);
                        }
                        else
                        {
                            confirmationMessage =
                                confirmationMessage + " Problem in Sending SMS";

                            ScriptManager.RegisterStartupScript(this, this.GetType(),
                                "alertmessage",
                                "javascript:alert('" + confirmationMessage + "')",
                                true);
                        }
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(),
                            "alertmessage",
                            "javascript:alert('" + confirmationMessage + "')",
                            true);
                    }

                    // ---------------------------------------------------------
                    // 10. Disable grievance form after successful submission
                    // ---------------------------------------------------------

                    Grievance_Disable();
                }
                catch (Exception ex)
                {
                    MyErrors err1 = new MyErrors();

                    string a = "USER NAME: NA FORM NAME: " +
                        Path.GetFileNameWithoutExtension(Request.Path).ToString() +
                        " EXCEPTION DESCRIPTION: " + ex.ToString();

                    string errno = err1.Err_Insert(a);
                    Session["ErrNo"] = errno;

                    Response.Redirect("ErrorPage.aspx");
                }
            }
        }

        protected void Cmd_Close_Click(object sender, EventArgs e)
        {
            Response.Redirect("Login.aspx");
        }


        private bool IsBagalkotDistrict
        {
            get
            {
                return DDL_State.SelectedValue == "15"
                    && DDL_District.SelectedValue == "1501";
            }
        }

        private void ClearSchemeIssues()
        {
            pnlSchemeIssue.Visible = false;

            DDL_SchemeIssue.Items.Clear();

            DDL_SchemeIssue.Items.Add(
                new ListItem("-- Select Related Issue --", "0"));

            DDL_SchemeIssue.Enabled = false;
        }

        protected void LocationSelectionChanged(object sender, EventArgs e)
        {
            // Clear previously selected scheme and related issues.
            DDL_Scheme.ClearSelection();
            DDL_Scheme.Items.Clear();

            ClearSchemeIssues();
        }

        protected void DDL_Scheme_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindSchemeIssues();
        }

        private void BindSchemeIssues()
        {
            ClearSchemeIssues();

            // Issue categories are currently configured only for Bagalkot.
            if (!IsBagalkotDistrict)
                return;

            // No issue selection for Don't know / Not sure.
            int schemeId;

            if (!int.TryParse(DDL_Scheme.SelectedValue, out schemeId))
                return;

            pnlSchemeIssue.Visible = true;

            string connectionString =
                ConfigurationManager.ConnectionStrings["PGCCon"]
                    .ConnectionString;

            string query = @"
                            SELECT
                                Scheme_Issue_ID,
                                Issue_Name
                            FROM dbo.Scheme_Issue_Mast
                            WHERE Scheme_ID = @Scheme_ID
                              AND Is_Active = 1
                            ORDER BY Display_Order, Issue_Name";

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.Add("@Scheme_ID", SqlDbType.Int)
                    .Value = schemeId;

                using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();

                    adapter.Fill(dt);

                    DDL_SchemeIssue.DataSource = dt;
                    DDL_SchemeIssue.DataTextField = "Issue_Name";
                    DDL_SchemeIssue.DataValueField = "Scheme_Issue_ID";
                    DDL_SchemeIssue.DataBind();
                }
            }

            DDL_SchemeIssue.Items.Insert(
                0,
                new ListItem("-- Select Related Issue --", "0"));

            DDL_SchemeIssue.Enabled =
                DDL_SchemeIssue.Items.Count > 1;
        }

        protected void DDL_Scheme_DataBound(object sender, EventArgs e)
        {
            DDL_Scheme.Items.Insert(
                0,
                new ListItem("Don't know / Not sure", "UNKNOWN"));

            DDL_Scheme.Items.Insert(
                0,
                new ListItem("-- Select Scheme --", "0"));
        }

    }
}