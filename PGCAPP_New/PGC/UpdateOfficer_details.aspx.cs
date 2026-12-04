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

namespace PGCAPP_New.PGC
{
    public partial class UpdateOfficer_details : System.Web.UI.Page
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
            if (Session["Utype"].ToString() == "2" || Session["Utype"].ToString() == "4" || Session["Utype"].ToString() == "5" || Session["Utype"].ToString() == "6")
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
                DDL_State.Enabled = false;
                DDL_District.DataSourceID = "SqlDataSource2";
                DDL_District.DataBind();
                DDL_District.SelectedValue = Server.HtmlEncode(Session["Distcode"].ToString());
                DDL_District.Enabled = false;
                
                Session.LCID = 2057;
                Hyear.Value = "0";
                Cmd_Update.Enabled = false;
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

        protected void Cmd_Update_Click(object sender, EventArgs e)
        {
            if (DDL_District.SelectedValue == "0" || DDL_State.SelectedValue == "0" || DDL_Department.SelectedValue=="0" || DDL_Office.SelectedValue=="0")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select State/District/Department/Office ....')", true);
                return;
            }
            else if (txtOfficerPhone.Text.Length != 10)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Mobile No ....')", true);
                return;
            }
            else if (!CheckSpecialChars.checkMobile(txtOfficerPhone.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Mobile No with 10-Digits ....')", true);
                return;
            }
            else if (txtEmailID.Text.Length == 0)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Email Id ....')", true);
                return;
            }
            else if (!CheckSpecialChars.checkEmail(txtEmailID.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Mobile No with 10-Digits ....')", true);
                return;
            }
            else
            {
                try
                {
                    using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                    {
                        SqlCommand cmd = new SqlCommand("UpdateOfficer_Mobile", con);
                        cmd.CommandType = CommandType.StoredProcedure;
               
                        cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2).Value = DDL_State.SelectedValue;
                        cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4).Value = DDL_District.SelectedValue;
                        cmd.Parameters.Add("@Dept_Code", SqlDbType.SmallInt).Value = DDL_Department.SelectedValue;
                        cmd.Parameters.Add("@Office_Code", SqlDbType.SmallInt).Value = DDL_Office.SelectedValue;
                        cmd.Parameters.Add("@Login_ID", SqlDbType.VarChar, 50).Value = txtLoginID.Text;
                        cmd.Parameters.Add("@Officer_Name", SqlDbType.VarChar, 50).Value = txtOfficer_Name.Text;
                        cmd.Parameters.Add("@Officer_Mobile", SqlDbType.VarChar, 15).Value = txtOfficerPhone.Text;
                        cmd.Parameters.Add("@Email", SqlDbType.VarChar, 50).Value = txtEmailID.Text;
                        cmd.Parameters.Add("@created_by", SqlDbType.VarChar, 50).Value = Session["loginid"].ToString();
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }

                    // Inserts Success attempts into Login_Activity_Details
                    //using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                    //{
                    //    SqlCommand cmd = new SqlCommand("Login_Activity_Details_Insert", con); 
                    //    cmd.CommandType = CommandType.StoredProcedure;
                    //    cmd.Parameters.Add("@Lid", SqlDbType.VarChar, 50).Value = Session["loginid"].ToString();
                    //    cmd.Parameters.Add("@activity_date", SqlDbType.DateTime).Value = DateTime.Now;
                    //    cmd.Parameters.Add("@activity_code", SqlDbType.SmallInt).Value = 5;
                    //    cmd.Parameters.Add("@Client_IP", SqlDbType.VarChar, 50).Value = gen.getIP();
                    //    cmd.Parameters.Add("@Client_MAC", SqlDbType.VarChar, 50).Value = gen.getMac();
                    //    cmd.Parameters.Add("@Action_On", SqlDbType.VarChar, 200).Value = "Login Modified  " + txtLoginID.Text;
                    //    con.Open();
                    //    cmd.ExecuteNonQuery();
                    //}


                    //Login Activity Details History record                
                    string strActionOn = "Login Modified- Login ID: " + txtLoginID.Text+" Dept: "+ DDL_Department.SelectedValue+"/"+ DDL_Department.SelectedItem+" Office: "+ DDL_Office.SelectedValue+"/"+ DDL_Office.SelectedItem+" OfficerName: "+ txtOfficer_Name.Text+" PhoneNo: "+ txtOfficerPhone.Text+" Email: "+ txtEmailID.Text; 
                    gen.LoginActivityInsert(Session["loginid"].ToString(), 5, strActionOn);


                    GridView1.DataSourceID = "SqlDataSource6";
                    GridView1.DataBind();
                    Cmd_Update.Enabled = false;
                    DDL_Department.Enabled = true;
                    DDL_Office.Enabled = true;
                    DDL_Department.SelectedValue = "0";
                    DDL_Office.SelectedValue = "0";
                    txtLoginID.Text = "";
                    txtOfficer_Name.Text = "";
                    txtOfficerPhone.Text = "";
                    txtEmailID.Text = "";
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Officer Details Updated Successfully... ....')", true);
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

        protected void Cmd_Clear_Click(object sender, EventArgs e)
        {
            Cmd_Update.Enabled = false;
            DDL_Department.Enabled = true;
            DDL_Office.Enabled = true;
            DDL_Department.SelectedValue = "0";
            DDL_Office.SelectedValue = "0";
            txtLoginID.Text = "";
            txtOfficer_Name.Text = "";
            txtOfficerPhone.Text = "";
            txtEmailID.Text = "";
        }

        protected void Cmd_Back_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/PGC/PGCMainpage.aspx");
        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                Cmd_Update.Enabled = true;
                DDL_Department.Enabled = false;
                DDL_Office.Enabled = false;
                //DDL_State.SelectedValue = Server.HtmlEncode(GridView1.SelectedRow.Cells[1].Text);
                //DDL_District.SelectedValue = Server.HtmlEncode(GridView1.SelectedRow.Cells[2].Text);
                DDL_Department.SelectedValue = Server.HtmlEncode(GridView1.SelectedRow.Cells[4].Text);
                DDL_Office.SelectedValue = Server.HtmlEncode(GridView1.SelectedRow.Cells[5].Text);
                txtLoginID.Text = Server.HtmlEncode(GridView1.SelectedRow.Cells[6].Text);
                txtOfficer_Name.Text = GridView1.SelectedRow.Cells[7].Text;
                txtOfficerPhone.Text = GridView1.SelectedRow.Cells[8].Text;
                txtEmailID.Text = (GridView1.SelectedRow.Cells[9].Text == "&nbsp;")? "": GridView1.SelectedRow.Cells[9].Text;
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