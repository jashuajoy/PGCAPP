using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGCCellReports
{
    public partial class Abs_Pendency_AllDept_Rep_Details : System.Web.UI.Page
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
            Page_Token = "PGCCell_" + page_name + "_ID";

            // Assign the CSRF token  to the session variable.
            Session[Page_Token] = CSRF_Token;

            //Finally assign the CSRF token to a hidden field
            hidCSRF.Value = CSRF_Token;
        }


        protected void Page_PreInit(object sender, EventArgs e)
        {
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
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["loginid"] == null || Session["AuthToken"] == null ||
                Request.Cookies["AuthToken"] == null ||
                !Session["AuthToken"].ToString().Equals(Request.Cookies["AuthToken"].Value) ||
                Session["Statecode"] == null || Session["Distcode"] == null ||
                Session["Utype"] == null || Session["Utype"].ToString() != "3" ||
                Session["ParentURL"] == null ||
                !System.Configuration.ConfigurationManager.AppSettings["ParentURL"].ToString()
                    .Contains(Convert.ToString(Session["ParentURL"])))
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
                return;
            }

            if (!IsPostBack)
            {
                Session.LCID = 2057;

                // Never trust the state/district supplied by the link.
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
                    parsedCategory < 1 || parsedCategory > 8)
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
            if (e.Row.RowType == DataControlRowType.Header)
            {
                e.Row.Cells[0].Visible = false;
                e.Row.Cells[1].Visible = false;
                e.Row.Cells[5].Visible = false;
            }
            else if (e.Row.RowType == DataControlRowType.DataRow)
            {
                e.Row.Cells[0].Visible = false;
                e.Row.Cells[1].Visible = false;
                e.Row.Cells[5].Visible = false;

            }
        }

        protected void Link_Print_Click(object sender, EventArgs e)
        {
            //System.Threading.Thread.Sleep(3000);
            Session["ctrl"] = GridView1;
            ClientScript.RegisterStartupScript(this.GetType(), "onclick", "<script language=javascript>window.open('Print.aspx','PrintMe','width=500px,scrollbars=1');</script>");
            //ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:window.close('PrintAck.aspx')", true);
        }

        protected void Cmd_Back_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/PGCCellReports/Pendency_AllDept_Rep.aspx");
        }
    }
}