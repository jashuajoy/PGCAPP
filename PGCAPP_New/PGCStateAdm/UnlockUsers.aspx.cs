using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGCStateAdm
{
    public partial class UnlockUsers : System.Web.UI.Page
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
            //Allowed for State Admin-1 
            if (Session["Utype"].ToString() == "2" || Session["Utype"].ToString() == "3" || Session["Utype"].ToString() == "4" || Session["Utype"].ToString() == "5" || Session["Utype"].ToString() == "6")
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
                Cmd_Go.Enabled = true;
                Cmd_UnLock.Enabled = false;
                txt_Userid.Text = "";
                txt_Userid.Enabled = true;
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

        protected void Cmd_Close_Click(object sender, EventArgs e)
        {
            Response.Redirect(Session["MainPage"].ToString());
        }


        protected void Cmd_Go_Click(object sender, EventArgs e)
        {
            if (txt_Userid.Text == "")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('User ID cannot be Empty ....')", true);
                return;
            }

            if (!CheckSpecialChars.checkAlphanumerics(txt_Userid.Text) )
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check User ID ....')", true);
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("Login_Attempt_Grid", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@Lid", SqlDbType.VarChar, 50).Value = txt_Userid.Text;
                    con.Open();
                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataSet dt = new DataSet();
                    dt.Clear();
                    sda.Fill(dt);

                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                    if (dt.Tables[0].Rows.Count == 0)
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check User or Not Available for Unlock ....')", true);
                        return;
                    }
                    else
                    {
                        Cmd_UnLock.Enabled = true;
                        Cmd_Go.Enabled = false;
                        txt_Userid.Enabled = false;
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

        protected void Cmd_UnLock_Click(object sender, EventArgs e)
        {
            try
            {
                if (GridView1.Rows.Count==0)
                {
                    Cmd_Go.Enabled = true;
                    txt_Userid.Enabled = true;
                    txt_Userid.Text = "";
                    Cmd_UnLock.Enabled = false;
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('No user is found ....')", true);
                    return;
                }

                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("Login_Attempt_Delete", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@Lid", SqlDbType.VarChar, 50).Value = txt_Userid.Text;
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("Login_Attempt_Grid", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@Lid", SqlDbType.VarChar, 50).Value = txt_Userid.Text;
                    con.Open();
                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataSet dt = new DataSet();
                    dt.Clear();
                    sda.Fill(dt);

                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                }

                //Login Activity Details History record                
                string strActionOn = "Unlocked Login ID:" + txt_Userid.Text;
                gen.LoginActivityInsert(Session["loginid"].ToString(), 10, strActionOn);


                Cmd_Go.Enabled = true;
                txt_Userid.Text = "";
                txt_Userid.Enabled = true;
                Cmd_UnLock.Enabled = false;
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('User Unlock Done ....')", true);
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
}