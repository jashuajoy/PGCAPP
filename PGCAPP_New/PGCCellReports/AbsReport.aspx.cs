using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace PGCAPP_New.PGCCellReports
{
    public partial class AbsReport : System.Web.UI.Page
    {
        string Page_Token = "";
        private void AssignCSRFToken()
        {
            //Create a unique and random string
            string CSRF_Token = System.Guid.NewGuid().ToString();

            //First get the current page name
            string page_name = System.IO.Path.GetFileName(System.
                Web.HttpContext.Current.Request.Url.AbsolutePath);

            //Create the name of the session variable for the current page
            //string page_token = page_name + "_ID";
            Page_Token = page_name + "_ID";

            // Assign the CSRF token  to the session variable.
            Session[Page_Token] = CSRF_Token;

            //Finally assign the CSRF token to a hidden field
            hidCSRF.Value = CSRF_Token;
        }

        protected void Page_PreInit(object sender, EventArgs e)
        {
            // Ensure Kannada labels are emitted using UTF-8, independent of IIS defaults.
            Response.ContentEncoding = new System.Text.UTF8Encoding(false);
            Response.Charset = "utf-8";

            if (Session["MasterPage"] == null)
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
            }
            else
            {
                this.MasterPageFile = Session["MasterPage"].ToString();
            }
        }
        protected void Page_PreRender(object sender, EventArgs e)
        {
            //ViewState["update"] = Session["update"];
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["loginid"] == null || Session["AuthToken"] == null || Request.Cookies["AuthToken"] == null
                || !Session["AuthToken"].ToString().Equals(Request.Cookies["AuthToken"].Value))
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
            }
            if (Session["Statecode"] == null || Session["Distcode"] == null)
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
            }

            // The PGC Cell report is reserved for PGC logins (Utype 3).
            if (Session["Utype"] == null || Session["Utype"].ToString() != "3")
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
            }
            //if (Session["Utype"].ToString() == "3" || Session["Utype"].ToString() == "4" || Session["Utype"].ToString() == "5" || Session["Utype"].ToString() == "6")
            //{
            //    Session.Clear();
            //    Response.Redirect("~/sessionexpires.aspx");
            //}

            //CSRF Checking
            if (Session["ParentURL"] == null)
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
            }

            if (!(System.Configuration.ConfigurationManager.AppSettings["ParentURL"].ToString().Contains(Session["ParentURL"].ToString())))
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
            }

            if (IsPostBack == false)
            {
                Session.LCID = 2057;
                DDL_State.DataSourceID = "SqlDataSource1";
                DDL_State.DataBind();
                DDL_State.SelectedValue = Server.HtmlEncode(Session["Statecode"].ToString());
                DDL_State.Enabled = false;
                DDL_District.DataSourceID = "SqlDataSource2";
                DDL_District.DataBind();
                DDL_District.SelectedValue = Server.HtmlEncode(Session["Distcode"].ToString());
                DDL_District.Enabled = false;
                DDL_Taluk.DataBind();
                RBL_All.Items[0].Selected = true;
                DDL_Year.SelectedValue = "0";
                DDL_Year.Enabled = false;
                AssignCSRFToken();
            }
           
            else if (IsPostBack == true) { AssignCSRFToken(); }
            else
            {
                if (hidCSRF.Value.ToString() != Session[Page_Token].ToString())
                {
                    Session.Clear();
                    Response.Redirect("~/sessionexpires.aspx");
                }
                else
                {
                    AssignCSRFToken();
                }
            }
        }

        protected void DDL_Taluk_DataBound(object sender, EventArgs e)
        {
            ListItem allTaluks = DDL_Taluk.Items.FindByValue("0");

            if (allTaluks == null)
            {
                DDL_Taluk.Items.Insert(0, new ListItem("All Taluks", "0"));
            }
            else
            {
                allTaluks.Text = "All Taluks";
            }

            if (!IsPostBack && DDL_Taluk.Items.FindByValue("0") != null)
                DDL_Taluk.SelectedValue = "0";
        }

        protected void RBL_All_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (RBL_All.SelectedValue == "Y")
            {
                DDL_Year.SelectedValue = "0";
                DDL_Year.Enabled = false;
            }
            else
            { DDL_Year.Enabled = true; }

        }


        private static readonly string[][] ReportSources =
        {
            new string[] { "Government", "GovernmentTotal", "GovernmentSolved", "GovernmentPendency" },
            new string[] { "DC Office", "DCOfficeTotal", "DCOfficeSolved", "DCOfficePendency" },
            new string[] { "WatsApp", "WatsAppTotal", "WatsAppSolved", "WatsAppPendency" },
            // DC Priority is not present in dbo.Category_Mast, so it is intentionally excluded.
            // new string[] { "DC Priority", "DCPriortyTotal", "DCPriortySolved", "DCPriortyPendency" },
            new string[] { "Janaspandana", "JanaspandanaTotal", "JanaspandanaSolved", "JanaspandanaPendency" },
            new string[] { "PGC", "PGCTotal", "PGCSolved", "PGCPendency" },
            new string[] { "Phone in Programme", "PhoneinProgrammeTotal", "PhoneinProgrammeSolved", "PhoneinProgrammePendency" },
            new string[] { "News Paper", "NewsPaperTotal", "NewsPaperSolved", "NewsPaperPendency" },
            new string[] { "By Public", "ByPublicTotal", "ByPublicSolved", "ByPublicPendency" }
        };

        protected void gvTalukDetails_RowCreated(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType != DataControlRowType.Header)
                return;

            // The first header row groups the three measures for each source.
            GridViewRow groupHeader = new GridViewRow(
                0,
                0,
                DataControlRowType.Header,
                DataControlRowState.Normal);

            groupHeader.CssClass = "group-header-row";

            TableHeaderCell serialCell = new TableHeaderCell();
            serialCell.Text = "Sl. No.";
            serialCell.RowSpan = 2;
            serialCell.HorizontalAlign = HorizontalAlign.Center;
            groupHeader.Cells.Add(serialCell);

            TableHeaderCell talukCell = new TableHeaderCell();
            talukCell.Text = "Taluk";
            talukCell.RowSpan = 2;
            groupHeader.Cells.Add(talukCell);

            foreach (string[] source in ReportSources)
            {
                TableHeaderCell sourceCell = new TableHeaderCell();
                sourceCell.Text = source[0];
                sourceCell.ColumnSpan = 3;
                sourceCell.HorizontalAlign = HorizontalAlign.Center;
                groupHeader.Cells.Add(sourceCell);
            }

            TableHeaderCell overallCell = new TableHeaderCell();
            overallCell.Text = "Overall Total";
            overallCell.ColumnSpan = 3;
            overallCell.HorizontalAlign = HorizontalAlign.Center;
            groupHeader.Cells.Add(overallCell);

            // These two cells are represented by the row-spanning cells above.
            e.Row.Cells[0].Visible = false;
            e.Row.Cells[1].Visible = false;

            if (gvTalukDetails.Controls.Count > 0)
                gvTalukDetails.Controls[0].Controls.AddAt(0, groupHeader);
        }

        private void AddReportParameters(SqlCommand cmd)
        {
            // Always derive the security scope from the authenticated session,
            // never from posted filter values.
            cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2).Value =
                Convert.ToString(Session["Statecode"]);

            cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4).Value =
                Convert.ToString(Session["Distcode"]);

            string year = RBL_All.SelectedValue == "Y"
                ? "0"
                : DDL_Year.SelectedItem.Text;

            cmd.Parameters.Add("@yr", SqlDbType.VarChar, 4).Value = year;

            string talukCode = String.IsNullOrWhiteSpace(DDL_Taluk.SelectedValue)
                ? "0"
                : DDL_Taluk.SelectedValue.Trim();

            cmd.Parameters.Add("@Talukcode", SqlDbType.VarChar, 7).Value = talukCode;
        }

        private DataTable GetAbstractReportData()
        {
            // Generate the report directly from pgc_Details.
            // No shared intermediate table or preparation procedure is required.
            using (SqlConnection con = new SqlConnection(
                System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand("PGCCell_AbsReport_Rep_Qry", con))
            {
                cmd.CommandType = CommandType.StoredProcedure;
                AddReportParameters(cmd);

                DataSet ds = new DataSet();

                using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                {
                    adapter.Fill(ds, "PGCCell_AbsReport_Rep_Qry");
                }

                return ds.Tables["PGCCell_AbsReport_Rep_Qry"];
            }
        }

        private void ValidateAbstractReportColumns(DataTable data)
        {
            if (data == null || !data.Columns.Contains("talukName"))
                throw new InvalidOperationException(
                    "The abstract report did not return the expected taluk column.");

            List<string> missingColumns = new List<string>();

            foreach (string[] source in ReportSources)
            {
                for (int i = 1; i < source.Length; i++)
                {
                    if (!data.Columns.Contains(source[i]))
                        missingColumns.Add(source[i]);
                }
            }

            if (missingColumns.Count > 0)
            {
                string returnedColumns = string.Join(
                    ", ",
                    data.Columns.Cast<DataColumn>()
                        .Select(column => "[" + column.ColumnName + "]"));

                throw new InvalidOperationException(
                    "The abstract report is missing expected fields: " +
                    string.Join(", ", missingColumns) +
                    ". Actual fields returned by PGCCell_AbsReport_Rep_Qry: " +
                    returnedColumns);
            }
        }

        private long GetReportValue(DataRow row, string columnName)
        {
            if (row == null ||
                !row.Table.Columns.Contains(columnName) ||
                row[columnName] == DBNull.Value)
            {
                return 0;
            }

            long value;
            return long.TryParse(Convert.ToString(row[columnName]), out value)
                ? value
                : 0;
        }

        private long SumReportColumn(DataTable data, string columnName)
        {
            long total = 0;

            foreach (DataRow row in data.Rows)
                total += GetReportValue(row, columnName);

            return total;
        }

        private void BindAbstractDashboard(DataTable data)
        {
            ValidateAbstractReportColumns(data);

            long totalReceived = 0;
            long totalDisposed = 0;
            long totalPending = 0;

            DataTable sourceSummary = new DataTable();
            sourceSummary.Columns.Add("SourceName", typeof(string));
            sourceSummary.Columns.Add("Received", typeof(long));
            sourceSummary.Columns.Add("Disposed", typeof(long));
            sourceSummary.Columns.Add("Pending", typeof(long));

            foreach (string[] source in ReportSources)
            {
                long received = SumReportColumn(data, source[1]);
                long disposed = SumReportColumn(data, source[2]);
                long pending = SumReportColumn(data, source[3]);

                totalReceived += received;
                totalDisposed += disposed;
                totalPending += pending;

                sourceSummary.Rows.Add(
                    source[0],
                    received,
                    disposed,
                    pending);
            }

            litTotalReceived.Text = totalReceived.ToString("N0");
            litTotalDisposed.Text = totalDisposed.ToString("N0");
            litTotalPending.Text = totalPending.ToString("N0");
            litTalukCount.Text = data.Rows.Count.ToString("N0");

            double disposalRate = totalReceived == 0
                ? 0
                : (totalDisposed * 100.0) / totalReceived;

            litDisposalRate.Text = disposalRate.ToString("0.0") + "%";

            gvSourceSummary.DataSource = sourceSummary;
            gvSourceSummary.DataBind();

            if (gvSourceSummary.FooterRow != null)
            {
                gvSourceSummary.FooterRow.CssClass = "footer-row";
                gvSourceSummary.FooterRow.Cells[0].Text = "District Total";
                gvSourceSummary.FooterRow.Cells[1].Text = totalReceived.ToString("N0");
                gvSourceSummary.FooterRow.Cells[2].Text = totalDisposed.ToString("N0");
                gvSourceSummary.FooterRow.Cells[3].Text = totalPending.ToString("N0");
                gvSourceSummary.FooterRow.Cells[1].HorizontalAlign = HorizontalAlign.Right;
                gvSourceSummary.FooterRow.Cells[2].HorizontalAlign = HorizontalAlign.Right;
                gvSourceSummary.FooterRow.Cells[3].HorizontalAlign = HorizontalAlign.Right;
            }

            BindTalukDetails(data, totalReceived, totalDisposed, totalPending);
        }

        private void BindTalukDetails(
            DataTable source,
            long districtReceived,
            long districtDisposed,
            long districtPending)
        {
            DataTable talukData = source.Copy();

            if (!talukData.Columns.Contains("SlNo"))
                talukData.Columns.Add("SlNo", typeof(int));

            if (!talukData.Columns.Contains("OverallReceived"))
                talukData.Columns.Add("OverallReceived", typeof(long));

            if (!talukData.Columns.Contains("OverallDisposed"))
                talukData.Columns.Add("OverallDisposed", typeof(long));

            if (!talukData.Columns.Contains("OverallPending"))
                talukData.Columns.Add("OverallPending", typeof(long));

            int serialNumber = 1;

            foreach (DataRow row in talukData.Rows)
            {
                long received = 0;
                long disposed = 0;
                long pending = 0;

                foreach (string[] item in ReportSources)
                {
                    received += GetReportValue(row, item[1]);
                    disposed += GetReportValue(row, item[2]);
                    pending += GetReportValue(row, item[3]);
                }

                row["SlNo"] = serialNumber++;
                row["OverallReceived"] = received;
                row["OverallDisposed"] = disposed;
                row["OverallPending"] = pending;
            }

            gvTalukDetails.DataSource = talukData;
            gvTalukDetails.DataBind();

            if (gvTalukDetails.FooterRow != null)
            {
                GridViewRow footer = gvTalukDetails.FooterRow;
                footer.CssClass = "footer-row";
                footer.Cells[0].Text = string.Empty;
                footer.Cells[1].Text = "District Total";

                int cellIndex = 2;

                foreach (string[] item in ReportSources)
                {
                    footer.Cells[cellIndex++].Text =
                        SumReportColumn(source, item[1]).ToString("N0");

                    footer.Cells[cellIndex++].Text =
                        SumReportColumn(source, item[2]).ToString("N0");

                    footer.Cells[cellIndex++].Text =
                        SumReportColumn(source, item[3]).ToString("N0");
                }

                footer.Cells[cellIndex++].Text = districtReceived.ToString("N0");
                footer.Cells[cellIndex++].Text = districtDisposed.ToString("N0");
                footer.Cells[cellIndex].Text = districtPending.ToString("N0");
            }
        }

        protected void Cmd_Show_Click(object sender, EventArgs e)
        {
            pnlError.Visible = false;
            pnlDashboard.Visible = false;

            if (DDL_Year.SelectedValue == "0" && RBL_All.SelectedValue == "N")
            {
                ScriptManager.RegisterStartupScript(
                    this,
                    this.GetType(),
                    "alertmessage",
                    "alert('Select Year ....');",
                    true);
                return;
            }

            lblReportPeriod.Text = RBL_All.SelectedValue == "Y"
                ? "Period: All Years"
                : "Period: " + DDL_Year.SelectedItem.Text;

            lblReportPeriod.Text += " | Taluk: " +
                (DDL_Taluk.SelectedValue == "0" ? "All Taluks" : DDL_Taluk.SelectedItem.Text);

            try
            {
                DataTable reportData = GetAbstractReportData();

                if (reportData == null || reportData.Rows.Count == 0)
                {
                    pnlError.Visible = true;
                    lblError.Text = "No abstract data is available for the selected period.";
                    return;
                }

                BindAbstractDashboard(reportData);
                pnlDashboard.Visible = true;
            }
            catch (Exception ex)
            {
                MyErrors err1 = new MyErrors();

                string a = "USER NAME:" + Session["loginid"].ToString() +
                    " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() +
                    " EXCEPTION DESCRIPTION: " + ex.ToString();

                string errno = err1.Err_Insert(a);
                Session["ErrNo"] = errno;
                Response.Redirect("~/ErrorPage.aspx");
            }
        }

    }
}