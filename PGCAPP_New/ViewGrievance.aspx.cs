using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New
{
    public partial class ViewGrievance : System.Web.UI.Page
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

        protected void Page_Load(object sender, EventArgs e)
        {
            Response.ContentEncoding = new System.Text.UTF8Encoding(false);
            Response.Charset = "utf-8";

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


                string thpgcno;
                thpgcno = Request["pgc_no"];
                if (Regex.IsMatch(thpgcno, "^[a-zA-Z0-9]*$"))
                    HPGCno.Value = thpgcno;
                else
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check PGC No. ....')", true);
                    return;
                }


                if (HPGCno.Value.ToString() == "" || HPGCno.Value.ToString().Length != 14)
                {
                    DetailsView1.DataSourceID = "";
                    DetailsView1.DataBind();
                    GridViewActionHistory.DataSourceID = "";
                    GridViewActionHistory.DataBind();
                }
                else
                {
                    DetailsView1.DataSourceID = "SqlDataSource1";
                    DetailsView1.DataBind();

                    GridViewActionHistory.DataSourceID = "SqlDataSourceActionHistory";
                    GridViewActionHistory.DataBind();
                }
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

        protected void Link_Print_Click(object sender, EventArgs e)
        {
            //System.Threading.Thread.Sleep(3000);
            Session["ctrl"] = DetailsView1;
            ClientScript.RegisterStartupScript(this.GetType(), "onclick", "<script language=javascript>window.open('PGCReports/Print.aspx','PrintMe','width=500px,scrollbars=1');</script>");
            //ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:window.close('PrintAck.aspx')", true);
        }

        protected void Cmd_Close_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Login.aspx");
        }
    }
}