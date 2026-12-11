using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGCReports
{
    public partial class SchemeIssueWise_Rep : Page
    {
        private const string OfficerMasterPage = "~/PGCOfficers/OfficerSite.Master";
        private const string MonitoringMasterPage = "~/PGCMonitoring/MonitoringSite.Master";
        private const string PgcMasterPage = "~/PGC/PGCSite.Master";
        private const string CsrfSessionKey = "SchemeIssueWiseReport_CSRF";
        private const string AllValue = "0";

        private int CurrentUserType
        {
            get { return Convert.ToInt32(Session["Utype"]); }
        }

        protected void Page_PreInit(object sender, EventArgs e)
        {
            int userType;
            if (Session == null ||
                !int.TryParse(Convert.ToString(Session["Utype"]), out userType))
            {
                RedirectToSessionExpired();
                return;
            }

            // Login stores the Officer master for PDO/TP/ZP identities,
            // while the TP/ZP dashboards are rendered through MonitoringSite.Master.
            string expectedSessionMaster =
                userType == 3 ? PgcMasterPage :
                (userType == 2 || userType == 7 || userType == 8)
                    ? OfficerMasterPage
                    : null;

            string pageMaster =
                userType == 3 ? PgcMasterPage :
                userType == 2 ? OfficerMasterPage :
                (userType == 7 || userType == 8)
                    ? MonitoringMasterPage
                    : null;

            if (expectedSessionMaster == null ||
                pageMaster == null ||
                !string.Equals(
                    Convert.ToString(Session["MasterPage"]),
                    expectedSessionMaster,
                    StringComparison.OrdinalIgnoreCase))
            {
                RedirectToSessionExpired();
                return;
            }

            MasterPageFile = pageMaster;
        }

        protected void Page_Init(object sender, EventArgs e)
        {
            if (Session != null && !string.IsNullOrEmpty(Session.SessionID))
                ViewStateUserKey = Session.SessionID;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!ValidateReportAccess())
            {
                RedirectToSessionExpired();
                return;
            }

            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            Response.Cache.SetExpires(DateTime.UtcNow.AddYears(-1));

            if (!IsPostBack)
            {
                BindSchemeList();

                if (CurrentUserType == 3 || CurrentUserType == 8)
                {
                    BindTalukList();
                    pnlTalukFilter.Visible = true;
                }

                if (CurrentUserType == 7)
                {
                    pnlTpTalukScope.Visible = true;
                    litTpTalukScope.Text =
                        "Taluka scope: " +
                        Server.HtmlEncode(GetTalukDisplayName(
                            Convert.ToString(Session["Talukcode"])));
                }

                if (CurrentUserType == 2)
                {
                    pnlPdoScope.Visible = true;
                    litPdoScope.Text =
                        "Office scope: " +
                        Server.HtmlEncode(Convert.ToString(Session["Officename"])) +
                        ". Results are restricted to your assigned department and office.";
                }
                else
                {
                    pnlPanchayatFilter.Visible = true;
                }

                if (CurrentUserType == 3 || CurrentUserType == 8)
                {
                    pnlDistrictScope.Visible = true;
                    litDistrictScope.Text =
                        "District scope: all talukas in your authenticated district. " +
                        "Select a taluka to narrow the Gram Panchayat list.";
                }

                BindPanchayatList();
                BindIssueList();
                RestoreFiltersFromQueryString();
                AssignCsrfToken();

                if (Request.QueryString["run"] == "1")
                    LoadReportSafely();
            }
            else if (!ValidateCsrfToken())
            {
                RedirectToSessionExpired();
            }
        }

        private bool ValidateReportAccess()
        {
            if (Session["loginid"] == null ||
                Session["AuthToken"] == null ||
                Session["Statecode"] == null ||
                Session["Distcode"] == null ||
                Session["Utype"] == null ||
                Session["ParentURL"] == null ||
                !Convert.ToBoolean(Session["isAuthenticated"] ?? false))
            {
                return false;
            }

            HttpCookie authCookie = Request.Cookies["AuthToken"];
            if (authCookie == null ||
                !string.Equals(
                    Convert.ToString(Session["AuthToken"]),
                    authCookie.Value,
                    StringComparison.Ordinal))
            {
                return false;
            }

            int userType;
            if (!int.TryParse(Convert.ToString(Session["Utype"]), out userType) ||
                (userType != 2 && userType != 3 && userType != 7 && userType != 8))
            {
                return false;
            }

            if (userType == 2)
            {
                short departmentCode;
                short officeCode;
                if (!short.TryParse(Convert.ToString(Session["Deptcode"]), out departmentCode) ||
                    departmentCode <= 0 ||
                    !short.TryParse(Convert.ToString(Session["Offcode"]), out officeCode) ||
                    officeCode <= 0)
                {
                    return false;
                }
            }

            if (userType == 7)
            {
                string talukCode = Convert.ToString(Session["Talukcode"]);
                if (!IsValidTpTalukCode(talukCode))
                    return false;
            }

            if (userType == 8 &&
                Convert.ToString(Session["Talukcode"]) != "0")
            {
                return false;
            }

            string sessionHost = Convert.ToString(Session["ParentURL"]).Trim();
            if (Request.Url == null ||
                !string.Equals(sessionHost, Request.Url.Host, StringComparison.OrdinalIgnoreCase))
            {
                return false;
            }

            string configuredHosts = ConfigurationManager.AppSettings["ParentURL"];
            if (string.IsNullOrWhiteSpace(configuredHosts))
                return false;

            string[] allowedHosts = configuredHosts.Split(
                new[] { ' ', '\t', '\r', '\n', ',', ';' },
                StringSplitOptions.RemoveEmptyEntries);

            return allowedHosts.Any(host =>
                string.Equals(
                    host.Trim(),
                    sessionHost,
                    StringComparison.OrdinalIgnoreCase));
        }

        private bool IsValidTpTalukCode(string talukCode)
        {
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

        private void RedirectToSessionExpired()
        {
            Response.Redirect("~/SessionExpires.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }

        private void AssignCsrfToken()
        {
            string token = Guid.NewGuid().ToString("N");
            Session[CsrfSessionKey] = token;
            hidCSRF.Value = token;
        }

        private bool ValidateCsrfToken()
        {
            return Session[CsrfSessionKey] != null &&
                   !string.IsNullOrEmpty(hidCSRF.Value) &&
                   string.Equals(
                       Convert.ToString(Session[CsrfSessionKey]),
                       hidCSRF.Value,
                       StringComparison.Ordinal);
        }

        private string ConnectionString
        {
            get
            {
                return ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString;
            }
        }

        private void BindSchemeList()
        {
            DDL_Scheme.Items.Clear();
            DDL_Scheme.Items.Add(new ListItem("All Schemes", "0"));
            DDL_Scheme.Items.Add(new ListItem("Don't know / Not sure", "-1"));

            const string sql = @"
                SELECT Scheme_ID, Scheme_Name
                FROM dbo.Scheme_Mast
                WHERE State_Code = @Scode
                  AND District_Code = @Dcode
                  AND Is_Active = 1
                ORDER BY Display_Order, Scheme_Name;";

            using (SqlConnection con = new SqlConnection(ConnectionString))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2)
                    .Value = Convert.ToString(Session["Statecode"]);
                cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4)
                    .Value = Convert.ToString(Session["Distcode"]);

                con.Open();
                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        DDL_Scheme.Items.Add(new ListItem(
                            Convert.ToString(reader["Scheme_Name"]),
                            Convert.ToString(reader["Scheme_ID"])));
                    }
                }
            }

            DDL_Scheme.SelectedValue = AllValue;
        }

        private void BindIssueList()
        {
            int schemeId = 0;
            int.TryParse(DDL_Scheme.SelectedValue, out schemeId);

            DDL_Issue.Items.Clear();
            DDL_Issue.Items.Add(new ListItem("All Issues", "0"));

            if (schemeId == -1)
                return;

            const string sql = @"
                SELECT
                    si.Scheme_Issue_ID,
                    CASE
                        WHEN @SchemeId = 0
                            THEN sm.Scheme_Name + N' — ' + si.Issue_Name
                        ELSE si.Issue_Name
                    END AS DisplayName
                FROM dbo.Scheme_Issue_Mast AS si
                INNER JOIN dbo.Scheme_Mast AS sm
                    ON sm.Scheme_ID = si.Scheme_ID
                WHERE sm.State_Code = @Scode
                  AND sm.District_Code = @Dcode
                  AND sm.Is_Active = 1
                  AND si.Is_Active = 1
                  AND (@SchemeId = 0 OR sm.Scheme_ID = @SchemeId)
                ORDER BY sm.Display_Order, sm.Scheme_Name,
                         si.Display_Order, si.Issue_Name;";

            using (SqlConnection con = new SqlConnection(ConnectionString))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.Add("@SchemeId", SqlDbType.Int).Value = schemeId;
                cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2)
                    .Value = Convert.ToString(Session["Statecode"]);
                cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4)
                    .Value = Convert.ToString(Session["Distcode"]);

                con.Open();
                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        DDL_Issue.Items.Add(new ListItem(
                            Convert.ToString(reader["DisplayName"]),
                            Convert.ToString(reader["Scheme_Issue_ID"])));
                    }
                }
            }

            DDL_Issue.SelectedValue = AllValue;
        }

        private void BindTalukList()
        {
            DDL_Taluk.Items.Clear();
            DDL_Taluk.Items.Add(new ListItem("All Talukas", "0"));

            const string sql = @"
                SELECT Taluk_Code, Taluk_name_eng
                FROM dbo.Taluk_mast
                WHERE State_Code = @Scode
                  AND District_Code = @Dcode
                ORDER BY Taluk_name_eng;";

            using (SqlConnection con = new SqlConnection(ConnectionString))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2)
                    .Value = Convert.ToString(Session["Statecode"]);
                cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4)
                    .Value = Convert.ToString(Session["Distcode"]);

                con.Open();
                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        DDL_Taluk.Items.Add(new ListItem(
                            Convert.ToString(reader["Taluk_name_eng"]),
                            Convert.ToString(reader["Taluk_Code"])));
                    }
                }
            }

            DDL_Taluk.SelectedValue = AllValue;
        }

        private void BindPanchayatList()
        {
            DDL_Panchayat.Items.Clear();
            DDL_Panchayat.Items.Add(new ListItem("All Gram Panchayats", "0"));

            string talukCode;
            if (CurrentUserType == 7)
                talukCode = Convert.ToString(Session["Talukcode"]);
            else if (CurrentUserType == 3 || CurrentUserType == 8)
                talukCode = DDL_Taluk.SelectedValue;
            else
                return;

            const string sql = @"
                SELECT
                    p.Taluk_Code,
                    p.Panchayat_Code,
                    CASE
                        WHEN @TalukCode = '0'
                            THEN t.Taluk_name_eng + N' — ' + p.Panchayat_Name_eng
                        ELSE p.Panchayat_Name_eng
                    END AS DisplayName
                FROM dbo.panchayats AS p
                INNER JOIN dbo.Taluk_mast AS t
                    ON t.State_Code = p.State_Code
                   AND t.District_Code = p.District_Code
                   AND t.Taluk_Code = p.Taluk_Code
                WHERE p.State_Code = @Scode
                  AND p.District_Code = @Dcode
                  AND (@TalukCode = '0' OR p.Taluk_Code = @TalukCode)
                ORDER BY t.Taluk_name_eng, p.Panchayat_Name_eng;";

            using (SqlConnection con = new SqlConnection(ConnectionString))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2)
                    .Value = Convert.ToString(Session["Statecode"]);
                cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4)
                    .Value = Convert.ToString(Session["Distcode"]);
                cmd.Parameters.Add("@TalukCode", SqlDbType.VarChar, 7)
                    .Value = talukCode;

                con.Open();
                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        string key =
                            Convert.ToString(reader["Taluk_Code"]) + "|" +
                            Convert.ToString(reader["Panchayat_Code"]);

                        DDL_Panchayat.Items.Add(new ListItem(
                            Convert.ToString(reader["DisplayName"]),
                            key));
                    }
                }
            }

            DDL_Panchayat.SelectedValue = AllValue;
        }

        private string GetFilterTalukCode()
        {
            if (CurrentUserType == 7)
                return Convert.ToString(Session["Talukcode"]);

            if (CurrentUserType == 3 || CurrentUserType == 8)
                return DDL_Taluk.SelectedValue;

            return AllValue;
        }

        private string GetPanchayatKey()
        {
            if (CurrentUserType == 2 || DDL_Panchayat.SelectedItem == null)
                return AllValue;

            return DDL_Panchayat.SelectedValue;
        }

        protected void DDL_Scheme_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindIssueList();
            ClearReport();
        }

        protected void DDL_Taluk_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindPanchayatList();
            ClearReport();
        }

        protected void cmdShow_Click(object sender, EventArgs e)
        {
            LoadReportSafely();
        }

        private void LoadReportSafely()
        {
            try
            {
                int schemeId;
                int issueId;

                if (!int.TryParse(DDL_Scheme.SelectedValue, out schemeId) ||
                    schemeId < -1 ||
                    !int.TryParse(DDL_Issue.SelectedValue, out issueId) ||
                    issueId < 0)
                {
                    ShowMessage("Please select valid scheme and issue filters.");
                    return;
                }

                if (schemeId == -1 && issueId != 0)
                {
                    ShowMessage("The 'Don't know / Not sure' option does not have issue filters.");
                    return;
                }

                DataTable table = GetAggregateReport(
                    schemeId,
                    issueId,
                    GetFilterTalukCode(),
                    GetPanchayatKey());

                GridView1.DataSource = table;
                GridView1.DataBind();

                if (table.Rows.Count == 0)
                {
                    lblResultCaption.Text = "No records match the selected filters.";
                    lblTotalCount.Text = "0 grievances";
                    ShowMessage("No grievances found for the selected filters and your authorized scope.");
                    return;
                }

                long total = 0;
                foreach (DataRow row in table.Rows)
                    total += Convert.ToInt64(row["GrievanceCount"]);

                lblResultCaption.Text =
                    Server.HtmlEncode("Showing " + table.Rows.Count.ToString("N0") +
                    " Scheme / Issue combinations.");
                lblTotalCount.Text = total.ToString("N0") + " grievances";
                lblMessage.Text = "";
            }
            catch (Exception ex)
            {
                LogReportError(ex);
                ShowMessage("The report could not be loaded. Please contact the application administrator with the error reference shown in the application log.");
            }
        }

        private void RestoreFiltersFromQueryString()
        {
            int schemeId;
            string schemeText = Convert.ToString(Request.QueryString["schemeId"]);
            if (int.TryParse(schemeText, out schemeId) &&
                DDL_Scheme.Items.FindByValue(schemeId.ToString()) != null)
            {
                DDL_Scheme.SelectedValue = schemeId.ToString();
            }

            BindIssueList();

            int issueId;
            string issueText = Convert.ToString(Request.QueryString["issueId"]);
            if (int.TryParse(issueText, out issueId) &&
                DDL_Issue.Items.FindByValue(issueId.ToString()) != null)
            {
                DDL_Issue.SelectedValue = issueId.ToString();
            }

            if (CurrentUserType == 3 || CurrentUserType == 8)
            {
                string talukCode = Convert.ToString(Request.QueryString["taluk"]);
                if (!string.IsNullOrWhiteSpace(talukCode) &&
                    DDL_Taluk.Items.FindByValue(talukCode) != null)
                {
                    DDL_Taluk.SelectedValue = talukCode;
                }
            }

            BindPanchayatList();

            string panchayatKey = Convert.ToString(Request.QueryString["gp"]);
            if (!string.IsNullOrWhiteSpace(panchayatKey) &&
                DDL_Panchayat.Items.FindByValue(panchayatKey) != null)
            {
                DDL_Panchayat.SelectedValue = panchayatKey;
            }
        }

        private DataTable GetAggregateReport(
            int schemeId,
            int issueId,
            string filterTalukCode,
            string panchayatKey)
        {
            using (SqlConnection con = new SqlConnection(ConnectionString))
            using (SqlCommand cmd = new SqlCommand(
                "PGC_SchemeIssueWise_Aggregate", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                AddScopeParameters(
                    cmd, filterTalukCode, panchayatKey);

                cmd.Parameters.Add("@SchemeId", SqlDbType.Int).Value = schemeId;
                cmd.Parameters.Add("@SchemeIssueId", SqlDbType.Int).Value = issueId;

                DataTable table = new DataTable();
                using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    adapter.Fill(table);

                return table;
            }
        }

        private void AddScopeParameters(
            SqlCommand cmd,
            string filterTalukCode,
            string panchayatKey)
        {
            cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2)
                .Value = Convert.ToString(Session["Statecode"]);
            cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4)
                .Value = Convert.ToString(Session["Distcode"]);
            cmd.Parameters.Add("@UserType", SqlDbType.SmallInt)
                .Value = CurrentUserType;
            cmd.Parameters.Add("@LoginTalukCode", SqlDbType.VarChar, 7)
                .Value = Convert.ToString(Session["Talukcode"] ?? AllValue);
            cmd.Parameters.Add("@FilterTalukCode", SqlDbType.VarChar, 7)
                .Value = filterTalukCode;
            cmd.Parameters.Add("@PanchayatKey", SqlDbType.VarChar, 18)
                .Value = panchayatKey;

            short departmentCode = 0;
            short officeCode = 0;
            short.TryParse(Convert.ToString(Session["Deptcode"]), out departmentCode);
            short.TryParse(Convert.ToString(Session["Offcode"]), out officeCode);

            cmd.Parameters.Add("@DeptCode", SqlDbType.SmallInt)
                .Value = departmentCode;
            cmd.Parameters.Add("@OfficeCode", SqlDbType.SmallInt)
                .Value = officeCode;
        }

        protected void GridView1_RowDataBound(
            object sender,
            GridViewRowEventArgs e)
        {
            if (e.Row.RowType != DataControlRowType.DataRow)
                return;

            DataRowView row = e.Row.DataItem as DataRowView;
            HyperLink link = e.Row.FindControl("lnkGrievanceCount") as HyperLink;

            if (row == null || link == null)
                return;

            string schemeId = Convert.ToString(row["Scheme_ID"]);
            string issueId = Convert.ToString(row["Scheme_Issue_ID"]);
            string talukCode = GetFilterTalukCode();
            string panchayatKey = GetPanchayatKey();

            string url = ResolveUrl("~/PGCReports/SchemeIssueWise_Details.aspx") +
                "?schemeId=" + HttpUtility.UrlEncode(schemeId) +
                "&issueId=" + HttpUtility.UrlEncode(issueId) +
                "&taluk=" + HttpUtility.UrlEncode(talukCode) +
                "&gp=" + HttpUtility.UrlEncode(panchayatKey);

            link.NavigateUrl = url;
            link.ToolTip = "View " +
                Convert.ToString(row["GrievanceCount"]) +
                " matching grievance records";
        }

        private string GetTalukDisplayName(string talukCode)
        {
            const string sql = @"
                SELECT TOP (1) Taluk_name_eng
                FROM dbo.Taluk_mast
                WHERE State_Code = @Scode
                  AND District_Code = @Dcode
                  AND Taluk_Code = @Tcode;";

            using (SqlConnection con = new SqlConnection(ConnectionString))
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2)
                    .Value = Convert.ToString(Session["Statecode"]);
                cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4)
                    .Value = Convert.ToString(Session["Distcode"]);
                cmd.Parameters.Add("@Tcode", SqlDbType.VarChar, 7)
                    .Value = talukCode;

                con.Open();
                object value = cmd.ExecuteScalar();
                return value == null || value == DBNull.Value
                    ? talukCode
                    : Convert.ToString(value);
            }
        }

        private void ClearReport()
        {
            GridView1.DataSource = null;
            GridView1.DataBind();
            lblResultCaption.Text = "Apply filters and select Show Report to load the summary.";
            lblTotalCount.Text = "";
            lblMessage.Text = "";
        }

        private void ShowMessage(string message)
        {
            lblMessage.Text = Server.HtmlEncode(message);
        }

        private void LogReportError(Exception ex)
        {
            try
            {
                MyErrors errors = new MyErrors();
                string details =
                    "USER NAME: " + Convert.ToString(Session["loginid"]) +
                    " FORM NAME: SchemeIssueWise_Rep EXCEPTION DESCRIPTION: " +
                    ex.ToString();
                errors.Err_Insert(details);
            }
            catch
            {
                // Keep the report error response independent of logging availability.
            }
        }
    }
}
