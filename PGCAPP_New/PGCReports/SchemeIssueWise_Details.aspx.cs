using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGCReports
{
    public partial class SchemeIssueWise_Details : Page
    {
        private const string OfficerMasterPage = "~/PGCOfficers/OfficerSite.Master";
        private const string MonitoringMasterPage = "~/PGCMonitoring/MonitoringSite.Master";
        private const string PgcMasterPage = "~/PGC/PGCSite.Master";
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
                BindDetails();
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

            if (userType == 7 &&
                !IsValidTpTalukCode(Convert.ToString(Session["Talukcode"])))
            {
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

        private void BindDetails()
        {
            int schemeId;
            int issueId;

            if (!int.TryParse(Request.QueryString["schemeId"], out schemeId) ||
                !int.TryParse(Request.QueryString["issueId"], out issueId) ||
                schemeId == 0 ||
                schemeId < -1 ||
                issueId < 0 ||
                (schemeId == -1 && issueId != 0))
            {
                ShowMessage("The report selection is invalid. Please return to the summary and select a grievance count.");
                return;
            }

            string filterTalukCode = GetFilterTalukCode();
            string panchayatKey = GetPanchayatKey();

            try
            {
                DataTable table = GetDetailRecords(
                    schemeId, issueId, filterTalukCode, panchayatKey);

                GridView1.DataSource = table;
                GridView1.DataBind();

                if (table.Rows.Count == 0)
                {
                    lblTotalCount.Text = "0 grievances";
                    ShowMessage("No matching grievance records were found in your authorized scope.");
                    return;
                }

                DataRow first = table.Rows[0];
                litSelection.Text =
                    "<strong>Scheme:</strong> " +
                    Server.HtmlEncode(Convert.ToString(first["Scheme_Name"])) +
                    " &nbsp; | &nbsp; <strong>Issue:</strong> " +
                    Server.HtmlEncode(Convert.ToString(first["Issue_Name"]));

                if (CurrentUserType == 2)
                {
                    litLocationScope.Text =
                        "Office: " +
                        Server.HtmlEncode(Convert.ToString(Session["Officename"]));
                }
                else if (CurrentUserType == 7)
                {
                    litLocationScope.Text =
                        "Taluka: " +
                        Server.HtmlEncode(GetTalukName(filterTalukCode));
                }
                else
                {
                    litLocationScope.Text =
                        "Taluka filter: " +
                        Server.HtmlEncode(
                            filterTalukCode == "0"
                                ? "All Talukas"
                                : GetTalukName(filterTalukCode));
                }

                lblTotalCount.Text = table.Rows.Count.ToString("N0") + " grievances";
                lblMessage.Text = "";
                lnkBack.NavigateUrl = BuildBackUrl(
                    schemeId, issueId, filterTalukCode, panchayatKey);
            }
            catch (Exception ex)
            {
                LogReportError(ex);
                ShowMessage("The grievance detail list could not be loaded. Please contact the application administrator.");
            }
        }

        private string GetFilterTalukCode()
        {
            if (CurrentUserType == 2)
                return AllValue;

            if (CurrentUserType == 7)
                return Convert.ToString(Session["Talukcode"]);

            string talukCode = Convert.ToString(Request.QueryString["taluk"]);
            if (string.IsNullOrWhiteSpace(talukCode))
                return AllValue;

            return talukCode;
        }

        private string GetPanchayatKey()
        {
            if (CurrentUserType == 2)
                return AllValue;

            string key = Convert.ToString(Request.QueryString["gp"]);
            return string.IsNullOrWhiteSpace(key) ? AllValue : key;
        }

        private DataTable GetDetailRecords(
            int schemeId,
            int issueId,
            string filterTalukCode,
            string panchayatKey)
        {
            using (SqlConnection con = new SqlConnection(
                ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand(
                "PGC_SchemeIssueWise_Details", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;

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
                cmd.Parameters.Add("@SchemeId", SqlDbType.Int)
                    .Value = schemeId;
                cmd.Parameters.Add("@SchemeIssueId", SqlDbType.Int)
                    .Value = issueId;

                short departmentCode = 0;
                short officeCode = 0;
                short.TryParse(Convert.ToString(Session["Deptcode"]), out departmentCode);
                short.TryParse(Convert.ToString(Session["Offcode"]), out officeCode);

                cmd.Parameters.Add("@DeptCode", SqlDbType.SmallInt)
                    .Value = departmentCode;
                cmd.Parameters.Add("@OfficeCode", SqlDbType.SmallInt)
                    .Value = officeCode;

                DataTable table = new DataTable();
                using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                    adapter.Fill(table);

                return table;
            }
        }

        private string GetTalukName(string talukCode)
        {
            const string sql = @"
                SELECT TOP (1) Taluk_name_eng
                FROM dbo.Taluk_mast
                WHERE State_Code = @Scode
                  AND District_Code = @Dcode
                  AND Taluk_Code = @Tcode;";

            using (SqlConnection con = new SqlConnection(
                ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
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

        private string BuildBackUrl(
            int schemeId,
            int issueId,
            string filterTalukCode,
            string panchayatKey)
        {
            return ResolveUrl("~/PGCReports/SchemeIssueWise_Rep.aspx") +
                "?schemeId=" + HttpUtility.UrlEncode(schemeId.ToString()) +
                "&issueId=" + HttpUtility.UrlEncode(issueId.ToString()) +
                "&taluk=" + HttpUtility.UrlEncode(filterTalukCode) +
                "&gp=" + HttpUtility.UrlEncode(panchayatKey) +
                "&run=1";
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
                    " FORM NAME: SchemeIssueWise_Details EXCEPTION DESCRIPTION: " +
                    ex.ToString();
                errors.Err_Insert(details);
            }
            catch
            {
                // Keep the page response independent of logging availability.
            }
        }
    }
}
