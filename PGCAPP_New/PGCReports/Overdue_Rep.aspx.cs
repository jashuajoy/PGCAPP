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
            return string.Equals(
                Convert.ToString(Session["Utype"]),
                "2",
                StringComparison.Ordinal);
        }

        private bool HasValidAuthenticatedSession()
        {
            if (Session["loginid"] == null ||
                Session["isAuthenticated"] == null ||
                Session["AuthToken"] == null ||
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
            {
                return false;
            }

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

        private bool TryGetOfficeScope(
            out string stateCode,
            out string districtCode,
            out short departmentCode,
            out short officeCode,
            out string talukCode)
        {
            stateCode = Convert.ToString(Session["Statecode"]).Trim();
            districtCode = Convert.ToString(Session["Distcode"]).Trim();
            talukCode = Convert.ToString(Session["Talukcode"]).Trim();
            departmentCode = 0;
            officeCode = 0;

            int stateNumber;
            int districtNumber;
            short parsedDepartment;
            short parsedOffice;

            if (!int.TryParse(stateCode, out stateNumber) || stateNumber <= 0 ||
                !int.TryParse(districtCode, out districtNumber) || districtNumber <= 0 ||
                !short.TryParse(Convert.ToString(Session["Deptcode"]).Trim(), out parsedDepartment) ||
                parsedDepartment <= 0 ||
                !short.TryParse(Convert.ToString(Session["Offcode"]).Trim(), out parsedOffice) ||
                parsedOffice <= 0)
            {
                return false;
            }

            if (talukCode != "0" &&
                (talukCode.Length != 7 || !int.TryParse(talukCode, out stateNumber)))
            {
                return false;
            }

            departmentCode = parsedDepartment;
            officeCode = parsedOffice;
            return true;
        }

        private bool EnsurePdoOfficeAccess()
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

            if (!ValidateParentUrl())
            {
                RedirectToSessionExpiry();
                return false;
            }

            string stateCode;
            string districtCode;
            string talukCode;
            short departmentCode;
            short officeCode;

            if (!TryGetOfficeScope(
                out stateCode, out districtCode,
                out departmentCode, out officeCode, out talukCode))
            {
                RedirectUnauthorizedUser();
                return false;
            }

            return true;
        }

        private void RedirectUnauthorizedUser()
        {
            string mainPage = Convert.ToString(Session["MainPage"]);
            if (string.IsNullOrWhiteSpace(mainPage))
            {
                mainPage = IsPdoUser() ? "~/PGCOfficers/OfficerMainPage.aspx" : "~/Login.aspx";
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

        private string GetReportScopeKey()
        {
            string stateCode;
            string districtCode;
            string talukCode;
            short departmentCode;
            short officeCode;

            if (!TryGetOfficeScope(
                out stateCode, out districtCode,
                out departmentCode, out officeCode, out talukCode))
            {
                return "";
            }

            return stateCode + "|" + districtCode + "|" +
                   departmentCode + "|" + officeCode + "|" + talukCode;
        }

        private bool IsReportReady()
        {
            return ViewState["PdoOverdueOfficeReportReady"] != null &&
                   Convert.ToBoolean(ViewState["PdoOverdueOfficeReportReady"]);
        }

        private bool IsReportScopeUnchanged()
        {
            string savedKey = Convert.ToString(ViewState["PdoOverdueOfficeScopeKey"]);
            return !string.IsNullOrEmpty(savedKey) &&
                   string.Equals(savedKey, GetReportScopeKey(), StringComparison.Ordinal);
        }

        private void SetReportReadyState()
        {
            ViewState["PdoOverdueOfficeReportReady"] = true;
            ViewState["PdoOverdueOfficeScopeKey"] = GetReportScopeKey();
            Cmd_Excel.Enabled = true;
        }

        private void ClearReportReadyState()
        {
            ViewState["PdoOverdueOfficeReportReady"] = false;
            ViewState["PdoOverdueOfficeScopeKey"] = "";
            Cmd_Excel.Enabled = false;
        }

        private void ClearReportGrid()
        {
            GridView1.DataSourceID = "";
            GridView1.DataSource = null;
            GridView1.DataBind();
        }

        private void SelectBoundValue(DropDownList list, string value)
        {
            if (list.Items.FindByValue(value) == null)
                throw new InvalidOperationException(
                    "The authenticated location is not present in the report display list.");

            list.SelectedValue = value;
        }

        private string GetSessionDisplayValue(string nameKey, string codeKey, string label)
        {
            string displayValue = Convert.ToString(Session[nameKey]).Trim();
            if (!string.IsNullOrWhiteSpace(displayValue))
                return displayValue;

            return label + " (" + Convert.ToString(Session[codeKey]).Trim() + ")";
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!EnsurePdoOfficeAccess())
                return;

            Response.ContentEncoding = Encoding.UTF8;
            Response.Charset = "utf-8";
            Label2.Text = "State / \u0CB0\u0CBE\u0C9C\u0CCD\u0CAF";
            Label3.Text = "District / \u0C9C\u0CBF\u0CB2\u0CCD\u0CB2\u0CC6";

            string stateCode;
            string districtCode;
            string talukCode;
            short departmentCode;
            short officeCode;
            TryGetOfficeScope(
                out stateCode, out districtCode,
                out departmentCode, out officeCode, out talukCode);

            lblReportScope.Text =
                "Report and Excel export are limited to the department and office assigned to this PDO login.";

            txtDepartment.Text = GetSessionDisplayValue("Deptname", "Deptcode", "Department");
            txtOffice.Text = GetSessionDisplayValue("Officename", "Offcode", "Office");

            if (!IsPostBack)
            {
                Session.LCID = 2057;

                try
                {
                    DDL_State.DataBind();
                    SelectBoundValue(DDL_State, stateCode);
                    DDL_State.Enabled = false;

                    DDL_District.DataBind();
                    SelectBoundValue(DDL_District, districtCode);
                    DDL_District.Enabled = false;

                    ClearReportReadyState();
                    ClearReportGrid();
                }
                catch (Exception ex)
                {
                    LogAndRedirectError(ex);
                    return;
                }
            }
            else
            {
                Cmd_Excel.Enabled = IsReportReady() && IsReportScopeUnchanged();
            }

            AssignCSRFToken();
        }

        protected void SqlDataSource5_Selecting(object sender, SqlDataSourceSelectingEventArgs e)
        {
            if (!EnsurePdoOfficeAccess())
            {
                e.Cancel = true;
                return;
            }

            string stateCode;
            string districtCode;
            string talukCode;
            short departmentCode;
            short officeCode;

            if (!TryGetOfficeScope(
                out stateCode, out districtCode,
                out departmentCode, out officeCode, out talukCode))
            {
                e.Cancel = true;
                return;
            }

            e.Command.Parameters["@Scode"].Value = stateCode;
            e.Command.Parameters["@Dcode"].Value = districtCode;
            e.Command.Parameters["@Deptcode"].Value = departmentCode;
            e.Command.Parameters["@OffCode"].Value = officeCode;
            e.Command.Parameters["@Talukcode"].Value = talukCode;
        }

        private void BindReport()
        {
            GridView1.DataSourceID = "SqlDataSource5";
            GridView1.DataBind();
        }

        protected void Cmd_Show_Click(object sender, EventArgs e)
        {
            if (!EnsurePdoOfficeAccess())
                return;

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
                        "No overdue grievances were found for your assigned office.",
                        "pdoOverdueOfficeNoData");
                }
            }
            catch (Exception ex)
            {
                ClearReportReadyState();
                LogAndRedirectError(ex);
            }
        }

        public override void VerifyRenderingInServerForm(Control control)
        {
            // Required for server-side GridView rendering during Excel export.
        }

        protected void Cmd_Excel_Click(object sender, EventArgs e)
        {
            if (!EnsurePdoOfficeAccess())
                return;

            if (!IsReportReady() || !IsReportScopeUnchanged())
            {
                ClearReportReadyState();
                ShowAlert(
                    "Run the report again before exporting. The authorized office scope has changed or the report is no longer ready.",
                    "pdoOverdueOfficeExportNotReady");
                return;
            }

            try
            {
                // Re-query with the authenticated session scope before creating the workbook.
                BindReport();

                if (GridView1.Rows.Count == 0)
                {
                    ClearReportReadyState();
                    ShowAlert(
                        "There are no overdue grievances to export for your assigned office.",
                        "pdoOverdueOfficeExportNoData");
                    return;
                }

                Response.Clear();
                Response.Buffer = true;
                Response.AddHeader(
                    "content-disposition",
                    "attachment;filename=Overdue_Office_Grievances.xls");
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

                Response.Flush();
                Response.SuppressContent = true;
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                LogAndRedirectError(ex);
            }
        }

        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType != DataControlRowType.Header &&
                e.Row.RowType != DataControlRowType.DataRow)
            {
                return;
            }

            for (int i = 0; i < e.Row.Cells.Count; i++)
                e.Row.Cells[i].HorizontalAlign = HorizontalAlign.Left;
        }

        private void LogAndRedirectError(Exception ex)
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
}