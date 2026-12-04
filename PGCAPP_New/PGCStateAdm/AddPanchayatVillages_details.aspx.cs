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
    public partial class AddPanchayatVillages_details : System.Web.UI.Page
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
                PVcode.Value = "0";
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

            if (DDL_District.SelectedValue == "0" || DDL_State.SelectedValue == "0" || DDL_Taluk.SelectedValue == "0" || DDL_Panchayat.SelectedValue == "0")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select State/District/Taluk/Panchayat ....')", true);
                return;
            }
            if (txt_PVname_Eng.Text == "" || txt_PVname_Kan.Text == "" || txt_PVname_Eng.Text.Length == 0 || txt_PVname_Kan.Text.Length == 0)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Village Names cannot be Empty ....')", true);
                return;
            }

            if (CheckSpecialChars.checkChar(txt_PVname_Eng.Text) || CheckSpecialChars.checkChar(txt_PVname_Kan.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Village Names ....')", true);
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("PanchayatVillage_Insert", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2).Value = DDL_State.SelectedValue;
                    cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4).Value = DDL_District.SelectedValue;
                    cmd.Parameters.Add("@Tcode", SqlDbType.VarChar, 7).Value = DDL_Taluk.SelectedValue;
                    cmd.Parameters.Add("@Pcode", SqlDbType.VarChar, 10).Value = DDL_Panchayat.SelectedValue;
                    cmd.Parameters.Add("@PVname_Eng", SqlDbType.VarChar, 50).Value = txt_PVname_Eng.Text;
                    cmd.Parameters.Add("@PVname_Kan", SqlDbType.NVarChar, 100).Value = txt_PVname_Kan.Text;
                    cmd.Parameters.Add("@CreatedBy", SqlDbType.VarChar, 50).Value = Session["loginid"].ToString();
                    con.Open();
                    cmd.ExecuteNonQuery();

                    //Login Activity Details History record                
                    string strActionOn = "New Panchayath Village:" + txt_PVname_Eng.Text + "/" + txt_PVname_Kan.Text + " is Added in District: " + DDL_District.SelectedValue + "/" + DDL_District.SelectedItem + " Taluk: " + DDL_Taluk.SelectedValue + "/" + DDL_Taluk.SelectedItem + " Hobli: " + DDL_Panchayat.SelectedValue + "/" + DDL_Panchayat.SelectedItem;
                    gen.LoginActivityInsert(Session["loginid"].ToString(), 15, strActionOn);

                    GridView1.DataSourceID = "SqlDataSource5";
                    GridView1.DataBind();
                    txt_PVname_Eng.Text = "";
                    txt_PVname_Kan.Text = "";
                    Cmd_Save.Enabled = true;
                    Cmd_Update.Enabled = false;
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Village Details are  Inserted ....')", true);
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

            if (DDL_District.SelectedValue == "0" || DDL_State.SelectedValue == "0" || DDL_Taluk.SelectedValue == "0" || DDL_Panchayat.SelectedValue == "0")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select State/District/Taluk/Panchayat ....')", true);
                return;
            }
            if (txt_PVname_Eng.Text == "" || txt_PVname_Kan.Text == "" || txt_PVname_Eng.Text.Length == 0 || txt_PVname_Kan.Text.Length == 0)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Village Names cannot be Empty ....')", true);
                return;
            }

            if (CheckSpecialChars.checkChar(txt_PVname_Eng.Text) || CheckSpecialChars.checkChar(txt_PVname_Kan.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Village Names ....')", true);
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("PanchayatVillage_Update", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2).Value = DDL_State.SelectedValue;
                    cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4).Value = DDL_District.SelectedValue;
                    cmd.Parameters.Add("@Tcode", SqlDbType.VarChar, 7).Value = DDL_Taluk.SelectedValue;
                    cmd.Parameters.Add("@Pcode", SqlDbType.VarChar, 10).Value = DDL_Panchayat.SelectedValue;
                    cmd.Parameters.Add("@PVcode", SqlDbType.VarChar, 13).Value = PVcode.Value;

                    cmd.Parameters.Add("@PVname_Eng", SqlDbType.VarChar, 50).Value = txt_PVname_Eng.Text;
                    cmd.Parameters.Add("@PVname_Kan", SqlDbType.NVarChar, 100).Value = txt_PVname_Kan.Text;
                    cmd.Parameters.Add("@CreatedBy", SqlDbType.VarChar, 50).Value = Session["loginid"].ToString();
                    con.Open();
                    cmd.ExecuteNonQuery();

                    //Login Activity Details History record                
                    string strActionOn = "New Panchayath Village:" + txt_PVname_Eng.Text + "/" + txt_PVname_Kan.Text + " is Added in District: " + DDL_District.SelectedValue + "/" + DDL_District.SelectedItem + " Taluk: " + DDL_Taluk.SelectedValue + "/" + DDL_Taluk.SelectedItem + " Hobli: " + DDL_Panchayat.SelectedValue + "/" + DDL_Panchayat.SelectedItem;
                    gen.LoginActivityInsert(Session["loginid"].ToString(), 15, strActionOn);

                    GridView1.DataSourceID = "SqlDataSource5";
                    GridView1.DataBind();
                    txt_PVname_Eng.Text = "";
                    txt_PVname_Kan.Text = "";
                    Cmd_Save.Enabled = true;
                    Cmd_Update.Enabled = false;
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Village Details are  Updated ....')", true);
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
            txt_PVname_Eng.Text = "";
            txt_PVname_Kan.Text = "";
            PVcode.Value = "0";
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
                thvcode = GridView1.SelectedRow.Cells[5].Text;
                if (Regex.IsMatch(thvcode, "^[0-9]+$"))
                {
                    PVcode.Value = thvcode;
                    txt_PVname_Eng.Text = GridView1.SelectedRow.Cells[6].Text;
                    txt_PVname_Kan.Text = GridView1.SelectedRow.Cells[7].Text == "&nbsp;" ? "" : GridView1.SelectedRow.Cells[7].Text;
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