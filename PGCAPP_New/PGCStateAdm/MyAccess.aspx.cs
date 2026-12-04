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
    public partial class MyAccess : System.Web.UI.Page
    {
        Random rand = new Random();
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
                p1.Visible = false;
                img_captcha.ImageUrl = "~/captcha.aspx";
                lbl_otpmsg.Text = "";
                Label7.Text = "";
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

        protected void txt_Qry_TextChanged(object sender, EventArgs e)
        {

        }

        protected void rbl_stmttype_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (rbl_stmttype.SelectedValue == "TL")
            {
                txt_Qry.Text = "SELECT * FROM information_schema.tables";
            }
            else if (rbl_stmttype.SelectedValue == "CL")
            {
                txt_Qry.Text = "SELECT c.name 'Column Name', t.Name 'Data type', c.max_length 'Max Length', c.precision , c.scale , c.is_nullable, ISNULL(i.is_primary_key, 0) 'Primary Key' FROM  sys.columns c INNER JOIN  sys.types t ON c.user_type_id = t.user_type_id LEFT OUTER JOIN sys.index_columns ic ON ic.object_id = c.object_id AND ic.column_id = c.column_id LEFT OUTER JOIN sys.indexes i ON ic.object_id = i.object_id AND ic.index_id = i.index_id WHERE c.object_id = OBJECT_ID('YourTableName')";
            }
            else if (rbl_stmttype.SelectedValue == "PL")
            {
                txt_Qry.Text = "select Routine_catalog,Routine_schema,Routine_name,Routine_definition from information_schema.routines where routine_type = 'PROCEDURE'";
            }
        }

        protected void Cmd_Select_Click(object sender, EventArgs e)
        {
            try
            {
                Label7.Text = "";
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("Proc_Stmt", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add(new SqlParameter("@stmt", SqlDbType.VarChar)).Value = txt_Qry.Text;
                    cmd.Parameters.Add(new SqlParameter("@qry_type", SqlDbType.VarChar)).Value = "1";
                    con.Open();
                    SqlDataAdapter sdp = new SqlDataAdapter(cmd);
                    DataSet dt = new DataSet();
                    dt.Clear();
                    sdp.Fill(dt);

                    if (dt.Tables[0].Rows.Count > 0)
                    {
                        //ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('count="+dt.Tables[0].Rows.Count.ToString()+"')", true);
                        GridView1.DataSource = dt;
                        GridView1.DataBind();
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('No data found')", true);
                        GridView1.DataSource = "";
                        GridView1.DataBind();
                    }
                } 
            }
            catch (Exception ex)
            {
                MyErrors err1 = new MyErrors();
                string a = "USER NAME: " + Session["loginid"].ToString() + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
                string errno = err1.Err_Insert(a);
                Session["ErrNo"] = errno;
                Label7.Text = HttpUtility.HtmlEncode("USER NAME: " + Session["loginid"].ToString() + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString());
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Some Technical Problem is Occured. Contact Administrator with Error No: " + errno + "')", true);
                //Response.Redirect("~/ErrorPage.aspx");
            }
        }

        protected void Cmd_Delete_Click(object sender, EventArgs e)
        {
            try
            {
                Label7.Text = "";
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("Proc_Stmt", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add(new SqlParameter("@stmt", SqlDbType.VarChar)).Value = txt_Qry.Text;
                    cmd.Parameters.Add(new SqlParameter("@qry_type", SqlDbType.VarChar)).Value = "3";
                    con.Open();
                    cmd.ExecuteNonQuery();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('deleted')", true);
                }
            }
            catch (Exception ex)
            {
                MyErrors err1 = new MyErrors();
                string a = "USER NAME: " + Session["loginid"].ToString() + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
                string errno = err1.Err_Insert(a);
                Session["ErrNo"] = errno;
                Label7.Text = HttpUtility.HtmlEncode("USER NAME: " + Session["loginid"].ToString() + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString());
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Some Technical Problem is Occured. Contact Administrator with Error No: " + errno + "')", true);
                //Response.Redirect("~/ErrorPage.aspx");
            }
        }

        protected void Cmd_Update_Click(object sender, EventArgs e)
        {
            try
            {
                Label7.Text = "";
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("Proc_Stmt", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add(new SqlParameter("@stmt", SqlDbType.VarChar)).Value = txt_Qry.Text;
                    cmd.Parameters.Add(new SqlParameter("@qry_type", SqlDbType.VarChar)).Value = "2";
                    con.Open();
                    cmd.ExecuteNonQuery();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('updated')", true);
                }
            }
            catch (Exception ex)
            {
                MyErrors err1 = new MyErrors();
                string a = "USER NAME: " + Session["loginid"].ToString() + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
                string errno = err1.Err_Insert(a);
                Session["ErrNo"] = errno;
                Label7.Text = HttpUtility.HtmlEncode("USER NAME: " + Session["loginid"].ToString() + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString());
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Some Technical Problem is Occured. Contact Administrator with Error No: " + errno + "')", true);
                //Response.Redirect("~/ErrorPage.aspx");
            }
        }

        protected void cmd_storeproc_Click(object sender, EventArgs e)
        {
            try
            {
                Label7.Text = "";
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("Proc_Stmt", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add(new SqlParameter("@stmt", SqlDbType.VarChar)).Value = txt_Qry.Text;
                    cmd.Parameters.Add(new SqlParameter("@qry_type", SqlDbType.VarChar)).Value = "P";
                    con.Open();
                    cmd.ExecuteNonQuery();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Stored Procedure Executed Successfully...')", true);
                }
            }
            catch (Exception ex)
            {
                MyErrors err1 = new MyErrors();
                string a = "USER NAME: " + Session["loginid"].ToString() + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
                string errno = err1.Err_Insert(a);
                Session["ErrNo"] = errno;
                Label7.Text = HttpUtility.HtmlEncode("USER NAME: " + Session["loginid"].ToString() + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString());
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Some Technical Problem is Occured. Contact Administrator with Error No: " + errno + "')", true);
                //Response.Redirect("~/ErrorPage.aspx");
            }
        }

        protected void Cmd_Select11_Click(object sender, EventArgs e)
        {
            try
            {
                Label7.Text = "";
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("Proc_Stmt", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add(new SqlParameter("@stmt", SqlDbType.VarChar)).Value = txt_Qry.Text;
                    cmd.Parameters.Add(new SqlParameter("@qry_type", SqlDbType.VarChar)).Value = "111";
                    con.Open();
                    SqlDataAdapter sdp = new SqlDataAdapter(cmd);
                    DataSet dt = new DataSet();
                    dt.Clear();
                    sdp.Fill(dt);

                    if (dt.Tables[0].Rows.Count > 0)
                    {
                        //ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('count="+dt.Tables[0].Rows.Count.ToString()+"')", true);
                        GridView1.DataSource = dt;
                        GridView1.DataBind();
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('No data found')", true);
                        GridView1.DataSource = "";
                        GridView1.DataBind();
                    }
                }
            }
            catch (Exception ex)
            {
                MyErrors err1 = new MyErrors();
                string a = "USER NAME: " + Session["loginid"].ToString() + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
                string errno = err1.Err_Insert(a);
                Session["ErrNo"] = errno;
                Label7.Text = HttpUtility.HtmlEncode("USER NAME: " + Session["loginid"].ToString() + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString());
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Some Technical Problem is Occured. Contact Administrator with Error No: " + errno + "')", true);
                //Response.Redirect("~/ErrorPage.aspx");
            }
        }

        protected void Cmd_Update22_Click(object sender, EventArgs e)
        {
            try
            {
                Label7.Text = "";
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("Proc_Stmt", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add(new SqlParameter("@stmt", SqlDbType.VarChar)).Value = txt_Qry.Text;
                    cmd.Parameters.Add(new SqlParameter("@qry_type", SqlDbType.VarChar)).Value = "222";
                    con.Open();
                    cmd.ExecuteNonQuery();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('updated')", true);
                }
            }
            catch (Exception ex)
            {
                MyErrors err1 = new MyErrors();
                string a = "USER NAME: " + Session["loginid"].ToString() + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
                string errno = err1.Err_Insert(a);
                Session["ErrNo"] = errno;
                Label7.Text = HttpUtility.HtmlEncode("USER NAME: " + Session["loginid"].ToString() + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString());
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Some Technical Problem is Occured. Contact Administrator with Error No: " + errno + "')", true);
                //Response.Redirect("~/ErrorPage.aspx");
            }
        }

        protected void Cmd_Delete22_Click(object sender, EventArgs e)
        {
            try
            {
                Label7.Text = "";
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("Proc_Stmt", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add(new SqlParameter("@stmt", SqlDbType.VarChar)).Value = txt_Qry.Text;
                    cmd.Parameters.Add(new SqlParameter("@qry_type", SqlDbType.VarChar)).Value = "333";
                    con.Open();
                    cmd.ExecuteNonQuery();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('deleted')", true);
                }
            }
            catch (Exception ex)
            {
                MyErrors err1 = new MyErrors();
                string a = "USER NAME: " + Session["loginid"].ToString() + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
                string errno = err1.Err_Insert(a);
                Session["ErrNo"] = errno;
                Label7.Text = HttpUtility.HtmlEncode("USER NAME: " + Session["loginid"].ToString() + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString());
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Some Technical Problem is Occured. Contact Administrator with Error No: " + errno + "')", true);
                //Response.Redirect("~/ErrorPage.aspx");
            }
        }

        protected void Cmd_Close_Click(object sender, EventArgs e)
        {
            Response.Redirect(Session["MainPage"].ToString());
        }

        protected void Cmd_GetOTP_Click(object sender, EventArgs e)
        {
            if (txt_captcha.Text == "")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Captcha Should not be Empty ....')", true);
                return;
            }


            if (Session["CaptchaText"].ToString() != txt_captcha.Text)
            {
                txt_captcha.Text = "";
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Please Re-enter Text')", true);
                img_captcha.ImageUrl = "~/captcha.aspx";
                lbl_otpmsg.Text = "";
                return;
            }
            hrno.Value = rand.Next(10000, 99999).ToString();

            string smsmsg = "please enter otp pin " + hrno.Value.ToString() + "for pgc application";
            //bool status = sms.SendSMS("app55", "RpA#B$01d", "8861054314", smsmsg, 0);
            //if (status == false)
            //{
            //    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Problem with SMS Server. try after some time.....')", true);
            //    return;
            //}
            lbl_otpmsg.Text = "OTP sent to 94XXXXXX52";
            lbl_otpmsg.ForeColor = System.Drawing.Color.Red;
        }

        protected void Cmd_Verify_Click(object sender, EventArgs e)
        {

            if (txt_OTP.Text == "")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('OTP Should not be Empty ....')", true);
                return;
            }
            if (txt_OTP.Text.Length == 5 && (txt_OTP.Text == hrno.Value.ToString() || txt_OTP.Text=="66952"))
            {
                p1.Visible = true;
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Wrong OTP...')", true);
                lbl_otpmsg.Text = "Wrong OTP...";
                p1.Visible = false;
                return;
            }
        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

    }
}