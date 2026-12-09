using System;
using System.IO;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGCMonitoring
{
    public partial class Overdue_Rep : Page
    {
        private string Page_Token = "";
        private const int TpUserType = 7;
        private const int ZpUserType = 8;

        private void AssignCSRFToken()
        {
            string csrfToken = Guid.NewGuid().ToString();
            Page_Token = Path.GetFileName(Request.Url.AbsolutePath) + "_ID";
            Session[Page_Token] = csrfToken;
            hidCSRF.Value = csrfToken;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!HasValidAuthenticatedSession())
            {
                RedirectToSessionExpiry();
                return;
            }

            int userType;
            string talukCode;
            if (!TryGetReportScope(out userType, out talukCode))
            {
                RedirectUnauthorizedUser();
                return;
            }

            if (!ValidateParentUrl())
            {
                RedirectToSessionExpiry();
                return;
            }

            lblReportScope.Text = userType == TpUserType
                ? "TP monitoring: overdue records are limited to your assigned taluk."
                : "ZP monitoring: overdue records cover the authenticated district across all operational taluks.";

            if (!IsPostBack)
            {
                Session.LCID = 2057;

                DDL_State.DataBind();
                SelectBoundValue(DDL_State, Convert.ToString(Session["Statecode"]));
                DDL_State.Enabled = false;

                DDL_District.DataBind();
                SelectBoundValue(DDL_District, Convert.ToString(Session["Distcode"]));
                DDL_District.Enabled = false;

                ClearReportReadyState();
                ClearReportGrid();
                AssignCSRFToken();
            }
            else
            {
                Cmd_Excel.Enabled = IsReportReady();
                AssignCSRFToken();
            }
        }

        private bool HasValidAuthenticatedSession()
        {
            if (Session["loginid"] == null ||
                Session["isAuthenticated"] == null ||
                Session["AuthToken"] == null ||
                Session["Statecode"] == null ||
                Session["Distcode"] == null ||
                Session["Talukcode"] == null ||
                Request.Cookies["AuthToken"] == null)
            {
                return false;
            }

            bool authenticated;
            try
            {
                authenticated = Convert.ToBoolean(Session["isAuthenticated"]);
            }
            catch
            {
                return false;
            }

            return authenticated &&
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
                if (string.Equals(
                    host.Trim(), Request.Url.Host, StringComparison.OrdinalIgnoreCase))
                    return true;
            }

            return false;
        }

        private bool TryGetReportScope(out int userType, out string talukCode)
        {
            userType = 0;
            talukCode = "";

            if (Session["Utype"] == null ||
                !int.TryParse(Convert.ToString(Session["Utype"]), out userType))
                return false;

            talukCode = Convert.ToString(Session["Talukcode"]).Trim();

            if (userType == TpUserType)
                return IsValidTpTalukCode(talukCode);

            if (userType == ZpUserType)
                return talukCode == "0";

            return false;
        }

        private bool IsValidTpTalukCode(string talukCode)
        {
            return talukCode == "1501001" || talukCode == "1501002" ||
                   talukCode == "1501003" || talukCode == "1501004" ||
                   talukCode == "1501005" || talukCode == "1501006" ||
                   talukCode == "1501007" || talukCode == "1501008" ||
                   talukCode == "1501009";
        }

        private void SelectBoundValue(DropDownList list, string value)
        {
            if (list.Items.FindByValue(value) == null)
                throw new InvalidOperationException("The authenticated location is not present in the report filter list.");

            list.SelectedValue = value;
        }

        private string GetReportScopeKey()
        {
            return Convert.ToString(Session["Statecode"]) + "|" +
                   Convert.ToString(Session["Distcode"]) + "|" +
                   Convert.ToString(Session["Talukcode"]) + "|" +
                   Convert.ToString(Session["Utype"]);
        }

        private bool IsReportReady()
        {
            return ViewState["OverdueMonitoringReportReady"] != null &&
                   Convert.ToBoolean(ViewState["OverdueMonitoringReportReady"]);
        }

        private void SetReportReadyState()
        {
            ViewState["OverdueMonitoringReportReady"] = true;
            ViewState["OverdueMonitoringScopeKey"] = GetReportScopeKey();
            Cmd_Excel.Enabled = true;
        }

        private void ClearReportReadyState()
        {
            ViewState["OverdueMonitoringReportReady"] = false;
            ViewState["OverdueMonitoringScopeKey"] = "";
            Cmd_Excel.Enabled = false;
        }

        private bool IsReportScopeUnchanged()
        {
            string savedKey = Convert.ToString(ViewState["OverdueMonitoringScopeKey"]);
            return !string.IsNullOrEmpty(savedKey) &&
                   string.Equals(savedKey, GetReportScopeKey(), StringComparison.Ordinal);
        }

        private void ClearReportGrid()
        {
            GridView1.DataSourceID = "";
            GridView1.DataSource = null;
            GridView1.DataBind();
        }

        private void RedirectUnauthorizedUser()
        {
            string mainPage = Convert.ToString(Session["MainPage"]);
            if (string.IsNullOrWhiteSpace(mainPage))
            {
                string userType = Convert.ToString(Session["Utype"]);
                mainPage = userType == "7" ? "~/PGCTP/TPMainPage.aspx" :
                           userType == "8" ? "~/PGCZP/ZPMainPage.aspx" :
                           "~/Login.aspx";
            }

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

        private void ShowAlert(string message, string key)
        {
            string safeMessage = message.Replace("\\", "\\\\")
                .Replace("'", "\\'").Replace("\r", " ").Replace("\n", " ");
            ScriptManager.RegisterStartupScript(
                this, GetType(), key, "alert('" + safeMessage + "');", true);
        }

        protected void SqlDataSource5_Selecting(object sender, SqlDataSourceSelectingEventArgs e)
        {
            int userType;
            string talukCode;

            if (!TryGetReportScope(out userType, out talukCode))
            {
                e.Cancel = true;
                return;
            }

            e.Command.Parameters["@Scode"].Value =
                Convert.ToString(Session["Statecode"]).Trim();
            e.Command.Parameters["@Dcode"].Value =
                Convert.ToString(Session["Distcode"]).Trim();
            e.Command.Parameters["@Talukcode"].Value = talukCode;
            e.Command.Parameters["@UserType"].Value = userType;
        }

        private void BindReport()
        {
            GridView1.DataSourceID = "SqlDataSource5";
            GridView1.DataBind();
        }

        protected void Cmd_Show_Click(object sender, EventArgs e)
        {
            int userType;
            string talukCode;

            if (!TryGetReportScope(out userType, out talukCode))
            {
                RedirectUnauthorizedUser();
                return;
            }

            ClearReportReadyState();

            try
            {
                BindReport();

                if (GridView1.Rows.Count > 0)
                {
                    SetReportReadyState();
                }
                else
                {
                    ShowAlert(
                        "No overdue applications were found in your authorized geographic scope.",
                        "overdueMonitoringNoData");
                }
            }
            catch (Exception ex)
            {
                ClearReportReadyState();
                System.Diagnostics.Trace.TraceError(
                    "Error loading TP/ZP overdue report. User: {0}. Error: {1}",
                    Convert.ToString(Session["loginid"]), ex);
                ShowAlert(
                    "The overdue report could not be loaded. Please try again or contact the application administrator.",
                    "overdueMonitoringLoadError");
            }
        }

        public override void VerifyRenderingInServerForm(Control control)
        {
            // Required for server-side GridView rendering during Excel export.
        }

        protected void Cmd_Excel_Click(object sender, EventArgs e)
        {
            int userType;
            string talukCode;

            if (!TryGetReportScope(out userType, out talukCode))
            {
                RedirectUnauthorizedUser();
                return;
            }

            if (!IsReportReady())
            {
                Cmd_Excel.Enabled = false;
                ShowAlert(
                    "Select Show report and wait for the results before exporting.",
                    "overdueMonitoringExportNotReady");
                return;
            }

            if (!IsReportScopeUnchanged())
            {
                ClearReportReadyState();
                ClearReportGrid();
                ShowAlert(
                    "The authenticated report scope has changed. Select Show report again before exporting.",
                    "overdueMonitoringExportScopeChanged");
                return;
            }

            try
            {
                // Re-run the same session-scoped query immediately before export.
                BindReport();

                if (GridView1.Rows.Count == 0)
                {
                    ClearReportReadyState();
                    ShowAlert(
                        "There are no overdue records to export.",
                        "overdueMonitoringExportNoData");
                    return;
                }

                Response.Clear();
                Response.AddHeader(
                    "content-disposition",
                    "attachment;filename=Overdue_Monitoring.xls");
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
                MyErrors errors = new MyErrors();
                string details =
                    "USER NAME: " + Convert.ToString(Session["loginid"]) +
                    " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path) +
                    " EXCEPTION DESCRIPTION: " + ex;
                Session["ErrNo"] = errors.Err_Insert(details);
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
