using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGCCellReports
{
    public partial class Telephone_Details : System.Web.UI.Page
    {
        private string Page_Token = String.Empty;

        private void AssignCSRFToken()
        {
            string csrfToken = Guid.NewGuid().ToString();
            Page_Token = "PGCCell_" + Path.GetFileName(Request.Url.AbsolutePath) + "_ID";
            Session[Page_Token] = csrfToken;
            hidCSRF.Value = csrfToken;
        }

        protected void Page_PreInit(object sender, EventArgs e)
        {
            if (Session["MasterPage"] == null)
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
                return;
            }

            Response.ContentEncoding = new UTF8Encoding(false);
            Response.Charset = "utf-8";
            MasterPageFile = Convert.ToString(Session["MasterPage"]);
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

            if (Session["Statecode"] == null || Session["Distcode"] == null ||
                Session["Utype"] == null || Convert.ToString(Session["Utype"]) != "3")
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

            string allowedParentUrls =
                System.Configuration.ConfigurationManager.AppSettings["ParentURL"];

            if (String.IsNullOrEmpty(allowedParentUrls) ||
                !allowedParentUrls.Contains(Convert.ToString(Session["ParentURL"])))
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
                return;
            }

            Session.LCID = 2057;

            if (!IsPostBack)
            {
                BindLocationFilters();
                litRecordCount.Text = "Run the report to view records.";
                Cmd_Excel.Enabled = false;
                AssignCSRFToken();
            }
            else
            {
                Page_Token = "PGCCell_" + Path.GetFileName(Request.Url.AbsolutePath) + "_ID";
                object expectedToken = Session[Page_Token];

                if (expectedToken == null ||
                    String.IsNullOrEmpty(hidCSRF.Value) ||
                    !String.Equals(
                        hidCSRF.Value,
                        Convert.ToString(expectedToken),
                        StringComparison.Ordinal))
                {
                    Session.Clear();
                    Response.Redirect("~/sessionexpires.aspx");
                    return;
                }

                AssignCSRFToken();
            }
        }

        private void BindLocationFilters()
        {
            DDL_State.DataSourceID = "SqlDataSource1";
            DDL_State.DataBind();

            string stateCode = Convert.ToString(Session["Statecode"]);
            if (DDL_State.Items.FindByValue(stateCode) == null)
                throw new InvalidOperationException("The logged-in user's state is not available.");

            DDL_State.SelectedValue = stateCode;
            DDL_State.Enabled = false;

            DDL_District.DataSourceID = "SqlDataSource2";
            DDL_District.DataBind();

            string districtCode = Convert.ToString(Session["Distcode"]);
            if (DDL_District.Items.FindByValue(districtCode) == null)
                throw new InvalidOperationException("The logged-in user's district is not available.");

            DDL_District.SelectedValue = districtCode;
            DDL_District.Enabled = false;

            DDL_Taluk.DataSourceID = "SqlDataSource3";
            DDL_Taluk.DataBind();

            if (DDL_Taluk.Items.FindByValue("0") == null)
                DDL_Taluk.Items.Insert(0, new ListItem("All Taluks", "0"));

            DDL_Taluk.SelectedValue = "0";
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

        private DataTable GetTelephoneData()
        {
            string stateCode = Convert.ToString(Session["Statecode"]);
            string districtCode = Convert.ToString(Session["Distcode"]);
            string talukCode = DDL_Taluk.SelectedValue;

            if (String.IsNullOrWhiteSpace(stateCode) ||
                String.IsNullOrWhiteSpace(districtCode))
                throw new InvalidOperationException("The authenticated state/district context is missing.");

            if (String.IsNullOrWhiteSpace(talukCode) ||
                DDL_Taluk.Items.FindByValue(talukCode) == null)
                throw new InvalidOperationException("Select a valid taluk.");

            string connectionString =
                System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString;

            using (SqlConnection connection = new SqlConnection(connectionString))
            using (SqlCommand command = new SqlCommand("Telephone_Qry", connection))
            {
                command.CommandType = CommandType.StoredProcedure;
                command.Parameters.Add("@Scode", SqlDbType.VarChar, 2).Value = stateCode;
                command.Parameters.Add("@Dcode", SqlDbType.VarChar, 4).Value = districtCode;
                command.Parameters.Add("@Talukcode", SqlDbType.VarChar, 7).Value = talukCode;

                using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                {
                    DataTable data = new DataTable("Telephone_Qry");
                    adapter.Fill(data);
                    return data;
                }
            }
        }

        private void BindTelephoneGrid(DataTable data)
        {
            GridView1.DataSource = data;
            GridView1.DataBind();

            if (GridView1.HeaderRow != null)
                GridView1.HeaderRow.TableSection = TableRowSection.TableHeader;

            int recordCount = data == null ? 0 : data.Rows.Count;
            litRecordCount.Text = recordCount.ToString("N0") +
                (recordCount == 1 ? " record" : " records");
            Cmd_Excel.Enabled = recordCount > 0;
        }

        protected void Cmd_Show_Click(object sender, EventArgs e)
        {
            try
            {
                DataTable data = GetTelephoneData();
                BindTelephoneGrid(data);
            }
            catch (Exception ex)
            {
                LogAndRedirect(ex);
            }
        }

        protected void Cmd_Excel_Click(object sender, EventArgs e)
        {
            try
            {
                // Re-query for export because the grid is populated on demand.
                DataTable data = GetTelephoneData();
                BindTelephoneGrid(data);

                if (data.Rows.Count == 0)
                    return;

                ExportTelephoneGrid();
            }
            catch (Exception ex)
            {
                LogAndRedirect(ex);
            }
        }

        private void ExportTelephoneGrid()
        {
            Response.Clear();
            Response.Buffer = true;
            Response.Charset = "utf-8";
            Response.ContentEncoding = Encoding.UTF8;
            Response.ContentType = "application/vnd.ms-excel";
            Response.AddHeader(
                "content-disposition",
                "attachment;filename=Officer_Telephone_List.xls");

            Response.Write(
                "<meta http-equiv=\"Content-Type\" content=\"text/html; charset=utf-8\" />");

            using (StringWriter stringWriter = new StringWriter())
            using (HtmlTextWriter htmlWriter = new HtmlTextWriter(stringWriter))
            {
                GridView1.RenderControl(htmlWriter);
                Response.Write(stringWriter.ToString());
            }

            Response.Flush();
            HttpContext.Current.ApplicationInstance.CompleteRequest();
        }

        public override void VerifyRenderingInServerForm(Control control)
        {
            // Required when rendering the GridView for Excel export.
        }

        private void LogAndRedirect(Exception exception)
        {
            MyErrors errorLogger = new MyErrors();

            string details =
                "USER NAME: " + Convert.ToString(Session["loginid"]) +
                " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path) +
                " EXCEPTION DESCRIPTION: " + exception;

            string errorNumber = errorLogger.Err_Insert(details);
            Session["ErrNo"] = errorNumber;
            Response.Redirect("~/ErrorPage.aspx");
        }
    }
}
