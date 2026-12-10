
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Diagnostics;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;

namespace PGCAPP_New.PGCMonitoring
{
    public partial class GrievanceDetails : Page
    {
        private const string StateCode = "15";
        private const string DistrictCode = "1501";
        private const string DepartmentCode = "4";
        private const string TpUserType = "7";
        private const string ZpUserType = "8";

        private static readonly HashSet<string> ValidTalukas =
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

        private string CurrentUserType
        {
            get { return Convert.ToString(Session["Utype"]); }
        }

        private string CurrentTalukCode
        {
            get { return Convert.ToString(Session["Talukcode"]); }
        }

        protected void Page_Init(object sender, EventArgs e)
        {
            if (!ValidateMonitoringUser())
            {
                RedirectToSessionExpired();
                return;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            lnkBack.NavigateUrl = CurrentUserType == TpUserType
                ? "~/PGCTP/TPMainPage.aspx"
                : "~/PGCZP/ZPMainPage.aspx";

            if (!IsPostBack)
            {
                LoadGrievance();
            }
        }

        private bool ValidateMonitoringUser()
        {
            if (Session["loginid"] == null ||
                Session["AuthToken"] == null ||
                Session["Statecode"] == null ||
                Session["Distcode"] == null ||
                Session["Deptcode"] == null ||
                Session["Talukcode"] == null ||
                Request.Cookies["AuthToken"] == null)
            {
                return false;
            }

            string sessionToken = Convert.ToString(Session["AuthToken"]);
            string cookieToken = Request.Cookies["AuthToken"].Value;

            if (string.IsNullOrWhiteSpace(sessionToken) ||
                !string.Equals(sessionToken, cookieToken, StringComparison.Ordinal))
            {
                return false;
            }

            if (Convert.ToString(Session["Statecode"]) != StateCode ||
                Convert.ToString(Session["Distcode"]) != DistrictCode ||
                Convert.ToString(Session["Deptcode"]) != DepartmentCode)
            {
                return false;
            }

            if (CurrentUserType == TpUserType)
            {
                return ValidTalukas.Contains(CurrentTalukCode);
            }

            if (CurrentUserType == ZpUserType)
            {
                return CurrentTalukCode == "0";
            }

            return false;
        }

        private void RedirectToSessionExpired()
        {
            Session.Clear();
            Session.Abandon();

            Response.Redirect("~/SessionExpires.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }

        private void LoadGrievance()
        {
            string pgcNo = Request.QueryString["pgc"];

            if (string.IsNullOrWhiteSpace(pgcNo) ||
                pgcNo.Length != 14 ||
                !Regex.IsMatch(pgcNo, @"^[A-Za-z0-9]{14}$"))
            {
                ShowMessage("Invalid grievance number.");
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(
                    ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    DataTable grievanceTable = GetGrievance(con, pgcNo);

                    if (grievanceTable.Rows.Count == 0)
                    {
                        // Do not reveal whether a grievance exists in another taluka.
                        ShowMessage("The grievance was not found or you are not authorised to view it.");
                        return;
                    }

                    DataRow grievance = grievanceTable.Rows[0];

                    BindGrievanceDetails(grievance);

                    DataTable actionTable = GetActionHistory(con, pgcNo);

                    pnlNoActions.Visible = actionTable.Rows.Count == 0;

                    rptActionHistory.DataSource = actionTable;
                    rptActionHistory.DataBind();

                    pnlDetails.Visible = true;
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.TraceError(
                    "Error loading monitoring grievance details. PGC No: {0}. User: {1}. Error: {2}",
                    pgcNo,
                    Convert.ToString(Session["loginid"]),
                    ex);

                ShowMessage("Unable to load grievance details at this time. Please try again later.");
            }
        }

        private DataTable GetGrievance(SqlConnection con, string pgcNo)
        {
            const string sql = @"
                SELECT
                    a.PGC_No,
                    a.Inward_no,
                    a.PGC_Name,
                    a.PGC_Date,
                    a.PSubject,
                    a.ApplTele,
                    a.Taluk_code,
                    ISNULL(t.Taluk_name_eng, 'Not Available') AS Taluk_Name,
                    a.Panchayat_Code,
                    ISNULL(p.Panchayat_Name_eng, 'Not Available') AS Panchayat_Name,
                    a.Village_code,
                    ISNULL(v.Village_Name_eng, 'Not Available') AS Village_Name,
                    a.Scheme_ID,
                    ISNULL(sm.Scheme_Name, 'Not Available') AS Scheme_Name,
                    a.Scheme_Issue_ID,
                    ISNULL(si.Issue_Name, 'Not Available') AS Issue_Name,
                    a.priorty_code,
                    ISNULL(pm.priorty_name_eng, 'Not Assigned') AS Priority_Name,
                    a.TimeBound_Indays,
                    a.PGC_status,
                    a.Closed_Date
                FROM dbo.pgc_Details a
                LEFT JOIN dbo.Taluk_mast t
                    ON t.State_Code = a.State_Code
                    AND t.District_Code = a.District_Code
                    AND t.Taluk_Code = a.Taluk_code
                LEFT JOIN dbo.panchayats p
                    ON p.State_Code = a.State_Code
                    AND p.District_Code = a.District_Code
                    AND p.Taluk_Code = a.Taluk_code
                    AND p.Panchayat_Code = a.Panchayat_Code
                LEFT JOIN dbo.panvillages v
                    ON v.State_Code = a.State_Code
                    AND v.District_Code = a.District_Code
                    AND v.Taluk_Code = a.Taluk_code
                    AND v.Panchayat_Code = a.Panchayat_Code
                    AND v.Village_Code = a.village_code
                LEFT JOIN dbo.Scheme_Mast sm
                    ON sm.Scheme_ID = a.Scheme_ID
                LEFT JOIN dbo.Scheme_Issue_Mast si
                    ON si.Scheme_Issue_ID = a.Scheme_Issue_ID
                LEFT JOIN dbo.priorty_mast pm
                    ON pm.priorty_code = a.priorty_code
                WHERE a.PGC_No = @PgcNo
                    AND a.State_Code = @StateCode
                    AND a.District_Code = @DistrictCode
                    AND
                    (
                        @UserType = 8
                        OR a.Taluk_code = @TalukCode
                    );";

            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.Add("@PgcNo", SqlDbType.VarChar, 14).Value = pgcNo;
                cmd.Parameters.Add("@StateCode", SqlDbType.VarChar, 2).Value = StateCode;
                cmd.Parameters.Add("@DistrictCode", SqlDbType.VarChar, 4).Value = DistrictCode;
                cmd.Parameters.Add("@UserType", SqlDbType.SmallInt).Value =
                    Convert.ToInt16(CurrentUserType);
                cmd.Parameters.Add("@TalukCode", SqlDbType.VarChar, 7).Value =
                    CurrentTalukCode;

                DataTable table = new DataTable();

                using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                {
                    adapter.Fill(table);
                }

                return table;
            }
        }

        private DataTable GetActionHistory(SqlConnection con, string pgcNo)
        {
            using (SqlCommand cmd = new SqlCommand("PGC_ActionHistory_Grid", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.Add("@Pgcno", SqlDbType.VarChar, 14).Value = pgcNo;
                cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2).Value = StateCode;
                cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4).Value = DistrictCode;
                cmd.Parameters.Add("@Deptcode", SqlDbType.SmallInt).Value =
                    Convert.ToInt16(DepartmentCode);

                SqlParameter talukParameter =
                    cmd.Parameters.Add("@Talukcode", SqlDbType.VarChar, 7);
                talukParameter.Value = CurrentUserType == TpUserType
                    ? (object)CurrentTalukCode
                    : DBNull.Value;

                DataTable table = new DataTable();

                using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                {
                    adapter.Fill(table);
                }

                return table;
            }
        }

        private void BindGrievanceDetails(DataRow row)
        {
            litPageSubtitle.Text = "PGC No: " +
                HttpUtility.HtmlEncode(GetValue(row, "PGC_No"));

            litPgcNo.Text = EncodeValue(row, "PGC_No");
            litInwardNo.Text = EncodeValue(row, "Inward_no");
            litApplicantName.Text = EncodeValue(row, "PGC_Name");
            litTelephone.Text = EncodeValue(row, "ApplTele");

            litPgcDate.Text = FormatDate(row, "PGC_Date");
            litClosedDate.Text = FormatDate(row, "Closed_Date");

            litTaluk.Text = EncodeValue(row, "Taluk_Name");
            litPanchayat.Text = EncodeValue(row, "Panchayat_Name");
            litVillage.Text = EncodeValue(row, "Village_Name");

            litScheme.Text = EncodeValue(row, "Scheme_Name");
            litIssue.Text = EncodeValue(row, "Issue_Name");
            litPriority.Text = EncodeValue(row, "Priority_Name");
            litTimeBound.Text = EncodeValue(row, "TimeBound_Indays");

            litSubject.Text = EncodeValue(row, "PSubject");

            string status = GetValue(row, "PGC_status");

            if (status == "P")
            {
                litStatus.Text = "<span class=\"status-pending\">Pending</span>";
            }
            else if (status == "C")
            {
                litStatus.Text = "<span class=\"status-closed\">Closed</span>";
            }
            else
            {
                litStatus.Text = HttpUtility.HtmlEncode(
                    string.IsNullOrWhiteSpace(status) ? "Not Available" : status);
            }
        }

        private string EncodeValue(DataRow row, string columnName)
        {
            return HttpUtility.HtmlEncode(GetValue(row, columnName));
        }

        private string GetValue(DataRow row, string columnName)
        {
            if (row == null ||
                !row.Table.Columns.Contains(columnName) ||
                row[columnName] == DBNull.Value)
            {
                return string.Empty;
            }

            return Convert.ToString(row[columnName]);
        }

        private string FormatDate(DataRow row, string columnName)
        {
            if (row == null ||
                !row.Table.Columns.Contains(columnName) ||
                row[columnName] == DBNull.Value)
            {
                return "Not Available";
            }

            DateTime date;

            if (DateTime.TryParse(Convert.ToString(row[columnName]), out date))
            {
                return date.ToString("dd-MM-yyyy");
            }

            return "Not Available";
        }

        private void ShowMessage(string message)
        {
            pnlDetails.Visible = false;
            pnlMessage.Visible = true;
            litMessage.Text = HttpUtility.HtmlEncode(message);
        }
    }
}
