using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGCStateAdm
{
    public partial class StateAdmSite : System.Web.UI.MasterPage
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
            if (IsPostBack == false)
            {
                Session.LCID = 2057;
                Session["ParentURL"] = Request.Url.Host;
                Label1.Text = "Department: " + Session["Deptname"].ToString();
                Label2.Text = "Office: " + Session["Officename"].ToString();
                Label3.Text = "Last Login Attempt: " + Session["lastlogintime"].ToString();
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
        protected void LinkButton5_Click(object sender, EventArgs e)
        {
            //Response.Redirect("SendGrievance.aspx");
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            // Response.Redirect("Login.aspx");
        }
    }
}