using System;
using System.IO;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGCReports
{
    public partial class Overdue_Rep : Page
    {
        private string Page_Token = "";

        private void AssignCSRFToken()
        {
            string csrfToken = Guid.NewGuid().ToString();
            Page_Token = Path.GetFileName(Request.Url.AbsolutePath) + "_ID";
            Session[Page_Token] = csrfToken;
            hidCSRF.Value = csrfToken;
        }

        private bool IsPdoUser()
        {
            return Session["Utype"] != null &&
                   string.Equals(
                       Convert.ToString(Session["Utype"]),
                       "2",
                       StringComparison.Ordinal);
        }

        private bool HasValidAuthenticatedSession()
        {
            return Session["loginid"] != null &&
                   Session["AuthToken"] != null &&
                   Request.Cookies["AuthToken"] != null &&
                   string.Equals(
                       Convert.ToString(Session["AuthToken"]),
                       Request.Cookies["AuthToken"].Value,
                       StringComparison.Ordinal);
        }

        private bool ValidateParentUrl()
        {
            string sessionHost = Convert.ToString(Session["ParentURL"]).Trim();
            if (string.IsNullOrWhiteSpace(sessionHost) || Request.Url == null ||
                !string.Equals(sessionHost, Request.Url.Host, StringComparison.OrdinalIgnoreCase))
                return false;

            string configuredHosts =
                System.Configuration.ConfigurationManager.AppSettings["ParentURL"];
            if (string.IsNullOrWhiteSpace(configuredHosts))
                return false;

            string[] allowedHosts = configuredHosts.Split(
                new[] { ' ', '\t', '\r', '\n', ',', ';' },
                StringSplitOptions.RemoveEmptyEntries);

            foreach (string host in allowedHosts)
            {
                if (string.Equals(host.Trim(), Request.Url.Host, StringComparison.OrdinalIgnoreCase))
                    return true;
            }

            return false;
        }

        private void RedirectUnauthorizedUser()
        {
            string mainPage = Convert.ToString(Session["MainPage"]);
            if (string.IsNullOrWhiteSpace(mainPage))
                mainPage = "~/Login.aspx";

            Response.Redirect(mainPage, false);
            Context.ApplicationInstance.CompleteRequest();
        }

        private void RedirectToSessionExpiry()
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/sessionexpires.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }

        private bool EnsurePdoAccess()
        {
            if (!HasValidAuthenticatedSession())
            {
                RedirectToSessionExpiry();
                return false;
            }

            if (!IsPdoUser())
            {
                RedirectUnauthorizedUser();
                return false;
            }

            return true;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!EnsurePdoAccess())
                return;

            if (Session["Statecode"] == null ||
                Session["Distcode"] == null ||
                !ValidateParentUrl())
            {
                RedirectToSessionExpiry();
                return;
            }

            if (!IsPostBack)
            {
                Session.LCID = 2057;

                DDL_State.DataSourceID = "SqlDataSource1";
                DDL_State.DataBind();
                DDL_State.SelectedValue = Convert.ToString(Session["Statecode"]);
                DDL_State.Enabled = false;

                DDL_District.DataSourceID = "SqlDataSource2";
                DDL_District.DataBind();
                DDL_District.SelectedValue = Convert.ToString(Session["Distcode"]);
                DDL_District.Enabled = false;

                ClearReportReadyState();
                GridView1.DataSourceID = "";
                GridView1.DataBind();
                AssignCSRFToken();
            }
            else
            {
                Cmd_Excel.Enabled = IsReportReady();
                AssignCSRFToken();
            }
        }

        private bool IsReportReady()
        {
            return ViewState["PdoOverdueReportReady"] != null &&
                   Convert.ToBoolean(ViewState["PdoOverdueReportReady"]);
        }

        private void SetReportReadyState()
        {
            ViewState["PdoOverdueReportReady"] = true;
            Cmd_Excel.Enabled = true;
        }

        private void ClearReportReadyState()
        {
            ViewState["PdoOverdueReportReady"] = false;
            Cmd_Excel.Enabled = false;
        }

        protected void Cmd_Show_Click(object sender, EventArgs e)
        {
            if (!EnsurePdoAccess())
                return;

            if (DDL_District.SelectedValue == "0" || DDL_State.SelectedValue == "0")
            {
                ScriptManager.RegisterStartupScript(
                    this, GetType(), "pdoOverdueMissingLocation",
                    "alert('State and district could not be identified for this login.');", true);
                return;
            }

            try
            {
                ClearReportReadyState();
                GridView1.DataSourceID = "SqlDataSource5";
                GridView1.DataBind();

                if (GridView1.Rows.Count > 0)
                    SetReportReadyState();
                else
                {
                    ClearReportReadyState();
                    ScriptManager.RegisterStartupScript(
                        this, GetType(), "pdoOverdueNoData",
                        "alert('No overdue applications were found.');", true);
                }
            }
            catch (Exception ex)
            {
                ClearReportReadyState();
                MyErrors err1 = new MyErrors();
                string details = "USER NAME: " + Convert.ToString(Session["loginid"]) +
                    " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path) +
                    " EXCEPTION DESCRIPTION: " + ex;
                Session["ErrNo"] = err1.Err_Insert(details);
                Response.Redirect("~/ErrorPage.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
            }
        }

        public override void VerifyRenderingInServerForm(Control control)
        {
            // Required for server-side GridView rendering during Excel export.
        }

        protected void Cmd_Excel_Click(object sender, EventArgs e)
        {
            if (!EnsurePdoAccess())
                return;

            if (!IsReportReady())
            {
                Cmd_Excel.Enabled = false;
                ScriptManager.RegisterStartupScript(
                    this, GetType(), "pdoOverdueExportNotReady",
                    "alert('Select Show report and wait for the results before exporting.');", true);
                return;
            }

            try
            {
                // Re-query on export so the workbook reflects the current district filter.
                GridView1.DataSourceID = "SqlDataSource5";
                GridView1.DataBind();

                if (GridView1.Rows.Count == 0)
                {
                    ClearReportReadyState();
                    ScriptManager.RegisterStartupScript(
                        this, GetType(), "pdoOverdueExportNoData",
                        "alert('There are no overdue records to export.');", true);
                    return;
                }

                Response.Clear();
                Response.AddHeader("content-disposition", "attachment;filename=Overdue.xls");
                Response.Charset = "";
                Response.ContentType = "application/vnd.ms-excel";
                Response.ContentEncoding = Encoding.Unicode;
                Response.BinaryWrite(Encoding.Unicode.GetPreamble());

                using (StringWriter writer = new StringWriter())
                using (HtmlTextWriter htmlWriter = new HtmlTextWriter(writer))
                {
                    GridView1.RenderControl(htmlWriter);
                    Response.Write(writer.ToString());
                }

                HttpContext.Current.Response.Flush();
                HttpContext.Current.Response.SuppressContent = true;
                HttpContext.Current.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                MyErrors err1 = new MyErrors();
                string details = "USER NAME: " + Convert.ToString(Session["loginid"]) +
                    " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path) +
                    " EXCEPTION DESCRIPTION: " + ex;
                Session["ErrNo"] = err1.Err_Insert(details);
                Response.Redirect("~/ErrorPage.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
            }
        }

        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType != DataControlRowType.Header &&
                e.Row.RowType != DataControlRowType.DataRow)
                return;

            for (int i = 0; i < e.Row.Cells.Count; i++)
                e.Row.Cells[i].HorizontalAlign = HorizontalAlign.Left;
        }
    }
}
