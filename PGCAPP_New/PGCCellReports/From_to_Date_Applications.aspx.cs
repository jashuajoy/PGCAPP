using System;
using System.Globalization;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGCCellReports
{
    public partial class From_to_Date_Applications : System.Web.UI.Page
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
            Page_Token = "PGCCell_" + page_name + "_ID";

            // Assign the CSRF token  to the session variable.
            Session[Page_Token] = CSRF_Token;

            //Finally assign the CSRF token to a hidden field
            hidCSRF.Value = CSRF_Token;
        }


        protected void Page_PreInit(object sender, EventArgs e)
        {
            // Ensure Kannada labels are emitted consistently from this copied Web Forms page.
            Response.ContentEncoding = new System.Text.UTF8Encoding(false);
            Response.Charset = "utf-8";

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
                return;
            }

            // This copy is reserved for PGC Cell logins (Utype 3).
            if (Session["Utype"] == null || Session["Utype"].ToString() != "3")
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
                return;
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
                DDL_Taluk.DataSourceID = "SqlDataSource5";
                DDL_Taluk.DataBind();
                Cmd_Excel.Enabled = false;
                Session.LCID = 2057;
                fdate.Attributes.Add("readonly", "readonly");
                //fdate.ReadOnly = true;
                DateTime today = DateTime.Today;
                string todayText = today.ToString("dd/MM/yyyy", CultureInfo.InvariantCulture);

                fdate.Attributes.Add("readonly", "readonly");
                fdate_CalendarExtender.EndDate = today;
                fdate.Text = todayText;

                tdate.Attributes.Add("readonly", "readonly");
                tdate_CalendarExtender.EndDate = today;
                tdate.Text = todayText;
                GridView1.DataSourceID = "";
                GridView1.DataBind();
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

        protected void DDL_Taluk_DataBound(object sender, EventArgs e)
        {
            ListItem allTaluks = DDL_Taluk.Items.FindByValue("0");

            if (allTaluks == null)
            {
                DDL_Taluk.Items.Insert(0, new ListItem("All Taluks", "0"));
            }
            else
            {
                allTaluks.Text = "All Taluks";
            }

            if (!IsPostBack && DDL_Taluk.Items.FindByValue("0") != null)
                DDL_Taluk.SelectedValue = "0";
        }

        protected void Cmd_Show_Click(object sender, EventArgs e)
        {
            string[] acceptedDateFormats =
            {
                "dd/MM/yyyy", "d/MM/yyyy", "dd/M/yyyy", "d/M/yyyy",
                "dd-MM-yyyy", "d-MM-yyyy", "dd-M-yyyy", "d-M-yyyy"
            };

            DateTime dt1;
            DateTime dt2;

            if (!DateTime.TryParseExact(
                    fdate.Text.Trim(),
                    acceptedDateFormats,
                    CultureInfo.InvariantCulture,
                    DateTimeStyles.None,
                    out dt1) ||
                !DateTime.TryParseExact(
                    tdate.Text.Trim(),
                    acceptedDateFormats,
                    CultureInfo.InvariantCulture,
                    DateTimeStyles.None,
                    out dt2))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Enter valid dates in dd/MM/yyyy format.')", true);
                return;
            }
            if(dt1>dt2)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check From Date and To Date Value ....')", true);
                return;
            }
            if(DDL_District.SelectedValue=="0" || DDL_State.SelectedValue=="0")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select State/District ....')", true);
                return;
            }

            GridView1.DataSourceID = "SqlDataSource4";
            GridView1.DataBind();
            if (GridView1.Rows.Count != 0)
            { Cmd_Excel.Enabled = true; }
            else
            {
                Cmd_Excel.Enabled = false;
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Data Not Available ....')", true);
            }

        }

     
        public override void VerifyRenderingInServerForm(Control control)
        {
            // its required to be overriden because we are rendering server control at client side for export to excel operation
        }
        protected void Cmd_Excel_Click(object sender, EventArgs e)
        {

            try
            {
                Response.Clear();
                Response.AddHeader("content-disposition", "attachment;filename=Application.xls");
                Response.Charset = "";
                Response.ContentType = "application/vnd.xls";
                Response.ContentEncoding = Encoding.Unicode;
                Response.BinaryWrite(Encoding.Unicode.GetPreamble());
                StringWriter StringWriter = new System.IO.StringWriter();
                HtmlTextWriter HtmlTextWriter = new HtmlTextWriter(StringWriter);
                GridView1.RenderControl(HtmlTextWriter);
                Response.Write(StringWriter.ToString());

                HttpContext.Current.Response.Flush(); // Sends all currently buffered output to the client.
                HttpContext.Current.Response.SuppressContent = true;  // Gets or sets a value indicating whether to send HTTP content to the client.
                HttpContext.Current.ApplicationInstance.CompleteRequest(); // Causes ASP.NET to bypass all events and filtering in the HTTP pipeline chain of execution and directly execute the EndRequest event.

            }
            catch (Exception ex)
            {
                MyErrors err1 = new MyErrors();

                string a = "USER NAME: " + Session["loginid"].ToString() + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
                string errno = err1.Err_Insert(a);
                Session["ErrNo"] = errno;
                //ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Some Technical Problem is Occured. Contact Administrator with Error No: " + errno + "')", true);
                Response.Redirect("~/ErrorPage.aspx");
            }
            
        }

    }
}