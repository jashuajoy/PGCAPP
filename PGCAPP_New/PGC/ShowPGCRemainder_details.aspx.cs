using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGC
{
    public partial class ShowPGCRemainder_details : System.Web.UI.Page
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
                Session.LCID = 2057;
                DDL_State.DataSourceID = "SqlDataSource1";
                DDL_State.DataBind();
                DDL_State.SelectedValue = Server.HtmlEncode(Session["Statecode"].ToString());
                DDL_State.Enabled = false;
                DDL_District.DataSourceID = "SqlDataSource2";
                DDL_District.DataBind();
                DDL_District.SelectedValue = Server.HtmlEncode(Session["Distcode"].ToString());
                DDL_District.Enabled = false;
                //Cmd_Excel.Enabled = false;
                Session.LCID = 2057;
                Hyear.Value = "0";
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

        protected void Cmd_Show_Click(object sender, EventArgs e)
        {

            if (DDL_District.SelectedValue == "0" || DDL_State.SelectedValue == "0")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select State/District ....')", true);
                return;
            }

            GridView1.DataSourceID = "SqlDataSource4";
            GridView1.DataBind();
            if (GridView1.Rows.Count == 0)
            { 
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Data Not Available ....')", true);
                return;
            }
        }


       

        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.Header)
            {
                e.Row.Cells[0].Text = "Department";
                e.Row.Cells[0].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[1].Text = "Office";
                e.Row.Cells[1].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[2].Text = "PGC No.";
                e.Row.Cells[2].HorizontalAlign = HorizontalAlign.Center;
                e.Row.Cells[3].Text = "Remainder No.";
                e.Row.Cells[3].HorizontalAlign = HorizontalAlign.Center;
                e.Row.Cells[4].Text = "Rem Date";
                e.Row.Cells[4].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[5].Text = "Remarks";
                e.Row.Cells[5].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[6].Text = "PGC Name";
                e.Row.Cells[6].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[7].Text = "PGC Date";
                e.Row.Cells[7].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[8].Text = "PGC Subject";
                e.Row.Cells[8].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[9].Text = "PGC Status";
                e.Row.Cells[9].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[10].Visible = false; //file path
                e.Row.Cells[11].Visible = false;  //file type
            }
            else if (e.Row.RowType == DataControlRowType.DataRow)
            {
                e.Row.Cells[0].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[1].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[2].HorizontalAlign = HorizontalAlign.Center;
                e.Row.Cells[3].HorizontalAlign = HorizontalAlign.Center;
                e.Row.Cells[4].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[5].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[6].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[7].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[8].HorizontalAlign = HorizontalAlign.Left;
                e.Row.Cells[9].HorizontalAlign = HorizontalAlign.Left;
                //we need to convert hyperlink field to template field for this to implement
                HyperLink link = (HyperLink)(e.Row.FindControl("HyperLink1"));

                if (e.Row.Cells[11].Text != ".pdf")
                {
                    link.Text = "No File";
                    link.Enabled = false;
                }
                else
                {
                    string url = "~/PGCOfficers/RemainderImgLetter.aspx?pgc_no=" + EnCryptDecrypt.CryptorEngine.Encrypt(e.Row.Cells[2].Text, true) + "&scanned_image_path=" + EnCryptDecrypt.CryptorEngine.Encrypt(ConfigurationManager.AppSettings["RemainderFilesPath"] + e.Row.Cells[10].Text, true) + "&scanned_image_type=" + EnCryptDecrypt.CryptorEngine.Encrypt(e.Row.Cells[11].Text, true);
                    //Response.Write("Url=" + url + "<br>");
                    //Response.Write("Url=" + (url != null) + "<br>");
                    //Response.Write("Url LEngth" + url.Length + "<br>");
                    //Response.Write("Url contains=" + url.Contains("PGCOfficers/RemainderImgLetter.aspx?pgc_no=") + "<br>");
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
                e.Row.Cells[10].Visible = false;  //file path
                e.Row.Cells[11].Visible = false; //file type
            }
        }

    }
}