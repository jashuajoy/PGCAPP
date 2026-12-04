using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New
{
    public partial class Logout : System.Web.UI.Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            
            try
            {
                Session.Clear();
                Session.Abandon();
                Session.RemoveAll();
                if (Request.Cookies["ASP.NET_SessionId"] != null)
                {
                    Response.Cookies["ASP.NET_SessionId"].Expires = DateTime.Now.AddMonths(-20);
                    Response.Cookies["ASP.NET_SessionId"].Value = string.Empty;
                    Response.Cookies.Add(new System.Web.HttpCookie("ASP.NET_SessionId", string.Empty));
                }
                if (Request.Cookies["AuthToken"] != null)
                {
                    Response.Cookies["AuthToken"].Value = string.Empty;
                    Response.Cookies["AuthToken"].Expires = DateTime.Now.AddMonths(-20);
                    Response.Cookies.Add(new System.Web.HttpCookie("AuthToken", string.Empty));
                }
                SHA512 sha = SHA512Managed.Create();
                string guid2 = Guid.NewGuid().ToString();
                byte[] hash2 = sha.ComputeHash(Encoding.UTF8.GetBytes(guid2));
                StringBuilder result2 = new StringBuilder();
                for (int i = 0; i < hash2.Length; i++)
                {
                    result2.Append(hash2[i].ToString("x2"));
                }
                Session["AuthToken"] = result2.ToString();
               
                Response.Cookies.Add(new HttpCookie("AuthToken", string.Empty));
            }
            catch (Exception ex)
            {
                MyErrors err1 = new MyErrors();
                string a = "USER NAME: NA"  + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
                string errno = err1.Err_Insert(a);
                Session["ErrNo"] = errno;
                Response.Redirect("~/ErrorPage.aspx");
            }
        }
    }
}