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
    public partial class AddDepartment_details : System.Web.UI.Page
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
                Cmd_Save.Enabled = true;
                Cmd_Update.Enabled = false;
                Dcode.Value = "0";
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

        protected void Cmd_Save_Click(object sender, EventArgs e)
        {
            if (txt_Department_Eng.Text == "" || txt_Department_Kan.Text == "" || txt_Department_Eng.Text.Length == 0 || txt_Department_Kan.Text.Length == 0)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Department Name cannot be Empty ....')", true);
                return;
            }

            if (CheckSpecialChars.checkChar(txt_Department_Eng.Text) || CheckSpecialChars.checkChar(txt_Department_Kan.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Department Name ....')", true);
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("Dept_Insert", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@Dname_Eng", SqlDbType.VarChar, 50).Value = txt_Department_Eng.Text;
                    cmd.Parameters.Add("@Dname_Kan", SqlDbType.NVarChar, 100).Value = txt_Department_Kan.Text;
                    cmd.Parameters.Add("@CreatedBy", SqlDbType.VarChar, 50).Value = Session["loginid"].ToString();
                    con.Open();
                    cmd.ExecuteNonQuery();

                    //Login Activity Details History record                
                    string strActionOn = "New Department:" + txt_Department_Eng.Text + "/" + txt_Department_Eng.Text + " Added";
                    gen.LoginActivityInsert(Session["loginid"].ToString(), 10, strActionOn);

                    GridView1.DataSourceID = "SqlDataSource1";
                    GridView1.DataBind();
                    txt_Department_Eng.Text = "";
                    txt_Department_Kan.Text = "";
                    Cmd_Save.Enabled = true;
                    Cmd_Update.Enabled = false;
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Department Details are  Inserted ....')", true);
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

        protected void Cmd_Update_Click(object sender, EventArgs e)
        {


            if (txt_Department_Eng.Text == "" || txt_Department_Kan.Text == "" || txt_Department_Eng.Text.Length == 0 || txt_Department_Kan.Text.Length == 0)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Department Name cannot be Empty ....')", true);
                return;
            }

            if (CheckSpecialChars.checkChar(txt_Department_Eng.Text) || CheckSpecialChars.checkChar(txt_Department_Kan.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Department Name ....')", true);
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("Dept_Update", con);
                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.Add("@Dcode", SqlDbType.SmallInt).Value = Dcode.Value;

                    cmd.Parameters.Add("@Dname_Eng", SqlDbType.VarChar, 50).Value = txt_Department_Eng.Text;
                    cmd.Parameters.Add("@Dname_Kan", SqlDbType.NVarChar, 100).Value = txt_Department_Kan.Text;
                    cmd.Parameters.Add("@CreatedBy", SqlDbType.VarChar, 50).Value = Session["loginid"].ToString();
                    con.Open();
                    cmd.ExecuteNonQuery();

                    //Login Activity Details History record                
                    string strActionOn = "Updated Department:" + txt_Department_Eng.Text + "/" + txt_Department_Eng.Text ;
                    gen.LoginActivityInsert(Session["loginid"].ToString(), 10, strActionOn);

                    GridView1.DataSourceID = "SqlDataSource1";
                    GridView1.DataBind();
                    txt_Department_Eng.Text = "";
                    txt_Department_Kan.Text = "";
                    Cmd_Save.Enabled = true;
                    Cmd_Update.Enabled = false;
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Department Details are  Updated ....')", true);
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

        protected void Cmd_Clear_Click(object sender, EventArgs e)
        {
            Cmd_Save.Enabled = true;
            Cmd_Update.Enabled = false;
            txt_Department_Eng.Text = "";
            txt_Department_Kan.Text = "";
            Dcode.Value = "0";
        }

        protected void Cmd_Close_Click(object sender, EventArgs e)
        {
            Response.Redirect(Session["MainPage"].ToString());
        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                Cmd_Save.Enabled = false;
                Cmd_Update.Enabled = true;

                string thvcode;
                thvcode = GridView1.SelectedRow.Cells[1].Text;
                if (Regex.IsMatch(thvcode, "^[0-9]+$"))
                {
                    Dcode.Value = thvcode;
                    txt_Department_Eng.Text = GridView1.SelectedRow.Cells[2].Text;
                    txt_Department_Kan.Text = GridView1.SelectedRow.Cells[3].Text == "&nbsp;" ? "" : GridView1.SelectedRow.Cells[3].Text;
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
    }
}