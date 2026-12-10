using System;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGCCellReports
{
    public partial class Abs_Pendency_AllDept_Rep_Details : System.Web.UI.Page
    {
        private string Page_Token = String.Empty;

        private void AssignCSRFToken()
        {
            string csrfToken = Guid.NewGuid().ToString();
            string pageName = System.IO.Path.GetFileName(Request.Url.AbsolutePath);
            Page_Token = "PGCCell_" + pageName + "_ID";
            Session[Page_Token] = csrfToken;
            hidCSRF.Value = csrfToken;
        }

        protected void Page_PreInit(object sender, EventArgs e)
        {
            Response.ContentEncoding = new System.Text.UTF8Encoding(false);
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
                !String.Equals(Convert.ToString(Session["AuthToken"]),
                    Request.Cookies["AuthToken"].Value, StringComparison.Ordinal) ||
                Session["Statecode"] == null ||
                Session["Distcode"] == null ||
                Session["Utype"] == null ||
                Convert.ToString(Session["Utype"]) != "3" ||
                Session["ParentURL"] == null)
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

                string sessionState = Convert.ToString(Session["Statecode"]);
                string sessionDistrict = Convert.ToString(Session["Distcode"]);
                string requestedState = Request.QueryString["scode"];
                string requestedDistrict = Request.QueryString["dcode"];
                string year = Request.QueryString["yr"];
                string deptCode = Request.QueryString["deptcode"];
                string officeCode = Request.QueryString["officecode"];
                string category = Request.QueryString["cat"];
                string talukCode = Request.QueryString["talukcode"];

                short parsedDept;
                short parsedOffice;
                short parsedCategory;
                int parsedYear;
                long parsedTaluk;

                if (!String.Equals(requestedState, sessionState, StringComparison.OrdinalIgnoreCase) ||
                    !String.Equals(requestedDistrict, sessionDistrict, StringComparison.OrdinalIgnoreCase) ||
                    String.IsNullOrWhiteSpace(year) ||
                    (year != "0" && (!int.TryParse(year, out parsedYear) || year.Length != 4)) ||
                    !short.TryParse(deptCode, out parsedDept) ||
                    !short.TryParse(officeCode, out parsedOffice) ||
                    !short.TryParse(category, out parsedCategory) ||
                    parsedCategory < 1)
                {
                    Response.Redirect("~/PGCCellReports/Pendency_AllDept_Rep.aspx");
                    return;
                }

                if (String.IsNullOrWhiteSpace(talukCode))
                    talukCode = "0";

                if (talukCode != "0" &&
                    (!long.TryParse(talukCode, out parsedTaluk) || talukCode.Length > 7))
                {
                    Response.Redirect("~/PGCCellReports/Pendency_AllDept_Rep.aspx");
                    return;
                }

                HScode.Value = sessionState;
                HDcode.Value = sessionDistrict;
                Hyr.Value = year;
                Hdeptcode.Value = parsedDept.ToString();
                Hofficecode.Value = parsedOffice.ToString();
                hcat.Value = parsedCategory.ToString();
                HTalukcode.Value = talukCode;

                GridView1.DataSourceID = "SqlDataSource1";
                GridView1.DataBind();
                AssignCSRFToken();
            }
            else
            {
                AssignCSRFToken();
            }
        }

        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType != DataControlRowType.DataRow)
                return;

            int statusColumnIndex = e.Row.Cells.Count - 1;
            string status = Convert.ToString(DataBinder.Eval(e.Row.DataItem, "Status"));

            e.Row.Cells[statusColumnIndex].CssClass = "pgc-status-cell";
            if (String.Equals(status, "Pending", StringComparison.OrdinalIgnoreCase))
                e.Row.Cells[statusColumnIndex].CssClass += " pgc-status-pending";
            else if (String.Equals(status, "Closed", StringComparison.OrdinalIgnoreCase))
                e.Row.Cells[statusColumnIndex].CssClass += " pgc-status-closed";
        }

        protected void Link_Print_Click(object sender, EventArgs e)
        {
            Session["ctrl"] = GridView1;
            ClientScript.RegisterStartupScript(
                GetType(),
                "printPendencyDetails",
                "window.open('Print.aspx','PrintMe','width=1100,height=800,scrollbars=1');",
                true);
        }

        protected void Cmd_Back_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/PGCCellReports/Pendency_AllDept_Rep.aspx");
        }
    }
}