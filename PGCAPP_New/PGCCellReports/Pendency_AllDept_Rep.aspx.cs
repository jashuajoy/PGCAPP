using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGCCellReports
{
    public partial class Pendency_AllDept_Rep : System.Web.UI.Page
    {
        private string Page_Token = String.Empty;
        private Exception _categoryLoadException;
        private readonly List<ReportCategory> _reportCategories = new List<ReportCategory>();

        private sealed class ReportCategory
        {
            public int Code { get; set; }
            public string Name { get; set; }
        }

        protected override void OnInit(EventArgs e)
        {
            base.OnInit(e);
            ConfigureGridColumns();
        }

        private void ConfigureGridColumns()
        {
            GridView1.Columns.Clear();

            AddHiddenColumn("Scode");
            AddHiddenColumn("Dcode");
            AddHiddenColumn("Year");
            AddHiddenColumn("action_dept");
            AddHiddenColumn("office_code");
            AddHiddenColumn("Talukcode");

            GridView1.Columns.Add(new BoundField
            {
                DataField = "Department",
                HeaderText = "Department",
                SortExpression = "Department"
            });

            GridView1.Columns.Add(new BoundField
            {
                DataField = "Office Name",
                HeaderText = "Office",
                SortExpression = "Office Name"
            });

            try
            {
                string connectionString = System.Configuration.ConfigurationManager
                    .ConnectionStrings["PGCCon"].ConnectionString;

                using (SqlConnection connection = new SqlConnection(connectionString))
                using (SqlCommand command = new SqlCommand(
                    "SELECT category_code, category_name_eng FROM dbo.Category_mast ORDER BY category_code",
                    connection))
                {
                    connection.Open();

                    using (SqlDataReader reader = command.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            string categoryName = Convert.ToString(reader["category_name_eng"]);
                            if (String.IsNullOrWhiteSpace(categoryName))
                                continue;

                            int categoryCode = Convert.ToInt32(reader["category_code"]);
                            _reportCategories.Add(new ReportCategory
                            {
                                Code = categoryCode,
                                Name = categoryName
                            });

                            string detailUrl = "~/PGCCellReports/Abs_Pendency_AllDept_Rep_Details.aspx" +
                                "?scode={0}&dcode={1}&yr={2}&deptcode={3}&officecode={4}" +
                                "&cat=" + categoryCode + "&talukcode={5}";

                            GridView1.Columns.Add(new HyperLinkField
                            {
                                HeaderText = categoryName,
                                DataTextField = categoryName,
                                DataNavigateUrlFields = "Scode,Dcode,Year,action_dept,office_code,Talukcode",
                                DataNavigateUrlFormatString = detailUrl,
                                Target = "_blank",
                                NullDisplayText = "0"
                            });
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Keep the page available so the error can be logged through the normal report error handler.
                _categoryLoadException = ex;
            }

            GridView1.Columns.Add(new BoundField
            {
                DataField = "Total",
                HeaderText = "Total",
                DataFormatString = "{0:N0}",
                ItemStyle = { HorizontalAlign = HorizontalAlign.Right },
                HeaderStyle = { HorizontalAlign = HorizontalAlign.Right }
            });
        }

        private void AddHiddenColumn(string dataField)
        {
            GridView1.Columns.Add(new BoundField
            {
                DataField = dataField,
                Visible = false
            });
        }

        private void AssignCSRFToken()
        {
            string csrfToken = Guid.NewGuid().ToString();
            string pageName = Path.GetFileName(Request.Url.AbsolutePath);
            Page_Token = "PGCCell_" + pageName + "_ID";
            Session[Page_Token] = csrfToken;
            hidCSRF.Value = csrfToken;
        }

        protected void Page_PreInit(object sender, EventArgs e)
        {
            Response.ContentEncoding = new UTF8Encoding(false);
            Response.Charset = "utf-8";

            if (Session["MasterPage"] == null)
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
                return;
            }

            MasterPageFile = Session["MasterPage"].ToString();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["loginid"] == null ||
                Session["AuthToken"] == null ||
                Request.Cookies["AuthToken"] == null ||
                !String.Equals(
                    Convert.ToString(Session["AuthToken"]),
                    Request.Cookies["AuthToken"].Value,
                    StringComparison.Ordinal))
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
                return;
            }

            if (Session["Statecode"] == null ||
                Session["Distcode"] == null ||
                Session["Utype"] == null ||
                Convert.ToString(Session["Utype"]) != "3")
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
                return;
            }

            if (Session["ParentURL"] == null)
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
                return;
            }

            string allowedParentUrls = System.Configuration.ConfigurationManager.AppSettings["ParentURL"];
            if (String.IsNullOrEmpty(allowedParentUrls) ||
                !allowedParentUrls.Contains(Convert.ToString(Session["ParentURL"])))
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
                return;
            }

            if (!IsPostBack)
            {
                Session.LCID = 2057;

                DDL_State.DataSourceID = "SqlDataSource1";
                DDL_State.DataBind();
                SelectSessionValue(DDL_State, "Statecode");
                DDL_State.Enabled = false;

                DDL_District.DataSourceID = "SqlDataSource2";
                DDL_District.DataBind();
                SelectSessionValue(DDL_District, "Distcode");
                DDL_District.Enabled = false;

                DDL_Taluk.DataSourceID = "SqlDataSource5";
                DDL_Taluk.DataBind();

                DDL_Year.DataSourceID = "SqlDataSource6";
                DDL_Year.DataBind();

                Cmd_Excel.Enabled = false;
            }

            AssignCSRFToken();
        }

        private void SelectSessionValue(DropDownList list, string sessionKey)
        {
            string value = Convert.ToString(Session[sessionKey]);
            if (!String.IsNullOrEmpty(value) && list.Items.FindByValue(value) != null)
                list.SelectedValue = value;
        }

        protected void DDL_Taluk_DataBound(object sender, EventArgs e)
        {
            ListItem allTaluks = DDL_Taluk.Items.FindByValue("0");
            if (allTaluks == null)
                DDL_Taluk.Items.Insert(0, new ListItem("All Taluks", "0"));
            else
                allTaluks.Text = "All Taluks";

            if (!IsPostBack && DDL_Taluk.Items.FindByValue("0") != null)
                DDL_Taluk.SelectedValue = "0";
        }

        protected void Cmd_Show_Click(object sender, EventArgs e)
        {
            if (!ValidateFilters())
                return;

            try
            {
                BindPendencyReport();
                Cmd_Excel.Enabled = GridView1.Rows.Count > 0;

                if (GridView1.Rows.Count == 0)
                    ShowAlert("No pending applications were found for the selected filters.");
            }
            catch (Exception ex)
            {
                LogReportError(ex);
            }
        }

        private bool ValidateFilters()
        {
            if (String.IsNullOrWhiteSpace(DDL_State.SelectedValue) ||
                DDL_State.SelectedValue == "0" ||
                String.IsNullOrWhiteSpace(DDL_District.SelectedValue) ||
                DDL_District.SelectedValue == "0")
            {
                ShowAlert("State and district details are required.");
                return false;
            }

            if (String.IsNullOrWhiteSpace(DDL_Year.SelectedValue) ||
                DDL_Year.SelectedValue == "-- Select Year --")
            {
                ShowAlert("Please select a year.");
                return false;
            }

            return true;
        }

        private void BindPendencyReport()
        {
            if (_categoryLoadException != null)
                throw new InvalidOperationException(
                    "Unable to load the category list used by the pendency report.",
                    _categoryLoadException);

            string connectionString = System.Configuration.ConfigurationManager
                .ConnectionStrings["PGCCon"].ConnectionString;

            DataTable reportData = new DataTable();

            using (SqlConnection connection = new SqlConnection(connectionString))
            using (SqlCommand command = new SqlCommand("PGCCell_Pendency_AllDept_Rep", connection))
            {
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.Add("@Scode", SqlDbType.VarChar, 2).Value = DDL_State.SelectedValue;
                command.Parameters.Add("@Dcode", SqlDbType.VarChar, 4).Value = DDL_District.SelectedValue;
                command.Parameters.Add("@yr", SqlDbType.VarChar, 4).Value = DDL_Year.SelectedValue;
                command.Parameters.Add("@Talukcode", SqlDbType.VarChar, 7).Value =
                    String.IsNullOrWhiteSpace(DDL_Taluk.SelectedValue) ? "0" : DDL_Taluk.SelectedValue;

                using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                    adapter.Fill(reportData);
            }

            foreach (ReportCategory category in _reportCategories)
            {
                if (!reportData.Columns.Contains(category.Name))
                {
                    throw new InvalidOperationException(
                        "The pendency procedure did not return the expected category column: " +
                        category.Name + ".");
                }
            }

            GridView1.DataSource = reportData;
            GridView1.DataBind();
        }

        private void ShowAlert(string message)
        {
            string encodedMessage = HttpUtility.JavaScriptStringEncode(message);
            ScriptManager.RegisterStartupScript(
                this,
                GetType(),
                "reportAlert",
                "alert('" + encodedMessage + "');",
                true);
        }

        private void LogReportError(Exception ex)
        {
            try
            {
                MyErrors errors = new MyErrors();
                string description =
                    "USER NAME: " + Convert.ToString(Session["loginid"]) +
                    " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path) +
                    " EXCEPTION DESCRIPTION: " + ex;
                Session["ErrNo"] = errors.Err_Insert(description);
            }
            finally
            {
                Response.Redirect("~/ErrorPage.aspx");
            }
        }

        public override void VerifyRenderingInServerForm(Control control)
        {
            // Required for rendering the GridView as an Excel-compatible HTML table.
        }

        protected void Cmd_Excel_Click(object sender, EventArgs e)
        {
            if (!ValidateFilters())
                return;

            try
            {
                BindPendencyReport();

                if (GridView1.Rows.Count == 0)
                {
                    Cmd_Excel.Enabled = false;
                    ShowAlert("No data is available to export.");
                    return;
                }

                Response.Clear();
                Response.Buffer = true;
                Response.AddHeader(
                    "content-disposition",
                    "attachment;filename=PGCCell_PendencyByDepartment.xls");
                Response.Charset = String.Empty;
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
                LogReportError(ex);
            }
        }
    }
}