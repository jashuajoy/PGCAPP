using System;
using System.IO;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGCMonitoring
{
    public partial class OfficeWise_Rep : Page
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
            if (Session["loginid"] == null || Session["AuthToken"] == null ||
                Request.Cookies["AuthToken"] == null ||
                !string.Equals(Convert.ToString(Session["AuthToken"]),
                    Request.Cookies["AuthToken"].Value, StringComparison.Ordinal))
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

            ApplyOfficeLevelUi(userType);
            if (!IsPostBack)
            {
                Session.LCID = 2057;
                DDL_State.DataBind();
                SelectBoundValue(DDL_State, Convert.ToString(Session["Statecode"]));
                DDL_State.Enabled = false;

                DDL_District.DataBind();
                SelectBoundValue(DDL_District, Convert.ToString(Session["Distcode"]));
                DDL_District.Enabled = false;

                DDL_Department.DataBind();
                EnsureZeroOption(DDL_Department, "Select Department");
                DDL_Department.SelectedValue = "0";

                DDL_Office.DataBind();
                EnsureZeroOption(DDL_Office, "Select Office");
                DDL_Office.SelectedValue = "0";

                DDL_Category.DataBind();
                EnsureZeroOption(DDL_Category, "All Categories");
                DDL_Category.SelectedValue = "0";

                DDL_Year.DataBind();
                EnsureZeroOption(DDL_Year, "All Years");
                DDL_Year.SelectedValue = "0";
                Hyear.Value = "0";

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

        private bool ValidateParentUrl()
        {
            string sessionHost = Convert.ToString(Session["ParentURL"]).Trim();
            if (string.IsNullOrWhiteSpace(sessionHost) || Request.Url == null ||
                !string.Equals(sessionHost, Request.Url.Host, StringComparison.OrdinalIgnoreCase))
                return false;

            string configuredHosts = System.Configuration.ConfigurationManager.AppSettings["ParentURL"];
            if (string.IsNullOrWhiteSpace(configuredHosts))
                return false;

            string[] allowedHosts = configuredHosts.Split(new[] { ' ', '\t', '\r', '\n', ',', ';' },
                StringSplitOptions.RemoveEmptyEntries);
            foreach (string host in allowedHosts)
                if (string.Equals(host.Trim(), Request.Url.Host, StringComparison.OrdinalIgnoreCase))
                    return true;
            return false;
        }

        private void ApplyOfficeLevelUi(int userType)
        {
            Cmd_Show.Enabled = true;
            Cmd_Excel.Enabled = IsReportReady();
            Label1.Text = userType == TpUserType
                ? "TP monitoring: offices and grievance records are restricted to your assigned taluk."
                : "ZP monitoring: offices and grievance records cover the authenticated district across all taluks.";
        }

        private bool TryGetReportScope(out int userType, out string talukCode)
        {
            userType = 0;
            talukCode = "";
            if (Session["Utype"] == null ||
                !int.TryParse(Convert.ToString(Session["Utype"]), out userType) ||
                Session["Talukcode"] == null || Session["Statecode"] == null || Session["Distcode"] == null)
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

        private void EnsureZeroOption(DropDownList list, string text)
        {
            if (list.Items.FindByValue("0") == null)
                list.Items.Insert(0, new ListItem(text, "0"));
        }

        private void SelectBoundValue(DropDownList list, string value)
        {
            if (list.Items.FindByValue(value) == null)
                throw new InvalidOperationException("Authenticated location is missing from report filter data.");
            list.SelectedValue = value;
        }

        private bool TryValidateReportFilters(out string errorMessage)
        {
            errorMessage = "";
            short departmentCode;
            if (!short.TryParse(DDL_Department.SelectedValue, out departmentCode) || departmentCode <= 0)
            {
                errorMessage = "Select a Department.";
                return false;
            }

            short officeCode;
            if (!short.TryParse(DDL_Office.SelectedValue, out officeCode) || officeCode <= 0)
            {
                errorMessage = "Select an Office.";
                return false;
            }

            short categoryCode;
            if (!short.TryParse(DDL_Category.SelectedValue, out categoryCode) || categoryCode < 0)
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
                if (value[i] < '0' || value[i] > '9')
                    return false;
            return true;
        }

        private string GetCurrentReportFilterKey()
        {
            return Convert.ToString(DDL_Department.SelectedValue) + "|" +
                   Convert.ToString(DDL_Office.SelectedValue) + "|" +
                   Convert.ToString(DDL_Category.SelectedValue) + "|" +
                   Convert.ToString(Hyear.Value) + "|" +
                   Convert.ToString(rbl_status.SelectedValue);
        }

        private bool IsReportReady()
        {
            return ViewState["OfficeWiseReportReady"] != null &&
                   Convert.ToBoolean(ViewState["OfficeWiseReportReady"]);
        }

        private void SetReportReadyState()
        {
            ViewState["OfficeWiseReportReady"] = true;
            ViewState["OfficeWiseReportFilterKey"] = GetCurrentReportFilterKey();
            Cmd_Excel.Enabled = true;
        }

        private void ClearReportReadyState()
        {
            ViewState["OfficeWiseReportReady"] = false;
            ViewState["OfficeWiseReportFilterKey"] = "";
            Cmd_Excel.Enabled = false;
        }

        private bool IsReportFilterStateUnchanged()
        {
            string savedKey = Convert.ToString(ViewState["OfficeWiseReportFilterKey"]);
            return !string.IsNullOrEmpty(savedKey) &&
                   string.Equals(savedKey, GetCurrentReportFilterKey(), StringComparison.Ordinal);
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
            string safe = message.Replace("\\", "\\\\").Replace("'", "\\'")
                .Replace("\r", " ").Replace("\n", " ");
            ScriptManager.RegisterStartupScript(this, GetType(), key, "alert('" + safe + "');", true);
        }

        protected void SqlDataSource7_Selecting(object sender, SqlDataSourceSelectingEventArgs e)
        {
            int userType;
            string talukCode;
            short departmentCode;
            if (!TryGetReportScope(out userType, out talukCode) ||
                !short.TryParse(DDL_Department.SelectedValue, out departmentCode) || departmentCode < 0)
            {
                e.Cancel = true;
                return;
            }

            e.Command.Parameters["@Scode"].Value = Convert.ToString(Session["Statecode"]).Trim();
            e.Command.Parameters["@Dcode"].Value = Convert.ToString(Session["Distcode"]).Trim();
            e.Command.Parameters["@Dept_Code"].Value = departmentCode;
            e.Command.Parameters["@Talukcode"].Value = talukCode;
            e.Command.Parameters["@UserType"].Value = userType;
        }

        protected void SqlDataSource4_Selecting(object sender, SqlDataSourceSelectingEventArgs e)
        {
            int userType;
            string talukCode;
            short departmentCode, officeCode, categoryCode;
            if (!TryGetReportScope(out userType, out talukCode) ||
                !short.TryParse(DDL_Department.SelectedValue, out departmentCode) || departmentCode <= 0 ||
                !short.TryParse(DDL_Office.SelectedValue, out officeCode) || officeCode <= 0 ||
                !short.TryParse(DDL_Category.SelectedValue, out categoryCode) || categoryCode < 0)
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

            e.Command.Parameters["@Scode"].Value = Convert.ToString(Session["Statecode"]).Trim();
            e.Command.Parameters["@Dcode"].Value = Convert.ToString(Session["Distcode"]).Trim();
            e.Command.Parameters["@Deptcode"].Value = departmentCode;
            e.Command.Parameters["@cat"].Value = categoryCode;
            e.Command.Parameters["@OffCode"].Value = officeCode;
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

        protected void DDL_Department_SelectedIndexChanged(object sender, EventArgs e)
        {
            ClearReportReadyState();
            ClearReportGrid();
            DDL_Office.DataSourceID = "SqlDataSource7";
            DDL_Office.DataBind();
            EnsureZeroOption(DDL_Office, "Select Office");
            DDL_Office.SelectedValue = "0";
        }

        protected void DDL_Office_SelectedIndexChanged(object sender, EventArgs e)
        {
            ClearReportReadyState();
            ClearReportGrid();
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

            string message;
            if (!TryValidateReportFilters(out message))
            {
                ClearReportReadyState();
                ClearReportGrid();
                ShowAlert(message, "officewiseFilterValidation");
                return;
            }

            try
            {
                BindReport();
                if (GridView1.Rows.Count > 0)
                    SetReportReadyState();
                else
                {
                    ClearReportReadyState();
                    ShowAlert("Data is not available for the selected filters and your authorized geographic scope.", "officewiseNoData");
                }
            }
            catch (Exception ex)
            {
                ClearReportReadyState();
                System.Diagnostics.Trace.TraceError(
                    "Error loading TP/ZP office-wise report. User: {0}. Error: {1}",
                    Convert.ToString(Session["loginid"]), ex);
                ShowAlert("The report could not be loaded. Please try again or contact the application administrator.", "officewiseLoadError");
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
                ShowAlert("Select Show report and wait for the results before exporting.", "officewiseExportNotReady");
                return;
            }

            if (!IsReportFilterStateUnchanged())
            {
                ClearReportReadyState();
                ClearReportGrid();
                ShowAlert("The filters have changed. Select Show report again before exporting.", "officewiseExportFiltersChanged");
                return;
            }

            try
            {
                BindReport();
                if (GridView1.Rows.Count == 0)
                {
                    ClearReportReadyState();
                    ShowAlert("There are no records to export for the selected filters.", "officewiseExportNoData");
                    return;
                }

                Response.Clear();
                Response.AddHeader("content-disposition", "attachment;filename=OfficeWise_Rep.xls");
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

            int[] hidden = { 0, 1, 4, 10 };
            foreach (int index in hidden)
                if (index < e.Row.Cells.Count)
                    e.Row.Cells[index].Visible = false;

            int[] leftAligned = { 2, 5, 7, 8, 9 };
            foreach (int index in leftAligned)
                if (index < e.Row.Cells.Count)
                    e.Row.Cells[index].HorizontalAlign = HorizontalAlign.Left;
        }

        protected void DDL_Year_SelectedIndexChanged(object sender, EventArgs e)
        {
            Hyear.Value = DDL_Year.SelectedValue == "0" ? "0" : DDL_Year.SelectedItem.Text;
            ClearReportReadyState();
            ClearReportGrid();
        }
    }
}