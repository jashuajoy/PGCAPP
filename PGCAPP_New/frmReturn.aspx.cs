using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml;
using iTextSharp.text.pdf;
using System.IO;
using System.Data.SqlClient;
using System.Data;

namespace PGCAPP_New
{
    public partial class frmReturn : System.Web.UI.Page
    {
        string IP;
        protected void Page_Load(object sender, EventArgs e)
        {
            // SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["BIDCCMSDBCon"].ConnectionString);
            try
            {
                // Response.Write("Helloo Esig");
                // AttachSignature(Request.Form["msg"].ToString());
                Response.Write(Request.Form["msg"].ToString());
                esignsucs.Visible = true;
                //update esign done in profile

                //IP = Common.GetUserIP(Request);

                //LoginDetails = new Common.LoginDetails();
                //if (Session["ValidLogin"] != null)
                //{
                //    LoginDetails = (Common.LoginDetails)(Session["ValidLogin"]);
                //    if (!IsPostBack)
                //    {
                //    }
                //}
                //else
                //{
                //    Response.Redirect("~/HomePage.aspx", false);
                //}

                //List<SqlParameter> listparams = new List<SqlParameter>();
                //listparams.Add(new SqlParameter("@Student_Id", LoginDetails.Student_UserId));
                //listparams.Add(new SqlParameter("@added_ip", IP));

                //save the pdf into db
                string outFile = Session["SignedFileName"].ToString();
                FileStream fStream = File.OpenRead(Server.MapPath("~/App_Data/Data/" + outFile));
                byte[] contents = new byte[fStream.Length];

                fStream.Read(contents, 0, (int)fStream.Length);

                fStream.Close();

                //listparams.Add(new SqlParameter("@esign_doc", contents));
                ////Response.Write("Pdf File Save in Dab");

                //sh.ExecuteDataSet("usp_updateEsign", listparams.ToArray());
                //if (con.State != ConnectionState.Open)
                //{
                //    con.Open();
                //}
                //if (Session["update"].ToString() == ViewState["update"].ToString())
                //{
                //    Session["update"] = Server.UrlEncode(System.DateTime.Now.ToString());
                //    SqlCommand sqlcom = new SqlCommand();
                //    sqlcom.CommandType = CommandType.StoredProcedure;
                //    sqlcom.CommandText = "Esign_Insert";
                //    sqlcom.Connection = con;
                //    sqlcom.Parameters.Add(new SqlParameter("@ImageFile", SqlDbType.VarBinary)).Value = contents;
                //    sqlcom.ExecuteNonQuery();
                //}
            }
            catch (Exception ex)
            {
                esignsucs.Visible = false;
                divmessage.Visible = true;
                lblmessage.Text = ex.Message + ex.StackTrace;
                //txtSignature.Text = ex.Message + txtSignature.Text;
                //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "document.getElementById('ContentPlaceHolder1_modalbody').innerHTML='Some thing went wrong. Please contact Admin';Confirm();", true);
                //modalheader.Attributes.Add("class", "modal-header alert-danger");
                return;
            }
        }
        private void AttachSignature(string esignxml)
        {
            try
            {


                string signature = System.Text.UTF8Encoding.UTF8.GetString(Convert.FromBase64String(esignxml));
                XmlDocument xmlDoc = new XmlDocument();
                xmlDoc.LoadXml(signature);
                XmlNodeList elemList = xmlDoc.GetElementsByTagName("EsignResp");
                string sig = elemList[0].ChildNodes[1].InnerText;

                //Start generating PDF Hash
                PdfStamper Stamper = (PdfStamper)Session["Stamper"];
                PdfSignatureAppearance appearance = (PdfSignatureAppearance)Session["sap"];
                FileStream OutputStream = (FileStream)Session["OutputStream"];
                PdfReader reader = (PdfReader)Session["reader"];
                byte[] sigbytes = Convert.FromBase64String(sig);
                byte[] paddedSig = new byte[8192];
                Array.Copy(sigbytes, 0, paddedSig, 0, sigbytes.Length);
                PdfDictionary dic2 = new PdfDictionary();
                dic2.Put(PdfName.CONTENTS, new PdfString(paddedSig).SetHexWriting(true));
                appearance.Close(dic2);

                OutputStream.Close();
                reader.Close();
                //string tmpPath = Server.MapPath("~/Temp/");
                //string outFile = "123".ToString();

                //Response.AppendHeader("content-disposition", "attachment; filename=signedpdfnew.pdf");
                //Response.ContentType = "pdf";
                //Response.BinaryWrite(System.IO.File.ReadAllBytes(Path.Combine(tmpPath, outFile)));
                //Response.End();

            }
            catch (Exception ex)
            {
                esignsucs.Visible = false;
                divmessage.Visible = true;
                lblmessage.Text = ex.Message + ex.StackTrace;
                //txtSignature.Text = ex.Message + txtSignature.Text;
                //ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "script", "document.getElementById('ContentPlaceHolder1_modalbody').innerHTML='Some thing went wrong. Please contact Admin';Confirm();", true);
                //modalheader.Attributes.Add("class", "modal-header alert-danger");
                return;
            }




        }

        protected void btnDownload_Click(object sender, EventArgs e)
        {
            string tmpPath = Server.MapPath("~/App_Data/Data/");
            string outFile = Session["SignedFileName"].ToString();
            Response.AppendHeader("content-disposition", "attachment; filename=signedpdfnew.pdf");
            Response.ContentType = "pdf";
            Response.BinaryWrite(System.IO.File.ReadAllBytes(Path.Combine(tmpPath, outFile)));
            Response.End();
        }
    }
}