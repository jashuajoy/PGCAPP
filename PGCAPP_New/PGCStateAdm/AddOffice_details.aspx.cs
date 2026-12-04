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
    public partial class AddOffice_details : System.Web.UI.Page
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


                Cmd_Save.Enabled = true;
                Cmd_Update.Enabled = false;
                Ocode.Value = "0";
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
        protected void Cmd_Clear_Click(object sender, EventArgs e)
        {
            Cmd_Save.Enabled = true;
            Cmd_Update.Enabled = false;
            txt_Oname_Eng.Text = "";
            txt_Oname_Kan.Text = "";
            Ocode.Value = "0";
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
                string thocode;
                thocode = GridView1.SelectedRow.Cells[5].Text;
                if (Regex.IsMatch(thocode, "^[0-9]+$"))
                {
                    Ocode.Value = thocode;
                    DDL_State.SelectedValue = Server.HtmlEncode(GridView1.SelectedRow.Cells[1].Text);
                    DDL_District.SelectedValue = Server.HtmlEncode(GridView1.SelectedRow.Cells[2].Text);
                    DDL_Taluk.SelectedValue = Server.HtmlEncode(GridView1.SelectedRow.Cells[3].Text);
                    DDL_Department.SelectedValue = Server.HtmlEncode(GridView1.SelectedRow.Cells[4].Text);
                    txt_Oname_Eng.Text = GridView1.SelectedRow.Cells[6].Text;
                    txt_Oname_Kan.Text = GridView1.SelectedRow.Cells[7].Text == "&nbsp;"? "": GridView1.SelectedRow.Cells[6].Text;
                    txt_Address.Text = GridView1.SelectedRow.Cells[8].Text;
                    txt_Mobileno.Text = GridView1.SelectedRow.Cells[9].Text == "&nbsp;"? "": GridView1.SelectedRow.Cells[9].Text;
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
            if (DDL_District.SelectedValue == "0" || DDL_State.SelectedValue == "0" || DDL_Taluk.SelectedValue == "0" || DDL_Department.SelectedValue=="0")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select State/District/Taluk/Department ....')", true);
                return;
            }
            if (txt_Oname_Eng.Text == "" || txt_Oname_Kan.Text == "" || txt_Oname_Eng.Text.Length == 0 || txt_Oname_Kan.Text.Length == 0)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Office Name cannot be Empty ....')", true);
                return;
            }

            if (CheckSpecialChars.checkChar(txt_Oname_Eng.Text) || CheckSpecialChars.checkChar(txt_Oname_Kan.Text) || CheckSpecialChars.checkChar(txt_Address.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Office Name/Address ....')", true);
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
            try
            {
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("Office_Insert", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2).Value = DDL_State.SelectedValue;
                    cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4).Value = DDL_District.SelectedValue;
                    cmd.Parameters.Add("@Tcode", SqlDbType.VarChar, 7).Value = DDL_Taluk.SelectedValue;
                    cmd.Parameters.Add("@Dept_Code", SqlDbType.SmallInt).Value = DDL_Department.SelectedValue;
                    cmd.Parameters.Add("@OName_Eng", SqlDbType.VarChar, 100).Value = txt_Oname_Eng.Text;
                    cmd.Parameters.Add("@OName_Kan", SqlDbType.NVarChar, 200).Value = txt_Oname_Kan.Text;
                    cmd.Parameters.Add("@OAddr", SqlDbType.VarChar, 250).Value = txt_Address.Text;
                    cmd.Parameters.Add("@OPhone", SqlDbType.VarChar, 15).Value = txt_Mobileno.Text;
                    cmd.Parameters.Add("@CreatedBy", SqlDbType.VarChar, 50).Value = Session["loginid"].ToString();
                    con.Open();
                    cmd.ExecuteNonQuery();

                    //Login Activity Details History record                
                    string strActionOn = "New Office:" + txt_Oname_Eng.Text + "/" + txt_Oname_Kan.Text + " is Added in District: " + DDL_District.SelectedValue + "/" + DDL_District.SelectedItem + " Taluk: " + DDL_Taluk.SelectedValue + "/" + DDL_Taluk.SelectedItem + " Department: " + DDL_Department.SelectedValue + "/" + DDL_Department.SelectedItem;
                    gen.LoginActivityInsert(Session["loginid"].ToString(), 15, strActionOn);

                    GridView1.DataSourceID = "SqlDataSource5";
                    GridView1.DataBind();
                    txt_Oname_Eng.Text = "";
                    txt_Oname_Kan.Text = "";
                    txt_Address.Text = "";
                    txt_Mobileno.Text = "";
                    Cmd_Save.Enabled = true;
                    Cmd_Update.Enabled = false;
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Office Details are  Inserted ....')", true);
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
            if (DDL_District.SelectedValue == "0" || DDL_State.SelectedValue == "0" || DDL_Taluk.SelectedValue == "0" || DDL_Department.SelectedValue == "0")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select State/District/Taluk/Department ....')", true);
                return;
            }
            if (txt_Oname_Eng.Text == "" || txt_Oname_Kan.Text == "" || txt_Oname_Eng.Text.Length == 0 || txt_Oname_Kan.Text.Length == 0)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Office Name cannot be Empty ....')", true);
                return;
            }

            if (CheckSpecialChars.checkChar(txt_Oname_Eng.Text) || CheckSpecialChars.checkChar(txt_Oname_Kan.Text) || CheckSpecialChars.checkChar(txt_Address.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Office Name/Address ....')", true);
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

            try
            {
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                
                    SqlCommand cmd = new SqlCommand("Office_Update", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@OCode", SqlDbType.SmallInt).Value = Ocode.Value;
                    cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2).Value = DDL_State.SelectedValue;
                    cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4).Value = DDL_District.SelectedValue;
                    cmd.Parameters.Add("@Tcode", SqlDbType.VarChar, 7).Value = DDL_Taluk.SelectedValue;
                    cmd.Parameters.Add("@Dept_Code", SqlDbType.SmallInt).Value = DDL_Department.SelectedValue;
                    cmd.Parameters.Add("@office_name_eng", SqlDbType.VarChar, 100).Value = txt_Oname_Eng.Text;
                    cmd.Parameters.Add("@office_name_kan", SqlDbType.NVarChar, 200).Value = txt_Oname_Kan.Text;
                    cmd.Parameters.Add("@office_addr", SqlDbType.VarChar, 250).Value = txt_Address.Text;
                    cmd.Parameters.Add("@office_phone", SqlDbType.VarChar, 15).Value = txt_Mobileno.Text;
                    cmd.Parameters.Add("@created_by", SqlDbType.VarChar, 50).Value = Session["loginid"].ToString();

                    con.Open();
                    cmd.ExecuteNonQuery();

                    //Login Activity Details History record                
                    string strActionOn = "Updated Office:" + txt_Oname_Eng.Text + "/" + txt_Oname_Kan.Text + " in District: " + DDL_District.SelectedValue + "/" + DDL_District.SelectedItem + " Taluk: " + DDL_Taluk.SelectedValue + "/" + DDL_Taluk.SelectedItem + " Department: " + DDL_Department.SelectedValue + "/" + DDL_Department.SelectedItem;
                    gen.LoginActivityInsert(Session["loginid"].ToString(), 15, strActionOn);

                    GridView1.DataSourceID = "SqlDataSource5";
                    GridView1.DataBind();
                    txt_Oname_Eng.Text = "";
                    txt_Oname_Kan.Text = "";
                    txt_Address.Text = "";
                    txt_Mobileno.Text = "";
                    Cmd_Save.Enabled = true;
                    Cmd_Update.Enabled = false;
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Office Details are  Updated ....')", true);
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