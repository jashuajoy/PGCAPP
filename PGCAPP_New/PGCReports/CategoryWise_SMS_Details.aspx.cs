using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGCReports
{
    public partial class CategoryWise_SMS_Details : System.Web.UI.Page
    {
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
            //if (Session["Utype"].ToString() == "3" || Session["Utype"].ToString() == "4" || Session["Utype"].ToString() == "5" || Session["Utype"].ToString() == "6")
            //{
            //    Session.Clear();
            //    Response.Redirect("~/sessionexpires.aspx");
            //}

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

        protected void DDL_Year_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (DDL_Year.SelectedValue == "0")
                Hyear.Value = "0";
            else
                Hyear.Value = DDL_Year.SelectedItem.Text;
        }

        protected void Cmd_Show_Click(object sender, EventArgs e)
        {

            if (DDL_District.SelectedValue == "0" || DDL_State.SelectedValue == "0")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select State/District ....')", true);
                return;
            }
            try
            {
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("CategoryWise_SMSPendency_Qry", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2).Value = DDL_State.SelectedValue;
                    cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4).Value = DDL_District.SelectedValue;
                    cmd.Parameters.Add("@yr", SqlDbType.VarChar, 4).Value = Hyear.Value;
                    con.Open();
                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataSet dt = new DataSet();
                    dt.Clear();
                    sda.Fill(dt);
                    GridView1.DataSource = dt.Tables[0];
                    GridView1.DataBind();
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

        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.Header)
            {
                e.Row.Cells[0].Text = "Category";
                e.Row.Cells[0].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[1].Text = "Total Pendency";
                e.Row.Cells[1].HorizontalAlign = HorizontalAlign.Center;
            }
            else if (e.Row.RowType == DataControlRowType.DataRow)
            {
                e.Row.Cells[0].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[1].HorizontalAlign = HorizontalAlign.Center;
                //SMSMsg = SMSMsg + e.Row.Cells(0).Text + " : " + e.Row.Cells(1).Text.ToString()
            }
        }

        protected void Cmd_SendSMS_Click(object sender, EventArgs e)
        {
            
            string  SMSMsg = "";
            SMSMsg = "Total Pendency Details are : " + System.Environment.NewLine;
            for (int i = 0; i < GridView1.Rows.Count - 1; i++)
            {
                if (GridView1.Rows[i].Cells[1].Text != "0")
                {
                    SMSMsg = SMSMsg + GridView1.Rows[i].Cells[0].Text + " : " + GridView1.Rows[i].Cells[1].Text + "  " + System.Environment.NewLine;
                }
            }
            if (txt_MobileNo.Text.Length == 0 || SMSMsg.Length==0)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Mobile No./Msg ....')", true);
                return;
            }
            else
            {
                //Dim m() As String = txt_MobileNo.Text.Split(",")
                //Dim c As Integer = 0
                //Dim mno As String
                //For Each mno In m
                //    If(mno.Trim.Length = 10) Then
                //       status = sms1.SendSMS("app55", "RpA#B$01d", mno.Trim, SMSMsg, 0)
                //        c = c + 1
                //    End If
                //Next
                //Page.ClientScript.RegisterStartupScript(Me.GetType, "PGC Application", "<script> alert('" + c.ToString() + " SMS(s) Sent Successfully')</script>")
                char[] splitchar = { ',' };
                string[] m = txt_MobileNo.Text.Split(splitchar);
                int c = 0;
                //Response.Write("SMS Message =" + SMSMsg+"<br>");
                foreach (string mno in m)
                {
                    if (mno.Length == 10)
                    {
                        //Response.Write("Mobile No. =" + mno + "<br>");
                        // write code sending SMS
                        c++;
                    }
                }
                string totsms = c.ToString() + " SMS Sent ..";
                //ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('"+totsms+"')", true);
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('SMS not sent/working ....')", true);
            }

        }
    }
}