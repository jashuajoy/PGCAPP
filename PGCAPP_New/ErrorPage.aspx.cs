using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New
{
    public partial class ErrorPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Label1.Text = "PGC Application  is Experincing Technical Difficulties Contact Administrator.";
            Object errno = Session["ErrNo"];

            Label2.Text=  "Error No.:" + errno?.ToString();
            Session.Contents.RemoveAll();
            Session.Abandon();
            Session.Clear();
        }
    }
}