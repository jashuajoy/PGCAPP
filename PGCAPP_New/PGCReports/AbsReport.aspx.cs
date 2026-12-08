using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Microsoft.Reporting.WebForms;


namespace PGCAPP_New.PGCReports
{
    public partial class AbsReport : System.Web.UI.Page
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
        protected void Page_PreRender(object sender, EventArgs e)
        {
            //ViewState["update"] = Session["update"];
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
                RBL_All.Items[0].Selected = true;
                DDL_Year.SelectedValue = "0";
                DDL_Year.Enabled = false;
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

        protected void RBL_All_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (RBL_All.SelectedValue == "Y")
            {
                DDL_Year.SelectedValue = "0";
                DDL_Year.Enabled = false;
            }
            else
            { DDL_Year.Enabled = true; }

        }

        protected void Cmd_Show_Click(object sender, EventArgs e)
        {
            if (DDL_Year.SelectedValue == "0" && RBL_All.SelectedValue == "N")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select Year ....')", true);
                return;
            }
            try
            {
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("AbsReport_Qry", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2).Value = DDL_State.SelectedValue;
                    cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4).Value = DDL_District.SelectedValue;
                    if (RBL_All.SelectedValue == "Y")  //   'For all Years
                        cmd.Parameters.Add("@yr", SqlDbType.VarChar, 4).Value = "0";
                    else  // 'For Selected Year
                        cmd.Parameters.Add("@yr", SqlDbType.VarChar, 4).Value = DDL_Year.SelectedItem.Text;
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    
                    SqlCommand cmd = new SqlCommand("AbsReport_Rep_Qry", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2).Value = DDL_State.SelectedValue;
                    cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4).Value = DDL_District.SelectedValue;
                    if (RBL_All.SelectedValue == "Y")  //   'For all Years
                        cmd.Parameters.Add("@yr", SqlDbType.VarChar, 4).Value = "0";
                    else  // 'For Selected Year
                        cmd.Parameters.Add("@yr", SqlDbType.VarChar, 4).Value = DDL_Year.SelectedItem.Text;

                    con.Open();
                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataSet dt = new DataSet();
                    dt.Clear();
                    sda.Fill(dt, "AbsReport_Rep_Qry");

                    if (dt.Tables["AbsReport_Rep_Qry"].Rows.Count > 0)
                    {
                        String path = Server.MapPath("~/PGCReports/AbsReport.rdlc");
                        ReportViewer1.ProcessingMode = Microsoft.Reporting.WebForms.ProcessingMode.Local;
                        ReportViewer1.LocalReport.ReportPath = path;

                        ReportViewer1.LocalReport.EnableExternalImages = true;
                        ReportViewer1.Width = Unit.Percentage(100);
                        ReportViewer1.Height = 600;

                        ReportParameter[] param = new ReportParameter[1];
                        param[0] = new ReportParameter("Report_Parameter_0", "Abstract Pendency Report of " + DDL_District.SelectedItem.Text + " District");
                        ReportViewer1.LocalReport.SetParameters(param);

                        ReportDataSource rds = new ReportDataSource();
                        rds.Name = "AbsReport_DataSet_AbsReport_Rep_Qry"; // ds cum proc                      
                        rds.Value = dt.Tables[0];
                        ReportViewer1.LocalReport.DataSources.Clear();
                        ReportViewer1.LocalReport.DataSources.Add(rds);
                        ReportViewer1.LocalReport.Refresh();
                        ReportViewer1.Visible = true;
                        ReportViewer1.ShowPrintButton = true;
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Abstract Report Not AVailable')", true);
                        return;
                    }
                }
            }
            catch (Exception ex)
            {
                MyErrors err1 = new MyErrors();

                string a = "USER NAME:" + Session["loginid"].ToString() + "FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
                string errno = err1.Err_Insert(a);
                Session["ErrNo"] = errno;
                //ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Some Technical Problem is Occured. Contact Administrator with Error No: " + errno + "')", true);
                Response.Redirect("~/ErrorPage.aspx");
            }

        }
    }
}