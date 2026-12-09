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

        private const string OfficeLevelTalukPanchayat = "TP";
        private const string OfficeLevelZillaPanchayat = "ZP";

        private void AssignCSRFToken()
        {
            string csrfToken = Guid.NewGuid().ToString();
            string pageName = Path.GetFileName(Request.Url.AbsolutePath);

            Page_Token = pageName + "_ID";
            Session[Page_Token] = csrfToken;
            hidCSRF.Value = csrfToken;
        }

        protected void Page_PreInit(object sender, EventArgs e)
        {
            if (Session["MasterPage"] == null)
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            // TP/ZP monitoring pages use the dedicated MonitoringSite master.
            // Other roles are rejected in Page_Load before report data is exposed.
            string userType = Convert.ToString(Session["Utype"]).Trim();
            if (userType == "7" || userType == "8")
                MasterPageFile = "~/PGCMonitoring/MonitoringSite.Master";
            else
                MasterPageFile = Session["MasterPage"].ToString();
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

            if (Session["Utype"] == null)
            {
                RedirectToSessionExpiry();
                return;
            }

            // This report is reserved exclusively for TP and ZP monitoring roles.
            string userType = Convert.ToString(Session["Utype"]).Trim();
            if (userType != "7" && userType != "8")
            {
                RedirectUnauthorizedUser();
                return;
            }

            if (Session["Statecode"] == null || Session["Distcode"] == null)
            {
                RedirectToSessionExpiry();
                return;
            }

            if (Session["ParentURL"] == null)
            {
                RedirectToSessionExpiry();
                return;
            }

            string allowedHosts = System.Configuration.ConfigurationManager.AppSettings["ParentURL"];
            if (string.IsNullOrWhiteSpace(allowedHosts) ||
                !allowedHosts.Contains(Convert.ToString(Session["ParentURL"])))
            {
                RedirectToSessionExpiry();
                return;
            }

            string officeLevel = userType == "7"
                ? OfficeLevelTalukPanchayat
                : OfficeLevelZillaPanchayat;
            Session["DeptWiseReportLevel"] = officeLevel;
            ApplyOfficeLevelUi(officeLevel);

            if (!IsPostBack)
            {
                Session.LCID = 2057;

                DDL_State.DataSourceID = "SqlDataSource1";
                DDL_State.DataBind();
                SelectBoundValue(DDL_State, Convert.ToString(Session["Statecode"]));
                DDL_State.Enabled = false;

                DDL_District.DataSourceID = "SqlDataSource2";
                DDL_District.DataBind();
                SelectBoundValue(DDL_District, Convert.ToString(Session["Distcode"]));
                DDL_District.Enabled = false;

                DDL_Category.DataSourceID = "SqlDataSource3";
                DDL_Category.DataBind();

                DDL_Year.DataSourceID = "SqlDataSource6";
                DDL_Year.DataBind();

                if (DDL_Category.Items.FindByValue("0") != null)
                    DDL_Category.SelectedValue = "0";

                if (pnlDepartment.Visible)
                {
                    DDL_Department.DataSourceID = "SqlDataSource5";
                    DDL_Department.DataBind();

                    if (DDL_Department.Items.FindByValue("0") != null)
                        DDL_Department.SelectedValue = "0";
                }

                Cmd_Excel.Enabled = false;
                Hyear.Value = "0";

                if (DDL_Year.Items.FindByValue("0") != null)
                    DDL_Year.SelectedValue = "0";

                GridView1.DataSourceID = "";
                GridView1.DataBind();

                AssignCSRFToken();
            }
            else
            {
                AssignCSRFToken();
            }
        }

        private void SelectBoundValue(DropDownList list, string value)
        {
            if (list.Items.FindByValue(value) != null)
                list.SelectedValue = value;
            else
                throw new InvalidOperationException(
                    "The authenticated location is not present in the report filter list.");
        }

        private void ApplyOfficeLevelUi(string officeLevel)
        {
            // Both authorized roles use the Department selector. TP/ZP report
            // retrieval remains disabled until their geographic scope rules exist.
            pnlDepartment.Visible = true;
            Label16.Visible = true;
            DDL_Department.Visible = true;
            RequiredFieldValidator6.Visible = true;
            RequiredFieldValidator6.Enabled = true;

            Cmd_Show.Enabled = false;
            Cmd_Excel.Enabled = false;

            if (officeLevel == OfficeLevelTalukPanchayat)
            {
                lblReportScope.Text =
                    "TP monitoring: select a Department. Report retrieval will be enabled after taluk-level office scope is implemented.";
            }
            else
            {
                lblReportScope.Text =
                    "ZP monitoring: select a Department. Report retrieval will be enabled after district-level office scope is implemented.";
            }
        }

        private void RedirectUnauthorizedUser()
        {
            // Keep the authenticated session intact and return the user to the
            // dashboard assigned during login instead of exposing this report.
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
            // Fail closed until TP/Taluk and ZP/District report predicates are
            // implemented. No other login type is authorized to reach this page.
            e.Cancel = true;
        }

        protected void Cmd_Show_Click(object sender, EventArgs e)
        {
            string officeLevel = Convert.ToString(Session["DeptWiseReportLevel"]);
            string scope = officeLevel == OfficeLevelTalukPanchayat
                ? "taluk-level"
                : "district-level";

            ShowAlert(
                "Department selection is available. Report retrieval will be enabled after the TP/ZP " +
                scope + " access rules are implemented.",
                "deptwiseFutureScope");
        }

        public override void VerifyRenderingInServerForm(Control control)
        {
            // Required for the server-side Excel export.
        }

        protected void Cmd_Excel_Click(object sender, EventArgs e)
        {
            Cmd_Excel.Enabled = false;
            ShowAlert(
                "Excel export will be enabled after the TP/ZP report access rules are implemented.",
                "deptwiseExportPending");
        }

        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType != DataControlRowType.Header &&
                e.Row.RowType != DataControlRowType.DataRow)
            {
                return;
            }

            // Keep the same compact report columns as the legacy page.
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
        }
    }
}
