using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGC
{
    public partial class SendSMS : System.Web.UI.Page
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
            if (Session["loginid"] == null || Session["AuthToken"] == null || Request.Cookies["AuthToken"] == null
               || !Session["AuthToken"].ToString().Equals(Request.Cookies["AuthToken"].Value))
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
            }
            if (Session["Statecode"] == null || Session["Distcode"] == null)
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
            }
            if (Session["Utype"].ToString() == "2" || Session["Utype"].ToString() == "4" || Session["Utype"].ToString() == "5" || Session["Utype"].ToString() == "6")
            {
                Session.Clear();
                Response.Redirect("~/sessionexpires.aspx");
            }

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
                Label4.Text = "";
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

     
       
             
        protected void Button2_Click(object sender, EventArgs e)
        {
            if (txt_mobilenos.Text.Length == 0 || txt_msg.Text.Length == 0)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Mobile No. or Message ')", true);
                return;
            }

            string Username = System.Configuration.ConfigurationManager.AppSettings["SMSUsername"].ToString();
            string Password = System.Configuration.ConfigurationManager.AppSettings["SMSPassword"].ToString();
            string Senderid = System.Configuration.ConfigurationManager.AppSettings["SMSSenderID"].ToString();
            string MobileNos = txt_mobilenos.Text;
            string SMSKey = System.Configuration.ConfigurationManager.AppSettings["SMSServiceKey"].ToString();
            string SMSTemplateID1 = "1107161726494149691";

            string Message = txt_msg.Text + ",ಜಿಲ್ಲಾ ಆಡಳಿತ, ಬೀದರ್";
            SMSHttpPostClient sms = new SMSHttpPostClient();
            string SMSResult = sms.sendUnicodeSMS(Username, Password, Senderid, MobileNos, Message, SMSKey, SMSTemplateID1);
            //Response.Write("result= " + SMSResult + "<br>");
            //Response.Write("Message= " + Message + "<br>");

            if (SMSResult.Substring(0, 3).ToString() == "402")
            {
                Label4.Text = SMSResult + " SMS Sent Successfully ..."; ;
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('SMS Sent')", true);
                return;
            }
            else
            {
                Label4.Text = SMSResult + " SMS Not Sent ...";
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('SMS not Sent')", true);
                return;
            }
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            if (txt_mobilenos.Text.Length == 0 || txt_msg.Text.Length == 0)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Message or Mobile No. ...')", true);
                return;
            }
            string Username = System.Configuration.ConfigurationManager.AppSettings["SMSUsername"].ToString();
            string Password = System.Configuration.ConfigurationManager.AppSettings["SMSPassword"].ToString();
            string Senderid = System.Configuration.ConfigurationManager.AppSettings["SMSSenderID"].ToString();
            string MobileNos = txt_mobilenos.Text;
            string SMSKey = System.Configuration.ConfigurationManager.AppSettings["SMSServiceKey"].ToString();
            string SMSTemplateID = "1107161726486364455";

            string Message = txt_msg.Text + ", District Administration, Bidar";

            SMSHttpPostClient sms = new SMSHttpPostClient();
            string SMSResult = sms.sendBulkSMS(Username, Password, Senderid, MobileNos, Message, SMSKey, SMSTemplateID);

            
            if (SMSResult.Substring(0, 3).ToString() == "402")
            {
                Label4.Text = SMSResult + " SMS Sent Successfully ...";
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('SMS Sent')", true);
                return;
            }
            else
            {
                Label4.Text = SMSResult + " SMS Not Sent ..."; ;
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('SMS not Sent')", true);
                return;
            }
        }
    }
}