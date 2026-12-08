
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Diagnostics;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGCTP
{
    public partial class TPMainPage : Page
    {
        private const string StateCode = "15";
        private const string DistrictCode = "1501";
        private const string DepartmentCode = "4";
        private const string TpUserType = "7";

        private const string GrievanceDetailsPage =
            "~/PGCMonitoring/GrievanceDetails.aspx";

        private static readonly HashSet<string> ValidTalukCodes =
            new HashSet<string>(StringComparer.Ordinal)
            {
                "1501001",
                "1501002",
                "1501003",
                "1501004",
                "1501005",
                "1501006",
                "1501007",
                "1501008",
                "1501009"
            };

        private string CurrentTalukCode
        {
            get
            {
                return Session["Talukcode"] == null
                    ? string.Empty
                    : Session["Talukcode"].ToString().Trim();
            }
        }

        private string ConnectionString
        {
            get
            {
                ConnectionStringSettings settings =
                    ConfigurationManager.ConnectionStrings["PGCCon"];

                if (settings == null ||
                    string.IsNullOrWhiteSpace(settings.ConnectionString))
                {
                    throw new ConfigurationErrorsException(
                        "PGCCon connection string is not configured.");
                }

                return settings.ConnectionString;
            }
        }

        private string ActiveTab
        {
            get
            {
                return ViewState["ActiveTab"] == null
                    ? "gp"
                    : ViewState["ActiveTab"].ToString();
            }
            set
            {
                ViewState["ActiveTab"] = value;
            }
        }

        #region Page Events

        protected void Page_Init(object sender, EventArgs e)
        {
            // Independent page-level authorization.
            // Do not rely only on the Master Page.
            if (!ValidateTpAccess())
            {
                ExpireSession();
                return;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblTalukName.Text = GetTalukName(CurrentTalukCode);

                // Default tab
                ActiveTab = "gp";

                try
                {
                    pnlError.Visible = false;

                    // Summary cards are common to both tabs.
                    LoadSummary();

                    // Load only the default active tab.
                    LoadGpPendency();

                    lblLastRefreshed.Text =
                        DateTime.Now.ToString("dd-MMM-yyyy hh:mm tt");
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Trace.TraceError(
                        "Error loading TP dashboard: " + ex);

                    ShowError(
                        "Unable to load the dashboard. Please try again. " +
                        "If the problem persists, contact the administrator.");
                }
            }
        }

        protected void Page_PreRender(object sender, EventArgs e)
        {
            ApplyActiveTab();
        }

        #endregion

        #region Authorization

        private bool ValidateTpAccess()
        {
            if (Session == null)
                return false;

            string[] requiredKeys =
            {
                "isAuthenticated",
                "loginid",
                "Statecode",
                "Distcode",
                "Talukcode",
                "Deptcode",
                "Utype",
                "AuthToken"
            };

            foreach (string key in requiredKeys)
            {
                if (Session[key] == null ||
                    string.IsNullOrWhiteSpace(Session[key].ToString()))
                {
                    return false;
                }
            }

            bool authenticated;

            try
            {
                authenticated =
                    Convert.ToBoolean(Session["isAuthenticated"]);
            }
            catch
            {
                return false;
            }

            if (!authenticated)
                return false;

            if (Session["Statecode"].ToString() != StateCode)
                return false;

            if (Session["Distcode"].ToString() != DistrictCode)
                return false;

            if (Session["Deptcode"].ToString() != DepartmentCode)
                return false;

            if (Session["Utype"].ToString() != TpUserType)
                return false;

            if (!ValidTalukCodes.Contains(CurrentTalukCode))
                return false;

            HttpCookie authCookie = Request.Cookies["AuthToken"];

            if (authCookie == null ||
                string.IsNullOrWhiteSpace(authCookie.Value))
            {
                return false;
            }

            string sessionToken = Session["AuthToken"].ToString();

            if (sessionToken.Length != 128)
                return false;

            if (!string.Equals(
                sessionToken,
                authCookie.Value,
                StringComparison.Ordinal))
            {
                return false;
            }

            return true;
        }

        private void ExpireSession()
        {
            if (Session != null)
            {
                Session.Clear();
                Session.Abandon();
            }

            HttpCookie cookie = new HttpCookie("AuthToken");
            cookie.Value = string.Empty;
            cookie.Expires = DateTime.UtcNow.AddDays(-1);
            cookie.HttpOnly = true;
            cookie.Path = Request.ApplicationPath;

            if (string.IsNullOrEmpty(cookie.Path))
                cookie.Path = "/";

            cookie.Secure = Request.IsSecureConnection;

            Response.Cookies.Add(cookie);

            Response.Redirect(
                ResolveUrl("~/SessionExpires.aspx"),
                false);

            Context.ApplicationInstance.CompleteRequest();
        }

        #endregion

        #region Dashboard Loading

        private void LoadDashboard()
        {
            try
            {
                pnlError.Visible = false;

                // 1. Load summary cards.
                LoadSummary();

                // 2. Load GP-wise pendency.
                LoadGpPendency();

                // 3. Load grievance register.
                DataTable grievances = GetGrievanceList();

                // Populate the scheme filter only during initial load.
                PopulateSchemeFilter(grievances);

                BindFilteredGrievances(grievances);

                lblLastRefreshed.Text =
                    DateTime.Now.ToString("dd-MMM-yyyy hh:mm tt");
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.TraceError("Error loading TP dashboard: " + ex);

                ShowError(
                    "Unable to load the dashboard. Please try again. " +
                    "If the problem persists, contact the administrator.");
            }
        }

        private void LoadSummary()
        {
            DataTable dt = ExecuteMonitoringProcedure(
                "TP_Monitoring_Summary");

            int total = 0;
            int pending = 0;
            int overdue = 0;
            int closed = 0;

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];

                total = GetInt(row, "TotalGrievances");
                pending = GetInt(row, "PendingGrievances");
                overdue = GetInt(row, "OverdueGrievances");
                closed = GetInt(row, "ClosedGrievances");
            }

            litTotalGrievances.Text = total.ToString("N0");
            litPendingGrievances.Text = pending.ToString("N0");
            litOverdueGrievances.Text = overdue.ToString("N0");
            litClosedGrievances.Text = closed.ToString("N0");
        }

        private void LoadGpPendency()
        {
            DataTable dt = ExecuteMonitoringProcedure(
                "TP_Monitoring_GP_Pendency");

            gvGpPendency.DataSource = dt;
            gvGpPendency.DataBind();
        }

        #endregion

        #region Database Access

        private DataTable ExecuteMonitoringProcedure(string procedureName)
        {
            DataTable dt = new DataTable();

            using (SqlConnection con =
                new SqlConnection(ConnectionString))
            using (SqlCommand cmd =
                new SqlCommand(procedureName, con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandTimeout = 60;

                AddScopeParameters(cmd);

                using (SqlDataAdapter adapter =
                    new SqlDataAdapter(cmd))
                {
                    adapter.Fill(dt);
                }
            }

            return dt;
        }

        private void AddScopeParameters(SqlCommand cmd)
        {
            // Always derive the taluka from the authenticated session.
            // Never accept it from a query string or form field.

            cmd.Parameters.Add(
                "@Scode",
                SqlDbType.VarChar,
                2).Value = StateCode;

            cmd.Parameters.Add(
                "@Dcode",
                SqlDbType.VarChar,
                4).Value = DistrictCode;

            cmd.Parameters.Add(
                "@Talukcode",
                SqlDbType.VarChar,
                7).Value = CurrentTalukCode;
        }

        private DataTable GetGrievanceList()
        {
            return ExecuteMonitoringProcedure(
                "TP_Monitoring_Grievance_List");
        }

        #endregion

        #region Scheme Filter

        private void PopulateSchemeFilter(DataTable grievances)
        {
            ddlScheme.Items.Clear();

            ddlScheme.Items.Add(
                new ListItem("All Schemes", "ALL"));

            if (!grievances.Columns.Contains("Scheme_ID") ||
                !grievances.Columns.Contains("Scheme_Name"))
            {
                return;
            }

            Dictionary<string, string> schemes =
                new Dictionary<string, string>(
                    StringComparer.OrdinalIgnoreCase);

            foreach (DataRow row in grievances.Rows)
            {
                string schemeId =
                    GetString(row, "Scheme_ID");

                string schemeName =
                    GetString(row, "Scheme_Name");

                if (string.IsNullOrWhiteSpace(schemeId) ||
                    schemeId == "0")
                {
                    continue;
                }

                if (string.IsNullOrWhiteSpace(schemeName))
                    schemeName = "Scheme " + schemeId;

                if (!schemes.ContainsKey(schemeId))
                    schemes.Add(schemeId, schemeName);
            }

            foreach (KeyValuePair<string, string> scheme in
                schemes.OrderBy(x => x.Value))
            {
                ddlScheme.Items.Add(
                    new ListItem(
                        scheme.Value,
                        scheme.Key));
            }
        }

        #endregion

        #region Grievance Filtering

        protected void FilterChanged(object sender, EventArgs e)
        {
            ActiveTab = "grievances";

            gvGrievances.PageIndex = 0;
            BindGrievanceGrid();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            ActiveTab = "grievances";

            gvGrievances.PageIndex = 0;
            BindGrievanceGrid();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            ActiveTab = "grievances";

            txtSearch.Text = string.Empty;

            if (ddlScheme.Items.Count > 0)
                ddlScheme.SelectedIndex = 0;

            ddlStatus.SelectedValue = "ALL";

            gvGrievances.PageIndex = 0;

            BindGrievanceGrid();
        }

        protected void gvGrievances_PageIndexChanging(
            object sender,
            GridViewPageEventArgs e)
        {
            ActiveTab = "grievances";

            gvGrievances.PageIndex = e.NewPageIndex;

            BindGrievanceGrid();
        }

        private void BindGrievanceGrid()
        {
            try
            {
                pnlError.Visible = false;

                DataTable dt = GetGrievanceList();

                BindFilteredGrievances(dt);
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.TraceError("Error loading TP dashboard: " + ex);

                ShowError(
                    "Unable to load the grievance list.");
            }
        }

        private void BindFilteredGrievances(DataTable source)
        {
            DataTable filtered = source.Clone();

            string searchText = txtSearch.Text.Trim();

            string selectedScheme = ddlScheme.SelectedValue;
            string selectedStatus = ddlStatus.SelectedValue;

            foreach (DataRow row in source.Rows)
            {
                // Scheme filter.
                if (selectedScheme != "ALL")
                {
                    string schemeId =
                        GetString(row, "Scheme_ID");

                    if (!string.Equals(
                        schemeId,
                        selectedScheme,
                        StringComparison.OrdinalIgnoreCase))
                    {
                        continue;
                    }
                }

                // Status filter.
                if (selectedStatus != "ALL")
                {
                    string status =
                        GetString(row, "PGC_status");

                    if (!string.Equals(
                        status,
                        selectedStatus,
                        StringComparison.OrdinalIgnoreCase))
                    {
                        continue;
                    }
                }

                // Text search.
                if (!string.IsNullOrWhiteSpace(searchText))
                {
                    bool matches =
                        ContainsValue(row, "PGC_No", searchText) ||
                        ContainsValue(row, "PGC_Name", searchText) ||
                        ContainsValue(row, "PSubject", searchText) ||
                        ContainsValue(row, "Panchayat_Name_eng", searchText) ||
                        ContainsValue(row, "Village_Name_eng", searchText) ||
                        ContainsValue(row, "Scheme_Name", searchText) ||
                        ContainsValue(row, "Issue_Name", searchText);

                    if (!matches)
                        continue;
                }

                filtered.ImportRow(row);
            }

            gvGrievances.DataSource = filtered;
            gvGrievances.DataBind();
        }

        private bool ContainsValue(
            DataRow row,
            string columnName,
            string searchText)
        {
            if (!row.Table.Columns.Contains(columnName))
                return false;

            string value = GetString(row, columnName);

            return value.IndexOf(
                searchText,
                StringComparison.OrdinalIgnoreCase) >= 0;
        }

        #endregion

        #region Grid Events

        protected void gvGrievances_RowDataBound(
            object sender,
            GridViewRowEventArgs e)
        {
            if (e.Row.RowType != DataControlRowType.DataRow)
                return;

            // Status column is the ninth column (index 8).
            string status = Convert.ToString(
                DataBinder.Eval(e.Row.DataItem, "PGC_status"));

            if (status == "P")
            {
                e.Row.Cells[8].Text = "Pending";
                e.Row.Cells[8].CssClass = "status-pending";
            }
            else if (status == "C")
            {
                e.Row.Cells[8].Text = "Closed";
                e.Row.Cells[8].CssClass = "status-closed";
            }
            else
            {
                e.Row.Cells[8].Text =
                    HttpUtility.HtmlEncode(status);

                e.Row.Cells[8].CssClass = "status-other";
            }
        }

        protected void gvGrievances_RowCommand(
            object sender,
            GridViewCommandEventArgs e)
        {
            if (e.CommandName != "ViewGrievance")
                return;

            string pgcNumber =
                Convert.ToString(e.CommandArgument);

            // Validate the grievance number before navigation.
            if (string.IsNullOrWhiteSpace(pgcNumber) ||
                !Regex.IsMatch(
                    pgcNumber,
                    @"^[A-Za-z0-9]{1,14}$"))
            {
                ShowError("Invalid grievance number.");
                return;
            }

            // The details page must independently verify that
            // this grievance belongs to the logged-in TP's taluka.
            string url = ResolveUrl(GrievanceDetailsPage) +
                "?pgc=" + HttpUtility.UrlEncode(pgcNumber);

            Response.Redirect(url, false);

            Context.ApplicationInstance.CompleteRequest();
        }

        #endregion

        #region Helper Methods

        private int GetInt(DataRow row, string columnName)
        {
            if (!row.Table.Columns.Contains(columnName) ||
                row[columnName] == DBNull.Value)
            {
                return 0;
            }

            int value;

            return int.TryParse(
                row[columnName].ToString(),
                out value)
                ? value
                : 0;
        }

        private string GetString(DataRow row, string columnName)
        {
            if (!row.Table.Columns.Contains(columnName) ||
                row[columnName] == DBNull.Value)
            {
                return string.Empty;
            }

            return row[columnName].ToString().Trim();
        }

        private string GetTalukName(string talukCode)
        {
            switch (talukCode)
            {
                case "1501001":
                    return "Badami";

                case "1501002":
                    return "Bagalkot";

                case "1501003":
                    return "Bilagi";

                case "1501004":
                    return "Hungund";

                case "1501005":
                    return "Jamkhandi";

                case "1501006":
                    return "Mudhol";

                case "1501007":
                    return "Ilakal";

                case "1501008":
                    return "Guledagudda";

                case "1501009":
                    return "Rabakavi Banahatti";

                default:
                    return "Taluka " + talukCode;
            }
        }

        private void ShowError(string message)
        {
            pnlError.Visible = true;
            lblError.Text = message;
        }

        protected void lnkGpPendency_Click(object sender, EventArgs e)
        {
            ActiveTab = "gp";

            try
            {
                pnlError.Visible = false;
                LoadGpPendency();
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.TraceError(
                    "Error loading GP pendency: " + ex);

                ShowError("Unable to load GP-wise pendency.");
            }
        }

        protected void lnkGrievanceRegister_Click(
            object sender,
            EventArgs e)
        {
            ActiveTab = "grievances";

            try
            {
                pnlError.Visible = false;
                LoadGrievanceRegister();
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.TraceError(
                    "Error loading grievance register: " + ex);

                ShowError("Unable to load the grievance register.");
            }
        }

        private void LoadGrievanceRegister()
        {
            DataTable grievances = GetGrievanceList();

            PopulateSchemeFilter(grievances);

            gvGrievances.PageIndex = 0;

            BindFilteredGrievances(grievances);
        }
        
        private void ApplyActiveTab()
        {
            bool isGpTab = ActiveTab == "gp";

            lnkGpPendency.CssClass =
                isGpTab ? "nav-link active" : "nav-link";

            lnkGrievanceRegister.CssClass =
                !isGpTab ? "nav-link active" : "nav-link";

            pnlGpPendency.CssClass =
                isGpTab ? "tab-pane fade show active" : "tab-pane fade";

            pnlGrievanceRegister.CssClass =
                !isGpTab ? "tab-pane fade show active" : "tab-pane fade";
        }

        #endregion
    }
}
