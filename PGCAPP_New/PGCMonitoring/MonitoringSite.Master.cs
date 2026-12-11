using System;
using System.Collections.Generic;
using System.Configuration;
using System.Web;
using System.Web.UI;

namespace PGCAPP_New.PGCMonitoring
{
    public partial class MonitoringSite : MasterPage
    {
        private const string StateCode = "15";
        private const string DistrictCode = "1501";
        private const string DepartmentCode = "4";

        private const string TpUserType = "7";
        private const string ZpUserType = "8";

        private const string TpDashboard = "~/PGCTP/TPMainPage.aspx";
        private const string TpActionPage = "~/PGCMonitoring/PGCAction_Details.aspx";
        private const string ZpDashboard = "~/PGCZP/ZPMainPage.aspx";

        private const string GrievanceDetailsPage =
            "~/PGCMonitoring/GrievanceDetails.aspx";

        private const string DepartmentWiseReportPage =
            "~/PGCMonitoring/DeptWise_Rep.aspx";

        private const string OfficeWiseReportPage =
            "~/PGCMonitoring/OfficeWise_Rep.aspx";

        private const string OverdueReportPage =
            "~/PGCMonitoring/Overdue_Rep.aspx";

        private const string SchemeIssueWiseReportPage =
            "~/PGCReports/SchemeIssueWise_Rep.aspx";

        private const string SchemeIssueWiseDetailsPage =
            "~/PGCReports/SchemeIssueWise_Details.aspx";

        private const string ChangePasswordPage =
            "~/PGCStateAdm/Password_Change.aspx";

        private static readonly HashSet<string> ValidTalukCodes =
            new HashSet<string>(StringComparer.Ordinal)
            {
                "1501001", // Badami
                "1501002", // Bagalkot
                "1501003", // Bilagi
                "1501004", // Hungund
                "1501005", // Jamkhandi
                "1501006", // Mudhol
                "1501007", // Ilakal
                "1501008", // Guledagudda
                "1501009"  // Rabakavi Banahatti
            };

        private bool _isMonitoringUser;
        private string _userType;

        protected void Page_Init(object sender, EventArgs e)
        {
            // Prevent a previously authenticated user's ViewState
            // from being reused in another session.
            if (Session != null && !string.IsNullOrEmpty(Session.SessionID))
            {
                Page.ViewStateUserKey = Session.SessionID;
            }

            // Prevent caching of authenticated monitoring pages.
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            Response.Cache.SetExpires(DateTime.UtcNow.AddYears(-1));

            // Validate the user on every request, including postbacks.
            if (!ValidateMonitoringAccess())
            {
                ExpireSession();
                return;
            }

            _userType = GetSessionValue("Utype");

            // Restrict access to the appropriate dashboard and
            // the shared read-only grievance details page.
            if (!IsPageAllowedForRole())
            {
                RedirectToRoleDashboard();
                return;
            }

            _isMonitoringUser = true;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!_isMonitoringUser)
                return;

            LoadUserDetails();
        }

        #region Authentication and Authorization

