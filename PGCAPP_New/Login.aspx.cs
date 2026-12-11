using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Security.Cryptography;
using System.Text;
using System.Net.NetworkInformation;
using System.Text.RegularExpressions;
using System.Data.SqlClient;
using System.Data;
using System.Web.SessionState;
using System.Reflection;
using System.IO;
using System.Configuration;

namespace PGCAPP_New
{
    public partial class Login : System.Web.UI.Page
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

        public string LastLoginDate(String uName)
        {
            using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
            {
                SqlCommand cmd = new SqlCommand("Last_Login_Datetime", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.Add("@uid", SqlDbType.VarChar, 50).Value = uName;
                con.Open();
                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataSet dt = new DataSet();
                dt.Clear();
                sda.Fill(dt);
                if (dt.Tables[0].Rows.Count > 1)
                {
                    return dt.Tables[0].Rows[1][0].ToString();  // fetches Second record 
                }
                else
                {
                    return "NA";
                }
            }
        }

        public int loginFailedCount(String uName)
        {
            using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
            {
                SqlCommand cmd = new SqlCommand("Login_Attempt_Count", con);
                cmd.CommandType = CommandType.StoredProcedure;

                cmd.Parameters.Add("@Lid", SqlDbType.VarChar, 50).Value = uName;
                cmd.Parameters.Add("@LoginCount", SqlDbType.Int).Direction = ParameterDirection.Output;

                con.Open();
                cmd.ExecuteNonQuery();
                int failedCount = Convert.ToInt32(cmd.Parameters["@LoginCount"].Value);
                return failedCount;
            }
        }



        void RegenerateId()
        {
            var manager = new SessionIDManager();
            string oldId = manager.GetSessionID(Context);
            string newId = manager.CreateSessionID(Context);
            bool isAdd, isRedir;
            manager.SaveSessionID(Context, newId, out isRedir, out isAdd);
            var ctx = HttpContext.Current.ApplicationInstance;
            HttpModuleCollection mods = ctx.Modules;
            var ssm = (SessionStateModule)mods.Get("Session");
            var fields = ssm.GetType().GetFields(BindingFlags.NonPublic | BindingFlags.Instance);
            SessionStateStoreProviderBase store = null;
            FieldInfo rqIdField = null;
            FieldInfo rqLockIdField = null;
            FieldInfo rqStateNotFoundField = null;
            foreach (var field in fields)
            {
                if (field.Name.Equals("_store")) store = (SessionStateStoreProviderBase)field.GetValue(ssm);
                if (field.Name.Equals("_rqId")) rqIdField = field;
                if (field.Name.Equals("_rqLockId")) rqLockIdField = field;
                if (field.Name.Equals("_rqSessionStateNotFound")) rqStateNotFoundField = field;
            }
            object lockId = rqLockIdField.GetValue(ssm);
            if ((lockId != null) && (oldId != null)) store.ReleaseItemExclusive(Context, oldId, lockId);
            rqStateNotFoundField.SetValue(ssm, true);
            rqIdField.SetValue(ssm, newId);
            Session.Remove(oldId);  // to remove old session id
        }

        public int ValidateUser(String uName, String PWD, String rnd)
        {
            using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
            {
                SqlCommand cmd = new SqlCommand("Login_Exists_Qry", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.Add("@LoginID", SqlDbType.VarChar, 50).Value = uName;
                con.Open();
                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataSet dt = new DataSet();
                dt.Clear();
                sda.Fill(dt);
                if (dt.Tables[0].Rows.Count == 0)
                    return 0;  // Username not exists
                else
                {
                    SHA512 sha512 = SHA512Managed.Create();
                    byte[] hash1 = sha512.ComputeHash(Encoding.UTF8.GetBytes(dt.Tables[0].Rows[0]["Password"].ToString() + Session["thr"].ToString()));
                    StringBuilder result1 = new StringBuilder();
                    for (int i = 0; i < hash1.Length; i++)
                    {
                        result1.Append(hash1[i].ToString("x2"));
                    }
                    if (result1.ToString() == PWD)
                    {

                        //ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Password Matched.')", true);
                        return 1;
                    }
                    else
                    {

                        return 0;
                    }
                }
            }

        }
        protected void Page_Load(object sender, EventArgs e)
        {

            if (IsPostBack == false)
            {
                Session.LCID = 2057;
                Session["ParentURL"] = Request.Url.Host;
                Session["thr"] = rand.Next().ToString();  // to generate random number        
                hr.Value = Session["thr"].ToString();
                //Session["pwd"] = Crypto.SHA512("Admin@123");
                //cmd_login.Attributes.Add("onclick", "return Encryptpwd()");
                //Response.Write("Session ID=" + Session.SessionID.ToString() + "<br>");
                //Response.Write("URL Host=" + Session["ParentURL"].ToString() + "<br>");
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

        protected void cmd_login_Click(object sender, EventArgs e)
        {
            int nDays;
            string IsPasswordReset = "";
            object thrs = Session["thr"];
            try
            {
                if (txt_Uname.Text.Length < 0 || txt_Uname.Text.Length > 50)
                {
                    Session["thr"] = rand.Next().ToString();  // to new generate random number        
                    hr.Value = Session["thr"].ToString();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Invalid Username/Password ....')", true);
                    return;
                }
                else if (txt_PWD.Text.Length != 128)
                {
                    Session["thr"] = rand.Next().ToString();  // to new generate random number        
                    hr.Value = Session["thr"].ToString();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Invalid Username/Password ....')", true);
                    return;
                }
                else if (!(Regex.IsMatch(txt_Uname.Text, "^[a-zA-Z0-9_]+$") && Regex.IsMatch(thrs?.ToString(), "^[0-9]+")))
                {
                    Session["thr"] = rand.Next().ToString();  // to new generate random number        
                    hr.Value = Session["thr"].ToString();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Username')", true);
                    return;
                }
                else if (Session["CaptchaText"].ToString() != txt_Vcode.Text)
                {
                    Session["thr"] = rand.Next().ToString();  // to new generate random number        
                    hr.Value = Session["thr"].ToString();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Please Check Verification Code.')", true);
                    return;
                }
                // else if (loginFailedCount(txt_Uname.Text) == 5)
                else if (loginFailedCount(txt_Uname.Text) == Convert.ToInt32(ConfigurationManager.AppSettings["LoginAttempts"].ToString()))
                {
                    Session["thr"] = rand.Next().ToString();  // to new generate random number        
                    hr.Value = Session["thr"].ToString();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Maximum Attempts Reached.  Locked for the Day ....')", true);
                    return;
                }
                else if (ValidateUser(txt_Uname.Text, txt_PWD.Text, Session["thr"].ToString()) == 0)
                {
                    string clientip = gen.getIP();
                    string macs = gen.getMac();

                    //Response.Write("uname=" + txt_Uname.Text + "<br>");
                    //Response.Write("clientip=" + clientip + "<br>");
                    //Response.Write("macs=" + macs + "<br>");

                    // Inserts failed attempts into Login_Attempt_Details
                    using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                    {

                        SqlCommand cmd = new SqlCommand("Login_Attempt_Insert", con);
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.Add("@Lid", SqlDbType.VarChar, 50).Value = txt_Uname.Text;
                        cmd.Parameters.Add("@LoginStatus", SqlDbType.VarChar, 50).Value = "Failed";
                        cmd.Parameters.Add("@Client_IP", SqlDbType.VarChar, 50).Value = clientip;
                        cmd.Parameters.Add("@Client_MAC", SqlDbType.VarChar, 50).Value = macs;
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }

                    // Inserts failed attempts into Login_Acctivity_Details
                    //using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                    //{
                    //    SqlCommand cmd = new SqlCommand("Login_Activity_Details_Insert", con);
                    //    cmd.CommandType = CommandType.StoredProcedure;
                    //    cmd.Parameters.Add("@Lid", SqlDbType.VarChar, 50).Value = txt_Uname.Text;
                    //    cmd.Parameters.Add("@activity_date", SqlDbType.DateTime).Value = DateTime.Now;
                    //    cmd.Parameters.Add("@activity_code", SqlDbType.SmallInt).Value = 7;
                    //    cmd.Parameters.Add("@Client_IP", SqlDbType.VarChar, 50).Value = clientip;
                    //    cmd.Parameters.Add("@Client_MAC", SqlDbType.VarChar, 50).Value = macs;
                    //    cmd.Parameters.Add("@Action_On", SqlDbType.VarChar, 50).Value = "Failed Login of " + txt_Uname.Text;
                    //    con.Open();
                    //    cmd.ExecuteNonQuery();
                    //}

                    string strActionOn = "Failed Login of " + txt_Uname.Text;
                    gen.LoginActivityInsert(txt_Uname.Text, 7, strActionOn);


                    //Response.Write("count=" + loginFailedCount(txt_Uname.Text).ToString());
                    Session["thr"] = rand.Next().ToString();  // to new generate random number        
                    hr.Value = Session["thr"].ToString();
                    string Msg = "Username/Password not matched. " + (Convert.ToInt32(ConfigurationManager.AppSettings["LoginAttempts"].ToString()) - loginFailedCount(txt_Uname.Text)).ToString() + " Attempts Left.";
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('" + Msg + "')", true);
                    return;
                }
                else
                {
                    string clientip = gen.getIP();
                    string macs = gen.getMac();
                    //Inserts Success attempts into Login_Attempt_Details
                    using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                    {

                        SqlCommand cmd = new SqlCommand("Login_Attempt_Insert", con);
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.Add("@Lid", SqlDbType.VarChar, 50).Value = txt_Uname.Text;
                        cmd.Parameters.Add("@LoginStatus", SqlDbType.VarChar, 50).Value = "Success";
                        cmd.Parameters.Add("@Client_IP", SqlDbType.VarChar, 50).Value = clientip;
                        cmd.Parameters.Add("@Client_MAC", SqlDbType.VarChar, 50).Value = macs;
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }

                    // Delete any failed attempts during the day, once login is succeeded in login_Attempt_Details table
                    using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                    {
                        SqlCommand cmd = new SqlCommand("Login_Attempt_Delete", con);
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.Add("@Lid", SqlDbType.VarChar, 50).Value = txt_Uname.Text;
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }

                    // Inserts Success attempts into Login_Acctivity_Details
                    //using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                    //{
                    //    SqlCommand cmd = new SqlCommand("Login_Activity_Details_Insert", con);
                    //    cmd.CommandType = CommandType.StoredProcedure;
                    //    cmd.Parameters.Add("@Lid", SqlDbType.VarChar, 50).Value = txt_Uname.Text;
                    //    cmd.Parameters.Add("@activity_date", SqlDbType.DateTime).Value = DateTime.Now;
                    //    cmd.Parameters.Add("@activity_code", SqlDbType.SmallInt).Value = 6;
                    //    cmd.Parameters.Add("@Client_IP", SqlDbType.VarChar, 50).Value = clientip;
                    //    cmd.Parameters.Add("@Client_MAC", SqlDbType.VarChar, 50).Value = macs;
                    //    cmd.Parameters.Add("@Action_On", SqlDbType.VarChar, 50).Value = "Successful Login of " + txt_Uname.Text;
                    //    con.Open();
                    //    cmd.ExecuteNonQuery();
                    //}

                    string strActionOn = "Successful Login of " + txt_Uname.Text;
                    gen.LoginActivityInsert(txt_Uname.Text, 6, strActionOn);




                    // update last loginflag in login table
                    using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                    {
                        SqlCommand cmd = new SqlCommand("update_loginflag", con);
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.Add("@username", SqlDbType.VarChar, 50).Value = txt_Uname.Text;
                        cmd.Parameters.Add("@flag", SqlDbType.Char, 1).Value = "Y";
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                    Session["lastlogintime"] = LastLoginDate(txt_Uname.Text);

                    //Fetches login details and stores in session variables
                    using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                    {
                        SqlCommand cmd = new SqlCommand("UnameCheck_Qry", con);
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.Add("@uname", SqlDbType.VarChar, 50).Value = txt_Uname.Text;
                        con.Open();
                        SqlDataAdapter sda = new SqlDataAdapter(cmd);
                        DataSet dt = new DataSet();
                        dt.Clear();
                        sda.Fill(dt);
                        //Response.Write("count=" +dt.Tables[0].Rows.Count.ToString() + "<br>");
                        Session["isAuthenticated"] = true;
                        Session["Statecode"] = dt.Tables[0].Rows[0]["State_Code"].ToString();
                        Session["Distcode"] = dt.Tables[0].Rows[0]["District_code"].ToString();
                        Session["Talukcode"] = dt.Tables[0].Rows[0]["Taluk_code"].ToString();
                        Session["Deptcode"] = dt.Tables[0].Rows[0]["dept_code"].ToString();
                        Session["Offcode"] = dt.Tables[0].Rows[0]["office_code"].ToString();
                        Session["loginid"] = dt.Tables[0].Rows[0]["login_id"].ToString();
                        Session["PWD"] = dt.Tables[0].Rows[0]["password"].ToString();
                        Session["Utype"] = dt.Tables[0].Rows[0]["typeofuser"].ToString();


                        nDays = Convert.ToInt32(dt.Tables[0].Rows[0]["NDays"]);
                        IsPasswordReset = dt.Tables[0].Rows[0]["IS_Password_Reset"].ToString();


                        //Response.Write("Old Session ID=" + Session.SessionID.ToString() + "<br>");
                        //Response.Write("isauthenticated=" + Session["isAuthenticated"].ToString() + "<br>");
                        //Response.Write("Statecode=" + Session["Statecode"].ToString() + "<br>");
                        //Response.Write("Distcode=" + Session["Distcode"].ToString() + "<br>");
                        //Response.Write("Talukcode=" + Session["Talukcode"].ToString() + "<br>");
                        //Response.Write("Deptcode=" + Session["Deptcode"].ToString() + "<br>");
                        //Response.Write("Offcode=" + Session["Offcode"].ToString() + "<br>");
                        //Response.Write("loginid=" + Session["loginid"].ToString() + "<br>");
                        //Response.Write("PWD=" + Session["PWD"].ToString() + "<br>");
                        //Response.Write("Utype=" + Session["Utype"].ToString() + "<br>");
                    }

                    //Fetches Department Name details
                    using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                    {
                        SqlCommand cmd = new SqlCommand("Dept_Qry", con);
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.Add("@Dcode", SqlDbType.SmallInt).Value = Session["Deptcode"];
                        con.Open();
                        SqlDataAdapter sda = new SqlDataAdapter(cmd);
                        DataSet dt = new DataSet();
                        dt.Clear();
                        sda.Fill(dt);
                        if (dt.Tables[0].Rows.Count > 0)
                        {
                            Session["Deptname"] = dt.Tables[0].Rows[0]["Dept_name_eng"].ToString();
                        }
                        else
                        {
                            Session["Deptname"] = "";
                        }

                        // Response.Write("Deptname=" + Session["Deptname"].ToString() + "<br>"); 
                    }

                    //Fetches Office Details
                    using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                    {
                        SqlCommand cmd = new SqlCommand("Office_Qry", con);
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2).Value = Session["Statecode"].ToString();
                        cmd.Parameters.Add("@Distcode", SqlDbType.VarChar, 4).Value = Session["Distcode"].ToString();
                        cmd.Parameters.Add("@Tcode", SqlDbType.VarChar, 7).Value = Session["Talukcode"].ToString();
                        cmd.Parameters.Add("@Dcode", SqlDbType.SmallInt).Value = Session["Deptcode"].ToString();
                        cmd.Parameters.Add("@Ocode", SqlDbType.SmallInt).Value = Session["Offcode"].ToString();
                        con.Open();
                        SqlDataAdapter sda = new SqlDataAdapter(cmd);
                        DataSet dt = new DataSet();
                        dt.Clear();
                        sda.Fill(dt);
                        if (dt.Tables[0].Rows.Count > 0)
                        {
                            Session["Officename"] = dt.Tables[0].Rows[0]["Office_name_eng"].ToString();
                        }
                        else
                        {
                            Session["Officename"] = "";
                        }

                        // Office_Qry may not return a district-level ZP office
                        // when its taluka filter does not match the office master row.
                        // Resolve the login's assigned office by its full geographic
                        // scope and Office_Code, without imposing a Taluk_Code filter.
                        if (Session["Utype"].ToString() == "8" &&
                            string.IsNullOrWhiteSpace(Convert.ToString(Session["Officename"])))
                        {
                            try
                            {
                                using (SqlConnection fallbackCon = new SqlConnection(
                                    System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                                using (SqlCommand fallbackCmd = new SqlCommand(@"
                                    SELECT TOP (1) Office_name_eng
                                    FROM dbo.office_mast
                                    WHERE State_code = @Scode
                                      AND District_code = @Dcode
                                      AND Dept_code = @Deptcode
                                      AND office_code = @Officecode;", fallbackCon))
                                {
                                    fallbackCmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2).Value =
                                        Session["Statecode"].ToString();
                                    fallbackCmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4).Value =
                                        Session["Distcode"].ToString();
                                    fallbackCmd.Parameters.Add("@Deptcode", SqlDbType.SmallInt).Value =
                                        Convert.ToInt16(Session["Deptcode"]);
                                    short officeCode;
                                    if (!short.TryParse(Convert.ToString(Session["Offcode"]), out officeCode))
                                        officeCode = 0;

                                    fallbackCmd.Parameters.Add("@Officecode", SqlDbType.SmallInt).Value =
                                        officeCode;

                                    fallbackCon.Open();
                                    object officeName = fallbackCmd.ExecuteScalar();

                                    if (officeName != null && officeName != DBNull.Value)
                                    {
                                        Session["Officename"] = officeName.ToString();
                                    }
                                    else
                                    {
                                        System.Diagnostics.Trace.TraceWarning(
                                            "No office_mast record found for ZP login. " +
                                            "State=" + Session["Statecode"] +
                                            ", District=" + Session["Distcode"] +
                                            ", Department=" + Session["Deptcode"] +
                                            ", Office=" + officeCode);
                                    }
                                }
                            }
                            catch (Exception officeLookupException)
                            {
                                System.Diagnostics.Trace.TraceWarning(
                                    "Unable to resolve district-level ZP office name: " +
                                    officeLookupException.Message);
                            }
                        }
                        // Response.Write("Officename=" + Session["Officename"].ToString() + "<br>");
                    }

                    RegenerateId();

                    SHA512 sha = SHA512Managed.Create();
                    string guid2 = Guid.NewGuid().ToString();
                    byte[] hash2 = sha.ComputeHash(Encoding.UTF8.GetBytes(guid2));
                    StringBuilder result2 = new StringBuilder();
                    for (int i = 0; i < hash2.Length; i++)
                    {
                        result2.Append(hash2[i].ToString("x2"));
                    }
                    Session["AuthToken"] = result2.ToString();

                    //Response.Write("isauthenticated=" + Session["isAuthenticated"].ToString() + "<br>");
                    //Response.Write("Statecode=" + Session["Statecode"].ToString() + "<br>");
                    //Response.Write("Distcode=" + Session["Distcode"].ToString() + "<br>");
                    //Response.Write("Talukcode=" + Session["Talukcode"].ToString() + "<br>");
                    //Response.Write("Deptcode=" + Session["Deptcode"].ToString() + "<br>");
                    //Response.Write("Offcode=" + Session["Offcode"].ToString() + "<br>");
                    //Response.Write("loginid=" + Session["loginid"].ToString() + "<br>");
                    //Response.Write("PWD=" + Session["PWD"].ToString() + "<br>");
                    //Response.Write("Utype=" + Session["Utype"].ToString() + "<br>");
                    //Response.Write("AuthToken=" + Session["AuthToken"].ToString() + "<br>");
                    //Response.Write("new Session ID=" + Session.SessionID.ToString() + "<br>");

                    //now create a new cokkie with this guid value
                    Response.Cookies.Add(new HttpCookie("AuthToken", result2.ToString()));
                    //ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Password matched ..')", true);

                    if (Session["Utype"].ToString() == "1")  // State Admin Page
                    {
                        Session["MasterPage"] = "~/PGCStateAdm/StateAdmSite.Master";
                        Session["MainPage"] = "~/PGCStateAdm/StateAdmMainPage.aspx";
                        Response.Redirect("~/PGCStateAdm/StateAdmMainPage.aspx", false);
                        Context.ApplicationInstance.CompleteRequest();
                        // ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('State Admin Password matched-1 ..')", true);
                    }
                    else if (Session["Utype"].ToString() == "2")  // Officer Login
                    {
                        if (IsPasswordReset == "Y" || nDays >= Convert.ToInt32(ConfigurationManager.AppSettings["ChangePasswordDays"].ToString()))
                        {
                            Session["MasterPage"] = "~/PGCOfficers/OfficerSite.Master";
                            //Session["MainPage"] = "~/CCMSApp/AdmLTEMain.aspx";
                            Session["MainPage"] = "";
                            Response.Redirect("~/PGCStateAdm/Password_Change.aspx", false);
                            Context.ApplicationInstance.CompleteRequest();
                        }
                        else
                        {
                            Session["MasterPage"] = "~/PGCOfficers/OfficerSite.Master";
                            Session["MainPage"] = "~/PGCOfficers/OfficerMainPage.aspx";
                            Response.Redirect("~/PGCOfficers/OfficerMainpage.aspx", false);
                            Context.ApplicationInstance.CompleteRequest();
                        }

                    }
                    else if (Session["Utype"].ToString() == "3")  // PGC User
                    {
                        if (IsPasswordReset == "Y" || nDays >= Convert.ToInt32(ConfigurationManager.AppSettings["ChangePasswordDays"].ToString()))
                        {
                            Session["MasterPage"] = "~/PGC/PGCSite.Master";
                            //Session["MainPage"] = "~/CCMSApp/AdmLTEMain.aspx";
                            Session["MainPage"] = "";
                            Response.Redirect("~/PGCStateAdm/Password_Change.aspx", false);
                            Context.ApplicationInstance.CompleteRequest();
                        }
                        else if (nDays>=Convert.ToInt32(ConfigurationManager.AppSettings["ChangePasswordDays"].ToString()))
                        {
                            Session["MasterPage"] = "~/PGC/PGCSite.Master";
                            //Session["MainPage"] = "~/CCMSApp/AdmLTEMain.aspx";
                            Session["MainPage"] = "";
                            Response.Redirect("~/PGCStateAdm/Password_Change.aspx", false);
                            Context.ApplicationInstance.CompleteRequest();
                        }
                        else 
                        {

                            Session["MasterPage"] = "~/PGC/PGCSite.Master";
                            Session["MainPage"] = "~/PGC/PGCMainPage.aspx";
                            Response.Redirect("~/PGC/PGCMainpage.aspx", false);
                            Context.ApplicationInstance.CompleteRequest();
                        }
                    }
                    else if (Session["Utype"].ToString() == "4")  // District Admin
                    {
                        if (IsPasswordReset == "Y" || nDays >= Convert.ToInt32(ConfigurationManager.AppSettings["ChangePasswordDays"].ToString()))
                        {
                            Session["MasterPage"] = "~/PGCDistrictAdm/DistrictAdmSite.Master";
                            //Session["MainPage"] = "~/CCMSApp/AdmLTEMain.aspx";
                            Session["MainPage"] = "";
                            Response.Redirect("~/PGCStateAdm/Password_Change.aspx", false);
                            Context.ApplicationInstance.CompleteRequest();
                        }
                        else
                        {
                            Session["MasterPage"] = "~/PGCDistrictAdm/DistrictAdmSite.Master";
                            Session["MainPage"] = "~/PGCDistrictAdm/AdmMainpage.aspx";
                            Response.Redirect("~/PGCDistrictAdm/AdmMainpage.aspx", false);
                            Context.ApplicationInstance.CompleteRequest();
                        }
                    }
                    else if (Session["Utype"].ToString() == "5")  // View
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('View User  Found ..')", true);
                    }
                    else if (Session["Utype"].ToString() == "6")  // Janaspandana
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Janaspandana User  Found ..')", true);
                    }
                    else if (Session["Utype"].ToString() == "7")  // TP Monitoring Officer
                    {
                        if (IsPasswordReset == "Y" ||
                            nDays >= Convert.ToInt32(ConfigurationManager.AppSettings["ChangePasswordDays"].ToString()))
                        {
                            Session["MasterPage"] = "~/PGCOfficers/OfficerSite.Master";
                            Session["MainPage"] = "";
                            Response.Redirect("~/PGCStateAdm/Password_Change.aspx", false);
                            Context.ApplicationInstance.CompleteRequest();
                        }
                        else
                        {
                            Session["MasterPage"] = "~/PGCOfficers/OfficerSite.Master";
                            Session["MainPage"] = "~/PGCTP/TPMainPage.aspx";
                            Response.Redirect("~/PGCTP/TPMainPage.aspx", false);
                            Context.ApplicationInstance.CompleteRequest();
                        }
                    }
                    else if (Session["Utype"].ToString() == "8")  // ZP Monitoring Officer
                    {
                        if (IsPasswordReset == "Y" ||
                            nDays >= Convert.ToInt32(ConfigurationManager.AppSettings["ChangePasswordDays"].ToString()))
                        {
                            Session["MasterPage"] = "~/PGCOfficers/OfficerSite.Master";
                            Session["MainPage"] = "";
                            Response.Redirect("~/PGCStateAdm/Password_Change.aspx", false);
                            Context.ApplicationInstance.CompleteRequest();
                        }
                        else
                        {
                            Session["MasterPage"] = "~/PGCOfficers/OfficerSite.Master";
                            Session["MainPage"] = "~/PGCZP/ZPMainPage.aspx";
                            Response.Redirect("~/PGCZP/ZPMainPage.aspx", false);
                            Context.ApplicationInstance.CompleteRequest();
                        }
                    }
                    else  // No User Matched
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('No User Matched ..')", true);
                    }
                    return;
                }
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
        }

        protected void cmd_cancel_Click(object sender, EventArgs e)
        {
            //System.Threading.Thread.Sleep(3000);
            //ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Process Completed..')", true);
            Response.Redirect("SessionExpires.aspx");
        }
    }


}