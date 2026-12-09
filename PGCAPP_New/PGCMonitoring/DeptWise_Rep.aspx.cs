using System;
using System.IO;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGCMonitoring
{
    public partial class DeptWise_Rep : System.Web.UI.Page
    {
        private string Page_Token = "";

        private const string TpUserType = "7";
        private const string ZpUserType = "8";

        private void AssignCSRFToken()
        {
            string csrfToken = Guid.NewGuid().ToString();
            string pageName = Path.GetFileName(Request.Url.AbsolutePath);

            Page_Token = pageName + "_ID";
            Session[Page_Token] = csrfToken;
            hidCSRF.Value = csrfToken;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["loginid"] == null ||
                Session["AuthToken"] == null ||
                Request.Cookies["AuthToken"] == null ||
                !string.Equals(
                    Convert.ToString(Session["AuthToken"]),
                    Request.Cookies["AuthToken"].Value,
                    StringComparison.Ordinal))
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

            if (Session["Statecode"] == null ||
                Session["Distcode"] == null ||
                Session["ParentURL"] == null)
            {
                RedirectToSessionExpiry();
                return;
            }

            string allowedHosts =
                System.Configuration.ConfigurationManager.AppSettings["ParentURL"];

            if (string.IsNullOrWhiteSpace(allowedHosts) ||
                !allowedHosts.Contains(Convert.ToString(Session["ParentURL"])))
            {
                RedirectToSessionExpiry();
                return;
            }

            ApplyOfficeLevelUi(userType, talukCode);

            if (!IsPostBack)
            {
                Session.LCID = 2057;

                DDL_State.DataSourceID = "SqlDataSource1";
                DDL_State.DataBind();
                SelectBoundValue(
                    DDL_State,
                    Convert.ToString(Session["Statecode"]));
                DDL_State.Enabled = false;

                DDL_District.DataSourceID = "SqlDataSource2";
                DDL_District.DataBind();
                SelectBoundValue(
                    DDL_District,
                    Convert.ToString(Session["Distcode"]));
                DDL_District.Enabled = false;

                DDL_Category.DataSourceID = "SqlDataSource3";
                DDL_Category.DataBind();
                EnsureZeroOption(DDL_Category, "All Categories");
                DDL_Category.SelectedValue = "0";

                DDL_Year.DataSourceID = "SqlDataSource6";
                DDL_Year.DataBind();
                EnsureZeroOption(DDL_Year, "All Years");
                DDL_Year.SelectedValue = "0";

                DDL_Department.DataSourceID = "SqlDataSource5";
                DDL_Department.DataBind();
                EnsureZeroOption(DDL_Department, "Select Department");
                DDL_Department.SelectedValue = "0";

                Hyear.Value = "0";
                ClearReportReadyState();

                // Do not execute the report until the user chooses Show Report.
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

        private void ApplyOfficeLevelUi(int userType, string talukCode)
        {
            // Only the dedicated TP/ZP roles can reach this page.
            pnlDepartment.Visible = true;
            Label16.Visible = true;
            DDL_Department.Visible = true;
            RequiredFieldValidator6.Visible = true;
            RequiredFieldValidator6.Enabled = true;

            Cmd_Show.Enabled = true;
            Cmd_Excel.Enabled = IsReportReady();

            if (userType == 7)
            {
                lblReportScope.Text =
                    "TP monitoring: results are restricted to applications registered under your assigned taluk.";
            }
            else
            {
                lblReportScope.Text =
                    "ZP monitoring: results cover the authenticated district across all operational taluks.";
            }
        }

        private bool TryGetReportScope(out int userType, out string talukCode)
        {
            userType = 0;
            talukCode = "";

            if (Session["Utype"] == null ||
                !int.TryParse(Convert.ToString(Session["Utype"]), out userType) ||
                Session["Talukcode"] == null)
            {
                return false;
            }

            talukCode = Convert.ToString(Session["Talukcode"]).Trim();

            if (userType == 7)
                return IsValidTpTalukCode(talukCode);

            if (userType == 8)
                return talukCode == "0";

            return false;
        }

        private bool IsValidTpTalukCode(string talukCode)
        {
            // Keep this list aligned with MonitoringSite.Master authorization.
            return talukCode == "1501001" ||
                   talukCode == "1501002" ||
                   talukCode == "1501003" ||
                   talukCode == "1501004" ||
                   talukCode == "1501005" ||
                   talukCode == "1501006" ||
                   talukCode == "1501007" ||
                   talukCode == "1501008" ||
                   talukCode == "1501009";
        }

        private void EnsureZeroOption(
            DropDownList list,
            string text)
        {
            if (list.Items.FindByValue("0") == null)
                list.Items.Insert(0, new ListItem(text, "0"));
        }

        private void SelectBoundValue(DropDownList list, string value)
        {
            if (list.Items.FindByValue(value) != null)
            {
                list.SelectedValue = value;
            }
            else
            {
                throw new InvalidOperationException(
                    "The authenticated location is not present in the report filter list.");
            }
        }

        private bool TryValidateReportFilters(out string errorMessage)
        {
            errorMessage = "";

            short departmentCode;
            if (!short.TryParse(DDL_Department.SelectedValue, out departmentCode) ||
                departmentCode <= 0)
            {
                errorMessage = "Select a Department.";
                return false;
            }

            short categoryCode;
            if (!short.TryParse(DDL_Category.SelectedValue, out categoryCode) ||
                categoryCode < 0)
            {
                errorMessage = "Select a valid Category.";
                return false;
            }

            string year = Convert.ToString(Hyear.Value).Trim();
            if (string.IsNullOrEmpty(year))
                year = "0";

            if (year != "0" && (year.Length != 4 || !IsDigitsOnly(year)))
            {
                errorMessage = "Select a valid Year.";
                return false;
            }

            string status = Convert.ToString(rbl_status.SelectedValue).Trim();
            if (status != "P" && status != "C" && status != "B")
            {
                errorMessage = "Select a valid Application status.";
                return false;
            }

            return true;
        }

        private bool IsDigitsOnly(string value)
        {
            if (string.IsNullOrEmpty(value))
                return false;

            for (int i = 0; i < value.Length; i++)
            {
                if (value[i] < '0' || value[i] > '9')
                    return false;
            }

            return true;
        }

        private string GetCurrentReportFilterKey()
        {
            return Convert.ToString(DDL_Department.SelectedValue) + "|" +
                   Convert.ToString(DDL_Category.SelectedValue) + "|" +
                   Convert.ToString(Hyear.Value) + "|" +
                   Convert.ToString(rbl_status.SelectedValue);
        }

        private bool IsReportReady()
        {
            return ViewState["DeptWiseReportReady"] != null &&
                   Convert.ToBoolean(ViewState["DeptWiseReportReady"]);
        }

        private void SetReportReadyState()
        {
            ViewState["DeptWiseReportReady"] = true;
            ViewState["DeptWiseReportFilterKey"] = GetCurrentReportFilterKey();
            Cmd_Excel.Enabled = true;
        }

        private void ClearReportReadyState()
        {
            ViewState["DeptWiseReportReady"] = false;
            ViewState["DeptWiseReportFilterKey"] = "";
            Cmd_Excel.Enabled = false;
        }

        private bool IsReportFilterStateUnchanged()
        {
            string savedKey =
                Convert.ToString(ViewState["DeptWiseReportFilterKey"]);

            return !string.IsNullOrEmpty(savedKey) &&
                   string.Equals(
                       savedKey,
                       GetCurrentReportFilterKey(),
                       StringComparison.Ordinal);
        }

        private void RedirectUnauthorizedUser()
        {
            // Preserve the authenticated session and return the user to its dashboard.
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

        private void ShowAlert(string message, string key)
        {
            string safeMessage = message
                .Replace("\\", "\\\\")
                .Replace("'", "\\'")
                .Replace("\r", " ")
                .Replace("\n", " ");

            ScriptManager.RegisterStartupScript(
                this,
                GetType(),
                key,
                "alert('" + safeMessage + "');",
                true);
        }

        protected void SqlDataSource4_Selecting(
            object sender,
            SqlDataSourceSelectingEventArgs e)
        {
            int userType;
            string talukCode;
            short departmentCode;
            short categoryCode;

            if (!TryGetReportScope(out userType, out talukCode) ||
                !short.TryParse(DDL_Department.SelectedValue, out departmentCode) ||
                departmentCode <= 0 ||
                !short.TryParse(DDL_Category.SelectedValue, out categoryCode) ||
                categoryCode < 0)
            {
                e.Cancel = true;
                return;
            }

            string status = Convert.ToString(rbl_status.SelectedValue).Trim();
            if (status != "P" && status != "C" && status != "B")
            {
                e.Cancel = true;
                return;
            }

            string year = Convert.ToString(Hyear.Value).Trim();
            if (string.IsNullOrEmpty(year))
                year = "0";

            if (year != "0" && (year.Length != 4 || !IsDigitsOnly(year)))
            {
                e.Cancel = true;
                return;
            }

            // Set every security-sensitive parameter from the authenticated
            // server session. Only the report filters come from the controls.
            e.Command.Parameters["@Scode"].Value =
                Convert.ToString(Session["Statecode"]).Trim();
            e.Command.Parameters["@Dcode"].Value =
                Convert.ToString(Session["Distcode"]).Trim();
            e.Command.Parameters["@Deptcode"].Value = departmentCode;
            e.Command.Parameters["@cat"].Value = categoryCode;
            e.Command.Parameters["@yr"].Value = year;
            e.Command.Parameters["@pstatus"].Value = status;
            e.Command.Parameters["@Talukcode"].Value = talukCode;
            e.Command.Parameters["@UserType"].Value = userType;
        }

        private void BindReport()
        {
            GridView1.DataSourceID = "SqlDataSource4";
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

            string validationMessage;
            if (!TryValidateReportFilters(out validationMessage))
            {
                ClearReportReadyState();
                ShowAlert(validationMessage, "deptwiseFilterValidation");
                return;
            }

            try
            {
                BindReport();

                if (GridView1.Rows.Count > 0)
                {
                    SetReportReadyState();
                }
                else
                {
                    ClearReportReadyState();
                    ShowAlert(
                        "Data is not available for the selected filters and your authorized geographic scope.",
                        "deptwiseNoData");
                }
            }
            catch (Exception ex)
            {
                ClearReportReadyState();
                System.Diagnostics.Trace.TraceError(
                    "Error loading TP/ZP department-wise report. User: {0}. Error: {1}",
                    Convert.ToString(Session["loginid"]),
                    ex);
                ShowAlert(
                    "The report could not be loaded. Please try again or contact the application administrator.",
                    "deptwiseLoadError");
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
                    "Select Show Report and wait for the results before exporting.",
                    "deptwiseExportNotReady");
                return;
            }

            if (!IsReportFilterStateUnchanged())
            {
                ClearReportReadyState();
                ShowAlert(
                    "The filters have changed. Select Show Report again before exporting.",
                    "deptwiseExportFiltersChanged");
                return;
            }

            try
            {
                // Re-run the exact same session-scoped query immediately before
                // export so the spreadsheet cannot contain stale or broader rows.
                BindReport();

                if (GridView1.Rows.Count == 0)
                {
                    ClearReportReadyState();
                    ShowAlert(
                        "There are no records to export for the selected filters.",
                        "deptwiseExportNoData");
                    return;
                }

                Response.Clear();
                Response.AddHeader(
                    "content-disposition",
                    "attachment;filename=DeptWise_Rep.xls");
                Response.Charset = "";
                Response.ContentType = "application/vnd.ms-excel";
                Response.ContentEncoding = Encoding.Unicode;
                Response.BinaryWrite(Encoding.Unicode.GetPreamble());

                using (StringWriter stringWriter = new StringWriter())
                using (HtmlTextWriter htmlWriter = new HtmlTextWriter(stringWriter))
                {
                    GridView1.RenderControl(htmlWriter);
                    Response.Write(stringWriter.ToString());
                }

                HttpContext.Current.Response.Flush();
                HttpContext.Current.Response.SuppressContent = true;
                HttpContext.Current.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                MyErrors err1 = new MyErrors();
                string details =
                    "USER NAME: " + Convert.ToString(Session["loginid"]) +
                    " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path) +
                    " EXCEPTION DESCRIPTION: " + ex;

                string errorNumber = err1.Err_Insert(details);
                Session["ErrNo"] = errorNumber;
                Response.Redirect("~/ErrorPage.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
            }
        }

        protected void GridView1_RowDataBound(
            object sender,
            GridViewRowEventArgs e)
        {
            if (e.Row.RowType != DataControlRowType.Header &&
                e.Row.RowType != DataControlRowType.DataRow)
            {
                return;
            }

            // Preserve the original report's hidden identifier columns.
            int[] hiddenColumns = { 0, 1, 4, 10 };

            foreach (int columnIndex in hiddenColumns)
            {
                if (columnIndex < e.Row.Cells.Count)
                    e.Row.Cells[columnIndex].Visible = false;
            }

            int[] leftAlignedColumns = { 2, 5, 7, 8, 9 };
            foreach (int columnIndex in leftAlignedColumns)
            {
                if (columnIndex < e.Row.Cells.Count)
                    e.Row.Cells[columnIndex].HorizontalAlign = HorizontalAlign.Left;
            }
        }

        protected void DDL_Year_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (DDL_Year.SelectedValue == "0")
                Hyear.Value = "0";
            else
                Hyear.Value = DDL_Year.SelectedItem.Text;

            // A changed year invalidates the prior result/export state.
            ClearReportReadyState();
            GridView1.DataSourceID = "";
            GridView1.DataBind();
        }
    }
}