        private bool ValidateMonitoringAccess()
        {
            // 1. Check mandatory session values.
            string[] requiredSessionKeys =
            {
                "isAuthenticated",
                "Statecode",
                "Distcode",
                "Talukcode",
                "Deptcode",
                "Offcode",
                "loginid",
                "Utype",
                "AuthToken",
                "ParentURL"
            };

            foreach (string key in requiredSessionKeys)
            {
                if (Session[key] == null ||
                    string.IsNullOrWhiteSpace(Session[key].ToString()))
                {
                    return false;
                }
            }

            // 2. Check authentication flag.
            bool isAuthenticated = false;

            try
            {
                isAuthenticated =
                    Convert.ToBoolean(Session["isAuthenticated"]);
            }
            catch
            {
                return false;
            }

            if (!isAuthenticated)
                return false;

            // 3. Validate authentication cookie against session token.
            HttpCookie authCookie = Request.Cookies["AuthToken"];

            if (authCookie == null ||
                string.IsNullOrWhiteSpace(authCookie.Value))
            {
                return false;
            }

            string sessionToken = GetSessionValue("AuthToken");

            if (!string.Equals(
                    sessionToken,
                    authCookie.Value,
                    StringComparison.Ordinal))
            {
                return false;
            }

            // Existing Login.aspx.cs generates a SHA512 hex token.
            if (sessionToken.Length != 128)
                return false;

            // 4. Validate the host using the existing ParentURL setting.
            if (!ValidateParentUrl())
                return false;

            // 5. Validate State and District.
            if (GetSessionValue("Statecode") != StateCode)
                return false;

            if (GetSessionValue("Distcode") != DistrictCode)
                return false;

            // 6. Only Department 4 (Zilla Panchayat) is allowed.
            if (GetSessionValue("Deptcode") != DepartmentCode)
                return false;

            // 7. Validate user type and taluka assignment.
            string userType = GetSessionValue("Utype");
            string talukCode = GetSessionValue("Talukcode");

            if (userType == TpUserType)
            {
                // TP Monitoring Officer:
                // Must be assigned to one of the nine operational talukas.
                if (!ValidTalukCodes.Contains(talukCode))
                    return false;
            }
            else if (userType == ZpUserType)
            {
                // ZP Monitoring Officer:
                // District-level account must have Taluk_Code = 0.
                if (talukCode != "0")
                    return false;
            }
            else
            {
                // Reject every other user type.
                return false;
            }

            return true;
        }

        private bool ValidateParentUrl()
        {
            string sessionHost = GetSessionValue("ParentURL");

            if (string.IsNullOrWhiteSpace(sessionHost) ||
                Request.Url == null)
            {
                return false;
            }

            string currentHost = Request.Url.Host;

            // The host captured during login must match the current host.
            if (!string.Equals(
                    sessionHost,
                    currentHost,
                    StringComparison.OrdinalIgnoreCase))
            {
                return false;
            }

            // Use the existing ParentURL application setting.
            string configuredHosts =
                ConfigurationManager.AppSettings["ParentURL"];

            if (string.IsNullOrWhiteSpace(configuredHosts))
                return false;

            // The existing setting contains whitespace-separated hosts.
            string[] allowedHosts = configuredHosts.Split(
                new[] { ' ', '\t', '\r', '\n', ',', ';' },
                StringSplitOptions.RemoveEmptyEntries);

            foreach (string host in allowedHosts)
            {
                if (string.Equals(
                        host.Trim(),
                        currentHost,
                        StringComparison.OrdinalIgnoreCase))
                {
                    return true;
                }
            }

            return false;
        }

        private bool IsPageAllowedForRole()
        {
            string currentPage =
                Request.AppRelativeCurrentExecutionFilePath;

            if (string.IsNullOrWhiteSpace(currentPage))
                return false;

            // Both TP and ZP users can access the shared details page.
            // The details page must independently enforce data scope.
            if (string.Equals(
                    currentPage,
                    GrievanceDetailsPage,
                    StringComparison.OrdinalIgnoreCase))
            {
                return true;
            }

            // Both TP and ZP monitoring officers can open the department report.
            // The report page independently verifies Utype 7/8 as well.
            if (string.Equals(
                    currentPage,
                    DepartmentWiseReportPage,
                    StringComparison.OrdinalIgnoreCase))
            {
                return true;
            }

            // Both TP and ZP monitoring officers can open the office report.
            // The report page and SQL procedures independently enforce geographic scope.
            if (string.Equals(
                    currentPage,
                    OfficeWiseReportPage,
                    StringComparison.OrdinalIgnoreCase))
            {
                return true;
            }

            // Both TP and ZP monitoring officers can open the overdue report.
            // The page and stored procedure independently enforce geographic scope.
            if (string.Equals(
                    currentPage,
                    OverdueReportPage,
                    StringComparison.OrdinalIgnoreCase))
            {
                return true;
            }

            // Both TP and ZP monitoring officers can open the Scheme and Issue
            // summary and its drill-down page. Each report independently
            // validates the authenticated geographic scope.
            if (string.Equals(
                    currentPage,
                    SchemeIssueWiseReportPage,
                    StringComparison.OrdinalIgnoreCase) ||
                string.Equals(
                    currentPage,
                    SchemeIssueWiseDetailsPage,
                    StringComparison.OrdinalIgnoreCase))
            {
                return true;
            }

            // Only TP users may open the action-taking page.
            if (string.Equals(
                    currentPage,
                    TpActionPage,
                    StringComparison.OrdinalIgnoreCase))
            {
                return _userType == TpUserType;
            }

            // TP users can access only the TP dashboard.
            if (_userType == TpUserType)
            {
                return string.Equals(
                    currentPage,
                    TpDashboard,
                    StringComparison.OrdinalIgnoreCase);
            }

            // ZP users can access only the ZP dashboard.
            if (_userType == ZpUserType)
            {
                return string.Equals(
                    currentPage,
                    ZpDashboard,
                    StringComparison.OrdinalIgnoreCase);
            }

            return false;
        }

