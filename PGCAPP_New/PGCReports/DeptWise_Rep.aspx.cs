using System;
using System.IO;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGCReports
{
    public partial class DeptWise_Rep : System.Web.UI.Page
    {
        private string Page_Token = "";

        private const string OfficeLevelOffice = "OFFICE";
        private const string OfficeLevelTalukPanchayat = "TP";
        private const string OfficeLevelZillaPanchayat = "ZP";
        private const string OfficeLevelOther = "OTHER";
        private const string OfficeLevelUnclassified = "UNCLASSIFIED";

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

            if (Session["Statecode"] == null ||
                Session["Distcode"] == null ||
                Session["Deptcode"] == null ||
                Session["Offcode"] == null ||
                Session["Utype"] == null)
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

            short ignoredCode;
            if (!short.TryParse(Convert.ToString(Session["Deptcode"]), out ignoredCode) ||
                !short.TryParse(Convert.ToString(Session["Offcode"]), out ignoredCode))
            {
                RedirectToSessionExpiry();
                return;
            }

            string officeLevel = ResolveOfficeLevel();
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

        private string ResolveOfficeLevel()
        {
            string userType = Convert.ToString(Session["Utype"]).Trim();
            string deptCode = Convert.ToString(Session["Deptcode"]).Trim();
            string officeName = Convert.ToString(Session["Officename"]).Trim();

            // The dedicated monitoring roles take precedence over older office records.
            if (userType == "7")
                return OfficeLevelTalukPanchayat;

            if (userType == "8")
                return OfficeLevelZillaPanchayat;

            // Older TP/ZP monitoring accounts were created before the dedicated
            // user types were introduced. Identify those by their database-backed
            // Office_Mast name so their Department selector remains available.
            if (officeName.StartsWith("TP ", StringComparison.OrdinalIgnoreCase) ||
                officeName.StartsWith("EO TPS", StringComparison.OrdinalIgnoreCase))
            {
                return OfficeLevelTalukPanchayat;
            }

            if (officeName.StartsWith("ZP ", StringComparison.OrdinalIgnoreCase) ||
                officeName.StartsWith("Zilla Panchayat", StringComparison.OrdinalIgnoreCase))
            {
                return OfficeLevelZillaPanchayat;
            }

            // Every ordinary office login is restricted to the exact department
            // and office stored in the authenticated session. This includes GP
            // offices whose names start with "Panchayat Development Office".
            if (userType == "2")
                return OfficeLevelOffice;

            // A non-standard account assigned to the Panchayat department must
            // not fall back to district-wide department reporting if its office
            // cannot be identified.
            if (deptCode == "4")
            {
                if (officeName.StartsWith(
                    "Panchayat Development Office",
                    StringComparison.OrdinalIgnoreCase))
                {
                    return OfficeLevelOffice;
                }

                return OfficeLevelUnclassified;
            }

            // State/PGC/district-level users retain the existing department filter.
            return OfficeLevelOther;
        }

        private void ApplyOfficeLevelUi(string officeLevel)
        {
            bool showDepartmentSelector =
                officeLevel != OfficeLevelOffice &&
                officeLevel != OfficeLevelUnclassified;

            pnlDepartment.Visible = showDepartmentSelector;
            Label16.Visible = showDepartmentSelector;
            DDL_Department.Visible = showDepartmentSelector;
            RequiredFieldValidator6.Visible = showDepartmentSelector;
            RequiredFieldValidator6.Enabled = showDepartmentSelector;
            RequiredFieldValidator6_ValidatorCalloutExtender.Visible = showDepartmentSelector;

            Cmd_Show.Enabled = officeLevel != OfficeLevelTalukPanchayat &&
                               officeLevel != OfficeLevelZillaPanchayat &&
                               officeLevel != OfficeLevelUnclassified;

            if (officeLevel == OfficeLevelOffice)
            {
                string officeName = Server.HtmlEncode(
                    Convert.ToString(Session["Officename"]));

                lblReportScope.Text =
                    "Office restriction: this report shows applications assigned only to your logged-in office (" +
                    officeName + ").";
            }
            else if (officeLevel == OfficeLevelTalukPanchayat)
            {
                lblReportScope.Text =
                    "TP monitoring: the Department selector is available. Report retrieval will be enabled after taluk-level office scope is implemented.";
                Cmd_Excel.Enabled = false;
            }
            else if (officeLevel == OfficeLevelZillaPanchayat)
            {
                lblReportScope.Text =
                    "ZP monitoring: the Department selector is available. Report retrieval will be enabled after district-level office scope is implemented.";
                Cmd_Excel.Enabled = false;
            }
            else if (officeLevel == OfficeLevelUnclassified)
            {
                lblReportScope.Text =
                    "Report access is blocked because this Panchayat office could not be classified. Please contact the application administrator.";
                Cmd_Excel.Enabled = false;
            }
            else
            {
                lblReportScope.Text =
                    "Select the report filters below. State and district remain fixed to the authenticated login.";
            }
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
            string officeLevel = Convert.ToString(Session["DeptWiseReportLevel"]);

            if (officeLevel == OfficeLevelTalukPanchayat ||
                officeLevel == OfficeLevelZillaPanchayat ||
                officeLevel == OfficeLevelUnclassified)
            {
                // Fail closed until the TP/Taluk and ZP/District report predicates
                // are implemented. The SQL procedure has the same safeguard.
                e.Cancel = true;
                return;
            }

            short departmentCode;
            short officeCode;

            if (officeLevel == OfficeLevelOffice)
            {
                if (!short.TryParse(Convert.ToString(Session["Deptcode"]), out departmentCode) ||
                    !short.TryParse(Convert.ToString(Session["Offcode"]), out officeCode))
                {
                    e.Cancel = true;
                    return;
                }
            }
            else
            {
                if (DDL_Department.SelectedValue == "0" ||
                    !short.TryParse(DDL_Department.SelectedValue, out departmentCode) ||
                    !short.TryParse(Convert.ToString(Session["Offcode"]), out officeCode))
                {
                    e.Cancel = true;
                    return;
                }
            }

            e.Command.Parameters["@Deptcode"].Value = departmentCode;
            e.Command.Parameters["@Offcode"].Value = officeCode;
            e.Command.Parameters["@Talukcode"].Value =
                Convert.ToString(Session["Talukcode"] ?? "0");
            e.Command.Parameters["@OfficeLevel"].Value = officeLevel;
        }

        protected void Cmd_Show_Click(object sender, EventArgs e)
        {
            string officeLevel = Convert.ToString(Session["DeptWiseReportLevel"]);

            if (officeLevel == OfficeLevelTalukPanchayat ||
                officeLevel == OfficeLevelZillaPanchayat)
            {
                ShowAlert(
                    "TP/ZP report scope is not enabled yet. Department selection is prepared, but report data will be activated after the taluk/district access rules are implemented.",
                    "deptwiseFutureScope");
                return;
            }

            if (officeLevel == OfficeLevelUnclassified)
            {
                ShowAlert(
                    "The office level is not configured for this report. Please contact the application administrator.",
                    "deptwiseOfficeLevel");
                return;
            }

            if (DDL_State.SelectedValue == "0" || DDL_District.SelectedValue == "0")
            {
                ShowAlert("Select State and District.", "deptwiseLocation");
                return;
            }

            if (officeLevel != OfficeLevelOffice && DDL_Department.SelectedValue == "0")
            {
                ShowAlert("Select Department.", "deptwiseDepartment");
                return;
            }

            GridView1.DataSourceID = "SqlDataSource4";
            GridView1.DataBind();

            if (GridView1.Rows.Count > 0)
            {
                Cmd_Excel.Enabled = true;
            }
            else
            {
                Cmd_Excel.Enabled = false;
                ShowAlert("Data not available for the selected filters.", "deptwiseNoData");
            }
        }

        public override void VerifyRenderingInServerForm(Control control)
        {
            // Required for the server-side Excel export.
        }

        protected void Cmd_Excel_Click(object sender, EventArgs e)
        {
            string officeLevel = Convert.ToString(Session["DeptWiseReportLevel"]);

            if (officeLevel == OfficeLevelTalukPanchayat ||
                officeLevel == OfficeLevelZillaPanchayat ||
                officeLevel == OfficeLevelUnclassified)
            {
                Cmd_Excel.Enabled = false;
                return;
            }

            try
            {
                Response.Clear();
                Response.AddHeader("content-disposition", "attachment;filename=DeptWise_Rep.xls");
                Response.Charset = "";
                Response.ContentType = "application/vnd.xls";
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
