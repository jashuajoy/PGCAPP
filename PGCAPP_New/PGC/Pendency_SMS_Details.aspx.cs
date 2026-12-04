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
    public partial class Pendency_SMS_Details : System.Web.UI.Page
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

        protected void Cmd_Show_Click(object sender, EventArgs e)
        {
            if (!Regex.IsMatch(txt_NDays.Text, "^[0-9]+"))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Enter Time Bound Days ....')", true);
                return;
            }
            try
            {
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("SMSPendency_Qry", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2).Value = DDL_State.SelectedValue;
                    cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4).Value = DDL_District.SelectedValue;
                    cmd.Parameters.Add("@ndays", SqlDbType.SmallInt).Value = txt_NDays.Text;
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

        protected void cmdSMS_Click(object sender, EventArgs e)
        {
            //try
            //{
            //    string MobNumber = "", Msg = "";
            //    GridViewRow hr = new GridViewRow(0, 0, DataControlRowType.Header, DataControlRowState.Normal);
               
            //    for (int i=0;i<= GridView1.Rows.Count - 1; i++)
            //    {
            //        Msg = "Your Pending Grievances are ";
            //        if (CheckSpecialChars.checkNumerics(GridView1.Rows[i].Cells[2].Text) && GridView1.Rows[i].Cells[2].Text.Length== 10) 
            //        {
            //            MobNumber = GridView1.Rows[i].Cells[2].Text;
            //            for(int j = 3; j<=GridView1.Rows[0].Cells.Count-1;j++)
            //            {
            //                if (GridView1.Rows[i].Cells[j].Text != "0")
            //                {
            //                    Msg = Msg + hr.Cells[j].Text + "=" + GridView1.Rows[i].Cells[j].Text + ";";
            //                }
            //            }
            //            Msg = Msg.Substring(1, Msg.Length - 1);
            //           //Send SMS Code
            //        }
            //    }
            //    //code in VB 
            //    // Dim MobNumber As String = "", Msg As String = ""
            //    //Dim hr As GridViewRow = GridView1.HeaderRow
            //    //For i As Integer = 0 To GridView1.Rows.Count - 1
            //    //    Msg = "Your Pending Grievances are "
            //    //    If IsNumeric(GridView1.Rows(i).Cells(2).Text) And Len(GridView1.Rows(i).Cells(2).Text) = 10 Then
            //    //        MobNumber = GridView1.Rows(i).Cells(2).Text
            //    //        For j As Integer = 3 To GridView1.Rows(0).Cells.Count - 1
            //    //            If GridView1.Rows(i).Cells(j).Text <> 0 Then
            //    //                Msg = Msg + hr.Cells(j).Text + "=" + GridView1.Rows(i).Cells(j).Text + ";"
            //    //            End If
            //    //        Next
            //    //        Msg = Mid(Msg, 1, Len(Msg) - 1)
            //    //        'Msg = "Your Pending Grievances are PGC=" + GridView1.Rows(i).Cells(2).Text + "; Janaspandana=" + GridView1.Rows(i).Cells(3).Text + "; Newspaper=" + GridView1.Rows(i).Cells(4).Text
            //    //        '  Call SendSMS(MobNumber, Msg)
            //    //        status = sms1.SendSMS("app55", "RpA#B$01d", MobNumber, Msg, 0)
            //    //    End If
            //    //Next
            //}
            //catch (Exception ex)
            //{
            //    MyErrors err1 = new MyErrors();
            //    string a = "USER NAME: " + Session["loginid"].ToString() + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
            //    string errno = err1.Err_Insert(a);
            //    Session["ErrNo"] = errno;
            //    Response.Redirect("~/ErrorPage.aspx");
            //}
            ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Currently SMS Feature is not Enabled ....')", true);
            return;
        }

        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.Header)
            {
                e.Row.Cells[0].Text = "Department";
                e.Row.Cells[0].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[1].Text = "Office Name";
                e.Row.Cells[1].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[2].Text = "Mobile No";
                e.Row.Cells[2].HorizontalAlign = HorizontalAlign.Center;
                    }
            else if (e.Row.RowType == DataControlRowType.DataRow)
                    {
                e.Row.Cells[0].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[1].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[2].HorizontalAlign = HorizontalAlign.Center;
            }
        }

    }
}