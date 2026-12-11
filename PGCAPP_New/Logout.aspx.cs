using System;
using System.Web;
using System.Text;
using System.Web.UI;

namespace PGCAPP_New
{
    public partial class Logout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Explicitly declare UTF-8 so Kannada text is decoded consistently.
            Response.ContentType = "text/html";
            Response.ContentEncoding = Encoding.UTF8;
            Response.Charset = "utf-8";

            // The sign-out page must not be served from an authenticated cache.
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
            Response.Cache.SetExpires(DateTime.UtcNow.AddYears(-1));

            // Remove server-side authentication state.
            if (Session != null)
            {
                Session.Clear();
                Session.RemoveAll();
                Session.Abandon();
            }

            // Expire both cookies using the application's path so the browser
            // removes the same cookies that were issued during login.
            ExpireCookie("ASP.NET_SessionId");
            ExpireCookie("AuthToken");
        }

        private void ExpireCookie(string cookieName)
        {
            string cookiePath = Request.ApplicationPath;

            if (string.IsNullOrEmpty(cookiePath))
                cookiePath = "/";

            HttpCookie expiredCookie = new HttpCookie(cookieName, string.Empty);
            expiredCookie.Expires = DateTime.UtcNow.AddDays(-1);
            expiredCookie.Path = cookiePath;
            expiredCookie.HttpOnly = true;
            expiredCookie.Secure = Request.IsSecureConnection;

            Response.Cookies.Set(expiredCookie);
        }
    }
}
