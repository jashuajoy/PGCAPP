using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGCOfficers
{
    public partial class RemainderImgLetter : System.Web.UI.Page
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

            if (!IsPostBack)
            {
                try
                {
                    
                    //string ackno = EnCryptDecrypt.CryptorEngine.Decrypt(Request["AckNo"].ToString().Replace(" ", "+"), true).ToString();
                    //string docno = EnCryptDecrypt.CryptorEngine.Decrypt(Request["docno"].ToString().Replace(" ", "+"), true).ToString();
                    string pgc_no = EnCryptDecrypt.CryptorEngine.Decrypt(Request["pgc_no"].ToString().Replace(" ", "+"), true);
                    string scanned_image_path = EnCryptDecrypt.CryptorEngine.Decrypt(Request["scanned_image_path"].ToString().Replace(" ", "+"), true);
                    string scanned_image_type = EnCryptDecrypt.CryptorEngine.Decrypt(Request["scanned_image_type"].ToString().Replace(" ", "+"), true);

                    //Response.Write("pgc_no=" + pgc_no + "<br>");
                    //Response.Write("scanned_image_path=" + scanned_image_path + "<br>");
                    //Response.Write("scanned_image_type=" + scanned_image_type + "<br>");
                    //string filename = getFileName(ackno, docno);

                    //string filepath = ConfigurationManager.AppSettings["PGCFilesPath"] + filename;
                    string filepath = scanned_image_path + scanned_image_type;
                    //Response.Write("filepath=" + filepath + "<br>");
                    if ((filepath.Length > 1 && File.Exists(filepath) && !(filepath.IndexOfAny(Path.GetInvalidPathChars()) > -1)))
                    {

                        Response.ContentType = "application/pdf";
                        //Response.AddHeader("Content-Disposition", ("attachment;filename=\"" + (filepath + "\"")));                     
                        Response.AddHeader("Content-Disposition", ("attachment;filename=\"" + pgc_no + ".pdf" + "\""));
                        Response.TransmitFile(filepath);
                        //  Response.End()
                        HttpContext.Current.Response.Flush();
                        //  Sends all currently buffered output to the client.
                        HttpContext.Current.Response.SuppressContent = true;
                        HttpContext.Current.ApplicationInstance.CompleteRequest();
                        // Causes ASP.NET to bypass all events and filtering in the HTTP pipeline chain of execution and directly execute the EndRequest event.

                    }
                }               
                catch (Exception ex)
                {
                    MyErrors err1 = new MyErrors();
                    string a = "USER NAME: " + Session["loginid"].ToString() + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
                    string errno = err1.Err_Insert(a);
                    Session["ErrNo"] = errno;
                    Response.Redirect("~/ErrorPage.aspx");
                }
                AssignCSRFToken();
            }
            if (IsPostBack == false)
            {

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
    }
}