        #endregion

        #region User Interface

        private void LoadUserDetails()
        {
            string userType = GetSessionValue("Utype");

            // Action taking is available only to TP monitoring logins.
            lnkActionTaken.Visible = userType == TpUserType;
            if (lnkActionTaken.Visible)
                lnkActionTaken.NavigateUrl = ResolveUrl(TpActionPage);
            lnkActionTaken.Text = "Take Action";

            // Display login ID.
            litLoginId.Text = "Login ID: " + GetSessionValue("loginid");

            // Display office name.
            litOffice.Text = "Office: " + GetSessionValue("Officename");

            if (userType == TpUserType)
            {
                litRole.Text = "Department: " + GetSessionValue("Deptname");

                lnkDashboard.NavigateUrl = ResolveUrl(TpDashboard);
                lnkDashboard.Text = "TP Dashboard";
            }
            else if (userType == ZpUserType)
            {
                litRole.Text = "Department: " + GetSessionValue("Deptname");

                lnkDashboard.NavigateUrl = ResolveUrl(ZpDashboard);
                lnkDashboard.Text = "ZP Dashboard";
            }

            // Password change page uses its own existing master page.
            lnkChangePassword.NavigateUrl =
                ResolveUrl(ChangePasswordPage);
        }

        #endregion

        #region Navigation

        private void RedirectToRoleDashboard()
        {
            string dashboardUrl;

            if (_userType == TpUserType)
            {
                dashboardUrl = TpDashboard;
            }
            else if (_userType == ZpUserType)
            {
                dashboardUrl = ZpDashboard;
            }
            else
            {
                ExpireSession();
                return;
            }

            Response.Redirect(
                ResolveUrl(dashboardUrl),
                false);

            Context.ApplicationInstance.CompleteRequest();
        }

        private void ExpireSession()
        {
            // Clear session information.
            if (Session != null)
            {
                Session.Clear();
                Session.Abandon();
            }

            // Expire the authentication cookie.
            HttpCookie authCookie = new HttpCookie("AuthToken");
            authCookie.Value = string.Empty;
            authCookie.Expires = DateTime.UtcNow.AddDays(-1);
            authCookie.HttpOnly = true;
            authCookie.Path = Request.ApplicationPath;

            if (string.IsNullOrEmpty(authCookie.Path))
                authCookie.Path = "/";

            authCookie.Secure = Request.IsSecureConnection;

            Response.Cookies.Add(authCookie);

            Response.Redirect(
                ResolveUrl("~/SessionExpires.aspx"),
                false);

            Context.ApplicationInstance.CompleteRequest();
        }

        #endregion

        #region Helper Methods

        private string GetSessionValue(string key)
        {
            if (Session == null || Session[key] == null)
                return string.Empty;

            return Session[key].ToString().Trim();
        }

        #endregion
    }
}