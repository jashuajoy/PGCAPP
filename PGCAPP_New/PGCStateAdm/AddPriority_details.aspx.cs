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
    public partial class AddPriority_details : System.Web.UI.Page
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
                Pcode.Value = "0";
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
            if (txt_Priority_Eng.Text == "" || txt_Priority_Kan.Text == "" || txt_Priority_Eng.Text.Length == 0 || txt_Priority_Kan.Text.Length == 0)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Priority Name cannot be Empty ....')", true);
                return;
            }

            if (CheckSpecialChars.checkChar(txt_Priority_Eng.Text) || CheckSpecialChars.checkChar(txt_Priority_Kan.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Priority Name ....')", true);
                return;
            }
            if (txt_Days.Text.Length>2 || txt_Days.Text=="")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('No. of Days should be 1 or 2 digits ....')", true);
                return;
            }
            if (!Regex.IsMatch(txt_Days.Text, "^[0-9]+"))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Enter Time Bound Days ....')", true);
                return;
            }
            try
            {
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                
                    SqlCommand cmd = new SqlCommand("Priorty_Insert", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@Pname_Eng", SqlDbType.VarChar, 50).Value = txt_Priority_Eng.Text;
                    cmd.Parameters.Add("@Pname_Kan", SqlDbType.NVarChar, 100).Value = txt_Priority_Kan.Text;
                    cmd.Parameters.Add("@Days", SqlDbType.SmallInt).Value = txt_Days.Text;
                    cmd.Parameters.Add("@CreatedBy", SqlDbType.VarChar, 50).Value = Session["loginid"].ToString();
                    con.Open();
                    cmd.ExecuteNonQuery();

                    //Login Activity Details History record                
                    string strActionOn = "New Priority: " + txt_Priority_Eng.Text + "/" + txt_Priority_Kan.Text + " Added";
                    gen.LoginActivityInsert(Session["loginid"].ToString(), 10, strActionOn);

                    GridView1.DataSourceID = "SqlDataSource1";
                    GridView1.DataBind();
                    txt_Priority_Eng.Text = "";
                    txt_Priority_Kan.Text = "";
                    txt_Days.Text = "";
                    Cmd_Save.Enabled = true;
                    Cmd_Update.Enabled = false;
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Priority Details are  Inserted ....')", true);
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
            if (txt_Priority_Eng.Text == "" || txt_Priority_Kan.Text == "" || txt_Priority_Eng.Text.Length == 0 || txt_Priority_Kan.Text.Length == 0)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Priority Name cannot be Empty ....')", true);
                return;
            }

            if (CheckSpecialChars.checkChar(txt_Priority_Eng.Text) || CheckSpecialChars.checkChar(txt_Priority_Kan.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Priority Name ....')", true);
                return;
            }
            if (txt_Days.Text.Length > 2 || txt_Days.Text == "")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('No. of Days should be 1 or 2 digits ....')", true);
                return;
            }
            if (!Regex.IsMatch(txt_Days.Text, "^[0-9]+"))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Enter Time Bound Days ....')", true);
                return;
            }
            try
            {
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("Priorty_Update", con);
                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.Add("@Pcode", SqlDbType.SmallInt).Value = Pcode.Value;
                    cmd.Parameters.Add("@Pname_Eng", SqlDbType.VarChar, 50).Value = txt_Priority_Eng.Text;
                    cmd.Parameters.Add("@Pname_Kan", SqlDbType.NVarChar, 100).Value = txt_Priority_Kan.Text;
                    cmd.Parameters.Add("@Days", SqlDbType.SmallInt).Value = txt_Days.Text;
                    cmd.Parameters.Add("@CreatedBy", SqlDbType.VarChar, 50).Value = Session["loginid"].ToString();
                    con.Open();
                    cmd.ExecuteNonQuery();

                    //Login Activity Details History record                
                    string strActionOn = "Updated Priority: " + txt_Priority_Eng.Text + "/" + txt_Priority_Kan.Text ;
                    gen.LoginActivityInsert(Session["loginid"].ToString(), 10, strActionOn);

                    GridView1.DataSourceID = "SqlDataSource1";
                    GridView1.DataBind();
                    txt_Priority_Eng.Text = "";
                    txt_Priority_Kan.Text = "";
                    txt_Days.Text = "";
                    Cmd_Save.Enabled = true;
                    Cmd_Update.Enabled = false;
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Priority Details are  Updated ....')", true);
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
            txt_Priority_Eng.Text = "";
            txt_Priority_Kan.Text = "";
            txt_Days.Text = "";
            Pcode.Value = "0";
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
                    Pcode.Value = thvcode;
                    txt_Priority_Eng.Text = GridView1.SelectedRow.Cells[2].Text;
                    txt_Priority_Kan.Text = GridView1.SelectedRow.Cells[3].Text == "&nbsp;" ? "" : GridView1.SelectedRow.Cells[3].Text;
                    txt_Days.Text = GridView1.SelectedRow.Cells[4].Text;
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