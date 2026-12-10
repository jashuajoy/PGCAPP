using System;
using System.Configuration;
using System.Web;
using System.Web.UI;

namespace PGCAPP_New.PGC
{
    public partial class PGCMainpage : Page
    {
        private void AssignCSRFToken()
        {
            string csrfToken = Guid.NewGuid().ToString("N");
            string pageName = System.IO.Path.GetFileName(Request.Url.AbsolutePath);
            string sessionKey = pageName + "_ID";

            Session[sessionKey] = csrfToken;
            hidCSRF.Value = csrfToken;
        }

        private void RedirectToSessionExpired()
        {
            Session.Clear();
            Response.Redirect("~/sessionexpires.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            bool isAuthenticated = Session["isAuthenticated"] != null &&
                String.Equals(Convert.ToString(Session["isAuthenticated"]), "True", StringComparison.OrdinalIgnoreCase);
            HttpCookie authCookie = Request.Cookies["AuthToken"];

            if (!isAuthenticated || Session["loginid"] == null || Session["AuthToken"] == null ||
                authCookie == null ||
                !String.Equals(Convert.ToString(Session["AuthToken"]), authCookie.Value, StringComparison.Ordinal))
            {
                RedirectToSessionExpired();
                return;
            }

            if (Session["Statecode"] == null || Session["Distcode"] == null || Session["Utype"] == null)
            {
                RedirectToSessionExpired();
                return;
            }

            // This landing page is reserved for the PGC user role (Utype 3).
            if (!String.Equals(Convert.ToString(Session["Utype"]), "3", StringComparison.Ordinal))
            {
                RedirectToSessionExpired();
                return;
            }

            string parentUrl = Convert.ToString(Session["ParentURL"]);
            string configuredParentUrls = ConfigurationManager.AppSettings["ParentURL"];

            if (String.IsNullOrWhiteSpace(parentUrl) || String.IsNullOrWhiteSpace(configuredParentUrls) ||
                configuredParentUrls.IndexOf(parentUrl, StringComparison.OrdinalIgnoreCase) < 0)
            {
                RedirectToSessionExpired();
                return;
            }

            AssignCSRFToken();
        }
    }
}
