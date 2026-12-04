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
    public partial class FreezeLogin : System.Web.UI.Page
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
            //Allowed for State Admin-1 and District Admin- 4
            if (Session["Utype"].ToString() == "2" || Session["Utype"].ToString() == "3" || Session["Utype"].ToString() == "5" || Session["Utype"].ToString() == "6")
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
                DDL_State.DataSourceID = "SqlDataSource1";
                DDL_State.DataBind();
                DDL_State.SelectedValue = Server.HtmlEncode(Session["Statecode"].ToString());

                DDL_District.DataSourceID = "SqlDataSource2";
                DDL_District.DataBind();
                DDL_District.SelectedValue = Server.HtmlEncode(Session["Distcode"].ToString());
                if (Session["Utype"].ToString() == "4")
                {
                    DDL_State.Enabled = false;
                    DDL_District.Enabled = false;
                }

                DDL_Department.Enabled = true;
                DDL_Office.Enabled = true;
                DDL_Taluk.Enabled = false;
                txt_LoginID.Enabled = false;
                txt_OfficerName.Enabled = false;
                txt_Mobileno.Enabled = false;
                txt_EmailID.Enabled = false;
                DDL_Role.Enabled = false;
                Cmd_Freeze.Enabled = false;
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

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("Login_Freeze_Check_Qry", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@LoginID", SqlDbType.VarChar, 50).Value = GridView1.SelectedRow.Cells[6].Text;
                    con.Open();
                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataSet dt = new DataSet();
                    dt.Clear();
                    sda.Fill(dt);
                    if(dt.Tables[0].Rows.Count>0)
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Login ID is Already Freezed. ....')", true);
                        return;
                    }
                }
                
                
                if (Session["Utype"].ToString() == "4")
                {
                    DDL_State.Enabled = false;
                    DDL_District.Enabled = false;
                }
                else
                {
                    DDL_State.Enabled = true;
                    DDL_District.Enabled = true;
                }

                DDL_Department.Enabled = true;
                DDL_Office.Enabled = true;
                DDL_Taluk.Enabled = false;
                txt_LoginID.Enabled = false;
                txt_OfficerName.Enabled = false;
                txt_Mobileno.Enabled = false;
                txt_EmailID.Enabled = false;
                DDL_Role.Enabled = false;
                Cmd_Freeze.Enabled = true;

                DDL_State.SelectedValue = Server.HtmlEncode(GridView1.SelectedRow.Cells[1].Text);
                DDL_District.SelectedValue = Server.HtmlEncode(GridView1.SelectedRow.Cells[2].Text);
                DDL_Taluk.SelectedValue = Server.HtmlEncode(GridView1.SelectedRow.Cells[3].Text);
                DDL_Department.SelectedValue = Server.HtmlEncode(GridView1.SelectedRow.Cells[4].Text);
                DDL_Office.SelectedValue = Server.HtmlEncode(GridView1.SelectedRow.Cells[5].Text);
                txt_LoginID.Text = Server.HtmlEncode(GridView1.SelectedRow.Cells[6].Text);
                txt_OfficerName.Text = GridView1.SelectedRow.Cells[7].Text;
                txt_Mobileno.Text = GridView1.SelectedRow.Cells[8].Text;
                txt_EmailID.Text = GridView1.SelectedRow.Cells[9].Text == "&nbsp;" ? "" : GridView1.SelectedRow.Cells[9].Text;
                DDL_Role.SelectedValue = Server.HtmlEncode(GridView1.SelectedRow.Cells[10].Text);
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

        protected void DDL_Office_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("Office_Taluk_Qry", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@SCode", SqlDbType.VarChar, 2).Value = DDL_State.SelectedValue;
                    cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4).Value = DDL_District.SelectedValue;
                    cmd.Parameters.Add("@Dept_Code", SqlDbType.SmallInt).Value = DDL_Department.SelectedValue;
                    cmd.Parameters.Add("@Office_Code", SqlDbType.SmallInt).Value = DDL_Office.SelectedValue;
                    con.Open();
                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataSet dt = new DataSet();
                    sda.Fill(dt);
                    DDL_Taluk.SelectedValue = Server.HtmlEncode(dt.Tables[0].Rows[0][0].ToString());
                    txt_LoginID.Focus();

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

             

        protected void Cmd_Freeze_Click(object sender, EventArgs e)
        {
            if (DDL_District.SelectedValue == "0" || DDL_State.SelectedValue == "0" || DDL_Office.SelectedValue == "0" || DDL_Department.SelectedValue == "0" || DDL_Role.SelectedValue == "0")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select State/District/Department/Office/Role ....')", true);
                return;
            }
            if (txt_LoginID.Text == "")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Login ID cannot be Empty ....')", true);
                return;
            }

            if (!CheckSpecialChars.checkAlphanumerics(txt_LoginID.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Login ID ....')", true);
                return;
            }
            
            if (txt_OfficerName.Text == "")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Officer Name cannot be Empty ....')", true);
                return;
            }

            if (!CheckSpecialChars.checkAlphanumerics(txt_OfficerName.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Officer Name ....')", true);
                return;
            }
            if (txt_Mobileno.Text.Length != 10)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Mobile No ....')", true);
                return;
            }
            if (!Regex.IsMatch(txt_Mobileno.Text, "^[0-9]+"))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Mobile No with 10-Digits ....')", true);
                return;
            }
            if (txt_EmailID.Text == "")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Email ID cannot be Empty ....')", true);
                return;
            }

            if (!CheckSpecialChars.checkEmail(txt_EmailID.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Email ID ....')", true);
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    
                    // Freezes LoginID
                    SqlCommand cmd1 = new SqlCommand("Login_Freeze", con);
                    cmd1.CommandType = CommandType.StoredProcedure;
                    cmd1.Parameters.Add("@Login_ID", SqlDbType.VarChar, 50).Value = txt_LoginID.Text;
                    cmd1.Parameters.Add("@created_by", SqlDbType.VarChar, 50).Value = Session["loginid"].ToString();
                    con.Open();
                    cmd1.ExecuteNonQuery();

                    GridView1.DataSourceID = "SqlDataSource7";
                    GridView1.DataBind();

                    DDL_Department.Enabled = true;
                    DDL_Office.Enabled = true;
                    txt_LoginID.Enabled = true;

                    DDL_Department.Enabled = true;
                    DDL_Department.SelectedValue = "0";
                    DDL_Office.Enabled = true;
                    DDL_Office.SelectedValue = "0";
                    DDL_Taluk.Enabled = false;
                    DDL_Taluk.SelectedValue = "0";
                    txt_LoginID.Enabled = false;
                    txt_LoginID.Text = "";
                    txt_OfficerName.Enabled = false;
                    txt_OfficerName.Text = "";
                    txt_Mobileno.Enabled = false;
                    txt_Mobileno.Text = "";
                    txt_EmailID.Enabled = false;
                    txt_EmailID.Text = "";
                    DDL_Role.Enabled = false;
                    DDL_Role.SelectedValue = "0";
                    Cmd_Freeze.Enabled = false;

                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Login Freezed Successfully ....')", true);

                    //SqlCommand cmd3 = new SqlCommand("Login_Activity_Details_Insert", con);
                    //cmd3.CommandType = CommandType.StoredProcedure;
                    //cmd3.Parameters.Add("@Lid", SqlDbType.VarChar, 50).Value = Session["loginid"].ToString();
                    //cmd3.Parameters.Add("@activity_date", SqlDbType.DateTime).Value = DateTime.Now;
                    //cmd3.Parameters.Add("@activity_code", SqlDbType.SmallInt).Value = 2;
                    //cmd3.Parameters.Add("@Client_IP", SqlDbType.VarChar, 50).Value = gen.getIP();
                    //cmd3.Parameters.Add("@Client_MAC", SqlDbType.VarChar, 50).Value = gen.getMac();
                    //cmd3.Parameters.Add("@Action_On", SqlDbType.VarChar, 200).Value = "Login Freezed of  " + txt_LoginID.Text;

                    ////con.Open();
                    //cmd3.ExecuteNonQuery();

                    //Login Activity Details History record                
                    string strActionOn = "Login ID Freezed of  " + txt_LoginID.Text;
                    gen.LoginActivityInsert(Session["loginid"].ToString(), 10, strActionOn);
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