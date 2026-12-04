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
            Label2.Text=  "Error No.:" + Session["ErrNo"].ToString();
            Session.Contents.RemoveAll();
            Session.Abandon();
            Session.Clear();
        }
    }
}