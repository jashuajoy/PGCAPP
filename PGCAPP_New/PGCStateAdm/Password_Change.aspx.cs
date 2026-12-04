using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGCStateAdm
{
    public partial class Password_Change : System.Web.UI.Page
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

        protected void Page_PreInit(object sender, EventArgs e)
        {
            if (Session["MasterPage"] == null)
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
            }
            else
            {
                this.MasterPageFile = Session["MasterPage"].ToString();
            }
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["loginid"] == null || Session["AuthToken"] == null || Request.Cookies["AuthToken"] == null || !Session["AuthToken"].ToString().Equals(Request.Cookies["AuthToken"].Value))
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
            }
            if (Session["Statecode"] == null || Session["Distcode"] == null)
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
            }
            //Allowed for all users from 1 to 6
            if (!(Session["Utype"].ToString() == "1" || Session["Utype"].ToString() == "2" || Session["Utype"].ToString() == "3" || Session["Utype"].ToString() == "4" || Session["Utype"].ToString() == "5" || Session["Utype"].ToString() == "6"))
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
                Session.LCID = 2057;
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

        protected void Cmd_changePWD_Click(object sender, EventArgs e)
        {
            if (txt_currentPWD.Text=="" || txt_newPWD.Text == "" || txt_confirmPWD.Text == "")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Invalid Data Found ....');", true);
                return;
            }
            
            if (txt_currentPWD.Text == txt_newPWD.Text)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Current password and New Password Cannot be same ....');", true);
                return;
            }
            if (txt_currentPWD.Text == txt_confirmPWD.Text)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Current password and Confirm Password Cannot be same ....');", true);
                return;
            }
            if (txt_newPWD.Text != txt_confirmPWD.Text)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('New Password and Confirm Password Should be same ....');", true);
                return;
            }
            if (txt_currentPWD.Text.Length != 128 || txt_newPWD.Text.Length != 128 || txt_confirmPWD.Text.Length != 128)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Password ....');", true);
                return;
            }
            try
            {
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("Login_Exists_Qry", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@LoginID", SqlDbType.VarChar, 50).Value = Session["loginid"].ToString();
                    con.Open();
                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataSet dt1 = new DataSet();
                    sda.Fill(dt1);

                    if (dt1.Tables[0].Rows[0]["password"].ToString() != txt_currentPWD.Text)
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Please Check Current Password ..');", true);
                        return;
                    }
                    else
                    {
                        //updates new password
                        SqlCommand cmd1 = new SqlCommand("Password_Update", con);
                        cmd1.CommandType = CommandType.StoredProcedure;
                        cmd1.Parameters.Add("@LoginID", SqlDbType.VarChar, 50).Value = Session["loginid"].ToString();
                        cmd1.Parameters.Add("@pwd", SqlDbType.VarChar, 128).Value = txt_newPWD.Text;
                        cmd1.ExecuteNonQuery();

                        //ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Password Changed Successfully ....');", true);

                        //inserts details in activity table
                        //SqlCommand cmd3 = new SqlCommand("Login_Activity_Details_Insert", con);
                        //cmd3.CommandType = CommandType.StoredProcedure;
                        //cmd3.Parameters.Add("@Lid", SqlDbType.VarChar, 50).Value = Session["loginid"].ToString();
                        //cmd3.Parameters.Add("@activity_date", SqlDbType.DateTime).Value = DateTime.Now;
                        //cmd3.Parameters.Add("@activity_code", SqlDbType.SmallInt).Value = 4;
                        //cmd3.Parameters.Add("@Client_IP", SqlDbType.VarChar, 50).Value = gen.getIP();
                        //cmd3.Parameters.Add("@Client_MAC", SqlDbType.VarChar, 50).Value = gen.getMac();
                        //cmd3.Parameters.Add("@Action_On", SqlDbType.VarChar, 200).Value = "Password Changed of " + Session["loginid"].ToString();

                        //cmd3.ExecuteNonQuery();

                        //Login Activity Details History record                
                        string strActionOn = "Password Changed of " + Session["loginid"].ToString(); ;
                        gen.LoginActivityInsert(Session["loginid"].ToString(), 10, strActionOn);
                        Response.Redirect("~/Logout.aspx", false);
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
            Response.Redirect(Session["MainPage"].ToString());
        }

        
    }
}