using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PGCAPP_New.PGCOfficers
{
    public partial class ImgLetter : System.Web.UI.Page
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
                    
                    string pgc_no = Request["pgc_no"];
                    string filepath = "";
                    //string scanned_image_type="";
                    //string scanned_image_path = EnCryptDecrypt.CryptorEngine.Decrypt(Request["scanned_image_path"].ToString().Replace(" ", "+"), true);
                    //string scanned_image_type = EnCryptDecrypt.CryptorEngine.Decrypt(Request["scanned_image_type"].ToString().Replace(" ", "+"), true);
                    //Response.Write("pgc_no=" + pgc_no + "<br>");
                    //Response.Write("scanned_image_path=" + scanned_image_path + "<br>");
                    //Response.Write("scanned_image_type=" + scanned_image_type + "<br>");
                    //string filename = getFileName(ackno, docno);

                    //string scanned_image_path = ConfigurationManager.AppSettings["PGCFilesPath"] + filename;
                    //string filepath = scanned_image_path + scanned_image_type;

                    if (CheckSpecialChars.checkAlphanumerics(pgc_no) && pgc_no.Length > 0 && Regex.IsMatch(pgc_no, "^[a-zA-Z0-9]+$"))
                    {
                        string fileqry = "select scanned_image_path, scanned_image_type from pgc_details where  pgc_no='" + pgc_no + "'";
                        using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                        {
                            SqlCommand cmd = new SqlCommand(fileqry, con);
                            cmd.CommandType = CommandType.Text;
                            con.Open();
                            SqlDataAdapter sda = new SqlDataAdapter(cmd);
                            DataSet dt = new DataSet();
                            dt.Clear();
                            sda.Fill(dt);
                            if (dt.Tables[0].Rows.Count > 0 && dt.Tables[0].Rows[0][1].ToString()==".pdf")
                            {
                                filepath = ConfigurationManager.AppSettings["PGCFilesPath"].ToString() + dt.Tables[0].Rows[0][0].ToString() + dt.Tables[0].Rows[0][1].ToString();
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
                            else
                            {
                                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Some Problem with File Path ..')", true);
                            }
                            // Response.Write("Officename=" + Session["Officename"].ToString() + "<br>");
                        }

                    }
                    else
                    {
                        Response.Redirect("~/nofile.htm");
                    }
                    
                }
                catch (System.Threading.ThreadAbortException ee)
                {
                }
                catch (Exception ex)
                {
                    MyErrors err1 = new MyErrors();
                    string a = "USER NAME: Public: "  + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
                    string errno = err1.Err_Insert(a);
                    Session["ErrNo"] = errno;
                    Response.Redirect("~/ErrorPage.aspx");
                }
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
    }
}