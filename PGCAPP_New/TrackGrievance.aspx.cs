using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New
{
    public partial class TrackGrievance : System.Web.UI.Page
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
                Panel2.Visible = false;
                GridView1.DataSourceID = "";
                Link_Print.Enabled = false;
                txt_PGCNo.Enabled = true;
                txt_PGCNo.Text = "";
                txt_Captcha.Enabled = true;
                txt_Captcha.Text = "";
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

        protected void Cmd_Submit_Click(object sender, EventArgs e)
        {
            //System.Threading.Thread.Sleep(3000);
            //ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Process Completed..')", true);
            if (txt_PGCNo.Text.Length != 14)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check Your PGC No.  ....')", true);
                return;
            }
            else if (!CheckSpecialChars.checkAlphanumerics(txt_PGCNo.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('PGC No. should not contain Special Characters ....')", true);
                return;
            }
            else if (txt_Captcha.Text.Length == 0 || txt_Captcha.Text != Session["CaptchaText"].ToString())
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Check your Captcha ....')", true);
                return;
            }
            else if (!CheckSpecialChars.checkAlphanumerics(txt_Captcha.Text))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Captcha. should not contain Special Characters ....')", true);
                return;
            }
            else
            {
                //ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Success ....')", true);
                //return;
                Panel2.Visible = true;
                DetailsView1.DataSourceID = "sqldatasource1";
                DetailsView1.DataBind();

                GridView1.DataSourceID = "SqlDataSource2";
                GridView1.DataBind();

                if (DetailsView1.Rows.Count < 1)
                {
                    Link_Print.Enabled = false;
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('This is not a valid PGC No ....')", true);
                }
                else
                { Link_Print.Enabled = true; }
           

            }

        }

        protected void Cmd_Close_Click(object sender, EventArgs e)
        {
            //System.Threading.Thread.Sleep(3000);
            //ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Close Completed..')", true);
            Response.Redirect("Login.aspx");
        }

        protected void Link_Print_Click(object sender, EventArgs e)
        {
            //System.Threading.Thread.Sleep(3000);
            Session["ctrl"] = DetailsView1;
            ClientScript.RegisterStartupScript(this.GetType(), "onclick", "<script language=javascript>window.open('PGCReports/Print.aspx','PrintMe','width=500px,scrollbars=1');</script>");
            //ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:window.close('PrintAck.aspx')", true);
        }

        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.Header)
            {
                e.Row.Cells[0].Text = "PGC No.";
                e.Row.Cells[0].HorizontalAlign = HorizontalAlign.Center;
                e.Row.Cells[1].Text = "Sl No.";
                e.Row.Cells[1].HorizontalAlign = HorizontalAlign.Center;
                e.Row.Cells[2].Text = "Action Taken";
                e.Row.Cells[2].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[3].Visible = false; //file path
                e.Row.Cells[4].Visible = false; //file type
            }
            else if (e.Row.RowType == DataControlRowType.DataRow)
            {
                e.Row.Cells[0].HorizontalAlign = HorizontalAlign.Center;
                e.Row.Cells[1].HorizontalAlign = HorizontalAlign.Center;
                e.Row.Cells[2].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[3].Visible = false;
                e.Row.Cells[4].Visible = false;
                //we need to convert hyperlink field to template field for this to implement
                HyperLink link = (HyperLink)(e.Row.FindControl("HyperLink2"));
                if (e.Row.Cells[4].Text != ".pdf" || e.Row.Cells[4].Text == "&nbsp;")
                {
                    link.Text = "No File";
                    link.Enabled = false;
                }
                else
                {
                    string url = "~/PGCOfficers/RemainderImgLetter.aspx?pgc_no=" + EnCryptDecrypt.CryptorEngine.Encrypt(e.Row.Cells[0].Text, true) + "&scanned_image_path=" + EnCryptDecrypt.CryptorEngine.Encrypt(ConfigurationManager.AppSettings["ActionFilesPath"] + e.Row.Cells[3].Text, true) + "&scanned_image_type=" + EnCryptDecrypt.CryptorEngine.Encrypt(e.Row.Cells[4].Text, true);
                    if (url != null && url.Contains("PGCOfficers/RemainderImgLetter.aspx?pgc_no="))
                    {
                        link.Text = "Download";
                        link.NavigateUrl = url;
                        link.ImageUrl = "~/Imgs/pdfimg.png";
                        //link.Target = "_blank";
                    }
                    else
                    {
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('InValid pdf File ..')", true);
                    }
                }
            }
        }
    }
}