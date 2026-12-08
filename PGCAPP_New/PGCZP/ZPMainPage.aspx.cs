
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGCZP
{
    public partial class ZPMainPage : Page
    {
        private const string StateCode = "15";
        private const string DistrictCode = "1501";
        private const string DepartmentCode = "4";
        private const string ZpUserType = "8";

        private const string GrievanceDetailsPage =
            "~/PGCMonitoring/GrievanceDetails.aspx";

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

        protected void Page_Init(object sender, EventArgs e)
        {
            if (!ValidateZpAccess())
            {
                ExpireSession();
                return;
            }
        }

        private string ActiveTab
        {
            get
            {
                return ViewState["ActiveTab"] == null
                    ? "taluk"
                    : ViewState["ActiveTab"].ToString();
            }
            set
            {
                ViewState["ActiveTab"] = value;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ActiveTab = "taluk";

                try
                {
                    pnlError.Visible = false;

                    // Summary cards are common to all dashboard tabs.
                    DataTable summary = LoadSummaryCards();

                    // Load only the default active tab.
                    LoadTalukSummary(summary);

                    lblLastRefreshed.Text =
                        DateTime.Now.ToString("dd-MMM-yyyy hh:mm tt");
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Trace.TraceError(
                        "Error initializing ZP dashboard: " + ex);

                    ShowError("Unable to load the dashboard. Please try again.");
                }
            }
        }

        protected void Page_PreRender(object sender, EventArgs e)
        {
            ApplyActiveTab();
        }

        #region Authorization

        private bool ValidateZpAccess()
        {
            if (Session == null)
                return false;

            string[] requiredKeys =
            {
                "isAuthenticated", "loginid", "Statecode",
                "Distcode", "Talukcode", "Deptcode",
                "Utype", "AuthToken"
            };

            foreach (string key in requiredKeys)
            {
                if (Session[key] == null ||
                    string.IsNullOrWhiteSpace(Session[key].ToString()))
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

            if (!authenticated ||
                Convert.ToString(Session["Statecode"]).Trim() != StateCode ||
                Convert.ToString(Session["Distcode"]).Trim() != DistrictCode ||
                Convert.ToString(Session["Deptcode"]).Trim() != DepartmentCode ||
                Convert.ToString(Session["Utype"]).Trim() != ZpUserType ||
                Convert.ToString(Session["Talukcode"]).Trim() != "0")
            {
                return false;
            }

            HttpCookie cookie = Request.Cookies["AuthToken"];

            if (cookie == null || string.IsNullOrWhiteSpace(cookie.Value))
                return false;

            string sessionToken = Convert.ToString(Session["AuthToken"]).Trim();

            return sessionToken.Length == 128 &&
                string.Equals(sessionToken, cookie.Value,
                    StringComparison.Ordinal);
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

            Response.Redirect(ResolveUrl("~/SessionExpires.aspx"), false);
            Context.ApplicationInstance.CompleteRequest();
        }

        #endregion

        #region Dashboard Loading

        private DataTable LoadSummaryCards()
        {
            DataTable summary =
                ExecuteDistrictProcedure("ZP_Monitoring_Summary");

            BindSummaryCards(summary);
            return summary;
        }

        private void LoadTalukSummary()
        {
            DataTable summary =
                ExecuteDistrictProcedure("ZP_Monitoring_Summary");

            LoadTalukSummary(summary);
        }

        private void LoadTalukSummary(DataTable summary)
        {
            DataTable talukMaster = GetTalukMaster();

            AddTalukNames(summary, talukMaster);

            gvTalukSummary.DataSource = summary;
            gvTalukSummary.DataBind();
        }

        private void LoadGpPendency()
        {
            if (ddlGpTaluk.Items.Count == 0)
                PopulateGpTalukFilter();

            DataTable talukMaster = GetTalukMaster();

            DataTable gpPendency =
                ExecuteDistrictProcedure("ZP_Monitoring_GP_Pendency");

            AddTalukNames(gpPendency, talukMaster);

            BindFilteredGpPendency(gpPendency);
        }

        private void PopulateGpTalukFilter()
        {
            DataTable taluks = GetTalukMaster();

            ddlGpTaluk.Items.Clear();
            ddlGpTaluk.Items.Add(new ListItem("All Talukas", "ALL"));

            foreach (DataRow row in taluks.Rows)
            {
                string code = GetString(row, "Taluk_Code");
                string name = GetString(row, "Taluk_name_eng");

                if (!string.IsNullOrWhiteSpace(code))
                    ddlGpTaluk.Items.Add(new ListItem(name, code));
            }
        }

        private void BindFilteredGpPendency(DataTable source)
        {
            DataTable filtered = source.Clone();
            string selectedTaluk = ddlGpTaluk.SelectedValue;

            foreach (DataRow row in source.Rows)
            {
                if (selectedTaluk != "ALL" &&
                    GetString(row, "Taluk_Code") != selectedTaluk)
                    continue;

                filtered.ImportRow(row);
            }

            gvGpPendency.DataSource = filtered;
            gvGpPendency.DataBind();
        }

        protected void GpTalukFilterChanged(object sender, EventArgs e)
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
                    "Error filtering ZP GP pendency by taluka: " + ex);

                ShowError("Unable to filter GP-wise pendency.");
            }
        }

        private void LoadGrievanceRegister()
        {
            // Populate dropdowns only on the first visit.
            // Their ViewState values are retained when switching tabs.
            if (ddlTaluk.Items.Count == 0)
                PopulateTalukFilter();

            DataTable grievances = GetGrievanceList();

            if (ddlScheme.Items.Count == 0)
                PopulateSchemeFilter(grievances);

            gvGrievances.PageIndex = 0;
            BindFilteredGrievances(grievances);
        }

        private void BindSummaryCards(DataTable summary)
        {
            int total = 0;
            int pending = 0;
            int overdue = 0;
            int closed = 0;

            foreach (DataRow row in summary.Rows)
            {
                total += GetInt(row, "TotalGrievances");
                pending += GetInt(row, "PendingGrievances");
                overdue += GetInt(row, "OverdueGrievances");
                closed += GetInt(row, "ClosedGrievances");
            }

            litTotalGrievances.Text = total.ToString("N0");
            litPendingGrievances.Text = pending.ToString("N0");
            litOverdueGrievances.Text = overdue.ToString("N0");
            litClosedGrievances.Text = closed.ToString("N0");
        }

        #endregion

        #region Database

        private DataTable ExecuteDistrictProcedure(string procedureName)
        {
            DataTable dt = new DataTable();

            using (SqlConnection con = new SqlConnection(ConnectionString))
            using (SqlCommand cmd = new SqlCommand(procedureName, con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.CommandTimeout = 60;

                cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2).Value =
                    StateCode;

                cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4).Value =
                    DistrictCode;

                using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    adapter.Fill(dt);
            }

            return dt;
        }

        private DataTable GetGrievanceList()
        {
            return ExecuteDistrictProcedure("ZP_Monitoring_Grievance_List");
        }

        private DataTable GetTalukMaster()
        {
            const string sql = @"
                SELECT Taluk_Code, Taluk_name_eng
                FROM dbo.Taluk_mast
                WHERE State_Code = @Scode
                  AND District_Code = @Dcode
                  AND Taluk_Code IN
                  ('1501001','1501002','1501003','1501004','1501005',
                   '1501006','1501007','1501008','1501009')
                ORDER BY Taluk_name_eng;";

            DataTable dt = new DataTable();

            using (SqlConnection con = new SqlConnection(ConnectionString))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2).Value =
                    StateCode;

                cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4).Value =
                    DistrictCode;

                using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    adapter.Fill(dt);
            }

            return dt;
        }

        private void PopulateTalukFilter()
        {
            DataTable taluks = GetTalukMaster();

            ddlTaluk.Items.Clear();
            ddlTaluk.Items.Add(new ListItem("All Talukas", "ALL"));

            foreach (DataRow row in taluks.Rows)
            {
                string code = GetString(row, "Taluk_Code");
                string name = GetString(row, "Taluk_name_eng");

                if (!string.IsNullOrWhiteSpace(code))
                    ddlTaluk.Items.Add(new ListItem(name, code));
            }
        }

        private void AddTalukNames(DataTable data, DataTable talukMaster)
        {
            if (!data.Columns.Contains("Taluk_name_eng"))
                data.Columns.Add("Taluk_name_eng", typeof(string));

            Dictionary<string, string> names =
                new Dictionary<string, string>(
                    StringComparer.OrdinalIgnoreCase);

            foreach (DataRow row in talukMaster.Rows)
            {
                string code = GetString(row, "Taluk_Code");
                string name = GetString(row, "Taluk_name_eng");

                if (!string.IsNullOrWhiteSpace(code) && !names.ContainsKey(code))
                    names.Add(code, name);
            }

            foreach (DataRow row in data.Rows)
            {
                if (!string.IsNullOrWhiteSpace(
                    GetString(row, "Taluk_name_eng")))
                    continue;

                string code = GetString(row, "Taluk_Code");
                string name;

                if (names.TryGetValue(code, out name))
                    row["Taluk_name_eng"] = name;
                else if (string.IsNullOrWhiteSpace(code) || code == "0")
                    row["Taluk_name_eng"] = "Unmapped";
                else
                    row["Taluk_name_eng"] = "Taluka " + code;
            }
        }

        #endregion

        #region Filters

        private void PopulateSchemeFilter(DataTable grievances)
        {
            ddlScheme.Items.Clear();
            ddlScheme.Items.Add(new ListItem("All Schemes", "ALL"));

            if (!grievances.Columns.Contains("Scheme_ID") ||
                !grievances.Columns.Contains("Scheme_Name"))
                return;

            Dictionary<string, string> schemes =
                new Dictionary<string, string>(
                    StringComparer.OrdinalIgnoreCase);

            foreach (DataRow row in grievances.Rows)
            {
                string id = GetString(row, "Scheme_ID");
                string name = GetString(row, "Scheme_Name");

                if (string.IsNullOrWhiteSpace(id) || id == "0")
                    continue;

                if (string.IsNullOrWhiteSpace(name))
                    name = "Scheme " + id;

                if (!schemes.ContainsKey(id))
                    schemes.Add(id, name);
            }

            foreach (KeyValuePair<string, string> item in schemes)
                ddlScheme.Items.Add(new ListItem(item.Value, item.Key));
        }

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

            if (ddlTaluk.Items.Count > 0)
                ddlTaluk.SelectedIndex = 0;

            if (ddlScheme.Items.Count > 0)
                ddlScheme.SelectedIndex = 0;

            ddlStatus.SelectedValue = "ALL";

            gvGrievances.PageIndex = 0;
            BindGrievanceGrid();
        }

        protected void gvGrievances_PageIndexChanging(
            object sender, GridViewPageEventArgs e)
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
                BindFilteredGrievances(GetGrievanceList());
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.TraceError(
                    "Error loading ZP grievance list: " + ex);

                ShowError("Unable to load the grievance list.");
            }
        }

        private void BindFilteredGrievances(DataTable source)
        {
            DataTable filtered = source.Clone();

            string search = txtSearch.Text.Trim();
            string taluk = ddlTaluk.SelectedValue;
            string scheme = ddlScheme.SelectedValue;
            string status = ddlStatus.SelectedValue;

            foreach (DataRow row in source.Rows)
            {
                if (taluk != "ALL" &&
                    GetString(row, "Taluk_Code") != taluk)
                    continue;

                if (scheme != "ALL" &&
                    GetString(row, "Scheme_ID") != scheme)
                    continue;

                if (status != "ALL" &&
                    GetString(row, "PGC_status") != status)
                    continue;

                if (!string.IsNullOrWhiteSpace(search))
                {
                    bool matches =
                        ContainsValue(row, "PGC_No", search) ||
                        ContainsValue(row, "PGC_Name", search) ||
                        ContainsValue(row, "PSubject", search) ||
                        ContainsValue(row, "Taluk_name_eng", search) ||
                        ContainsValue(row, "Panchayat_Name_eng", search) ||
                        ContainsValue(row, "Village_Name_eng", search) ||
                        ContainsValue(row, "Scheme_Name", search) ||
                        ContainsValue(row, "Issue_Name", search);

                    if (!matches)
                        continue;
                }

                filtered.ImportRow(row);
            }

            gvGrievances.DataSource = filtered;
            gvGrievances.DataBind();
        }

        private bool ContainsValue(
            DataRow row, string column, string search)
        {
            if (!row.Table.Columns.Contains(column))
                return false;

            return GetString(row, column).IndexOf(
                search, StringComparison.OrdinalIgnoreCase) >= 0;
        }

        #endregion

        #region Grid events

        protected void gvGrievances_RowDataBound(
            object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType != DataControlRowType.DataRow)
                return;

            Label lbl = e.Row.FindControl("lblStatus") as Label;
            if (lbl == null)
                return;

            string status = Convert.ToString(
                DataBinder.Eval(e.Row.DataItem, "PGC_status"));

            if (status == "P")
            {
                lbl.Text = "Pending";
                lbl.CssClass = "status-pending";
            }
            else if (status == "C")
            {
                lbl.Text = "Closed";
                lbl.CssClass = "status-closed";
            }
            else
            {
                lbl.Text = HttpUtility.HtmlEncode(status);
                lbl.CssClass = "status-other";
            }
        }

        protected void gvGrievances_RowCommand(
            object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName != "ViewGrievance")
                return;

            string pgcNo = Convert.ToString(e.CommandArgument);

            if (string.IsNullOrWhiteSpace(pgcNo) ||
                !Regex.IsMatch(pgcNo, @"^[A-Za-z0-9]{1,14}$"))
            {
                ShowError("Invalid grievance number.");
                return;
            }

            string url = ResolveUrl(GrievanceDetailsPage) +
                "?pgc=" + HttpUtility.UrlEncode(pgcNo);

            Response.Redirect(url, false);
            Context.ApplicationInstance.CompleteRequest();
        }

        #endregion

        #region Helpers

        private int GetInt(DataRow row, string column)
        {
            if (!row.Table.Columns.Contains(column) ||
                row[column] == DBNull.Value)
                return 0;

            int value;
            return int.TryParse(row[column].ToString(), out value)
                ? value : 0;
        }

        private string GetString(DataRow row, string column)
        {
            if (!row.Table.Columns.Contains(column) ||
                row[column] == DBNull.Value)
                return string.Empty;

            return row[column].ToString().Trim();
        }

        private void ShowError(string message)
        {
            pnlError.Visible = true;
            lblError.Text = message;
        }

        #endregion

        #region Tab Events

        protected void lnkTalukSummary_Click(object sender, EventArgs e)
        {
            ActiveTab = "taluk";

            try
            {
                pnlError.Visible = false;
                LoadTalukSummary();
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.TraceError(
                    "Error loading ZP taluka summary: " + ex);

                ShowError("Unable to load the taluka-wise summary.");
            }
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
                    "Error loading ZP GP pendency: " + ex);

                ShowError("Unable to load GP-wise pendency.");
            }
        }

        protected void lnkGrievanceRegister_Click(
            object sender, EventArgs e)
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
                    "Error loading ZP grievance register: " + ex);

                ShowError("Unable to load the grievance register.");
            }
        }

        private void ApplyActiveTab()
        {
            bool isTalukTab = ActiveTab == "taluk";
            bool isGpTab = ActiveTab == "gp";
            bool isGrievanceTab = ActiveTab == "grievances";

            lnkTalukSummary.CssClass =
                isTalukTab ? "nav-link active" : "nav-link";

            lnkGpPendency.CssClass =
                isGpTab ? "nav-link active" : "nav-link";

            lnkGrievanceRegister.CssClass =
                isGrievanceTab ? "nav-link active" : "nav-link";

            pnlTalukSummary.CssClass =
                isTalukTab ? "tab-pane fade show active" : "tab-pane fade";

            pnlGpPendency.CssClass =
                isGpTab ? "tab-pane fade show active" : "tab-pane fade";

            pnlGrievanceRegister.CssClass =
                isGrievanceTab ? "tab-pane fade show active" : "tab-pane fade";
        }

        #endregion
    }
}
