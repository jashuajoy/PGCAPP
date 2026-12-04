using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using NReco.PdfGenerator;
using iTextSharp.text.pdf;
using iTextSharp.text;
using iTextSharp.text.pdf.security;
using System.Security.Cryptography;
using System.Configuration;
using System.Text;
using System.IO;
using System.Text.RegularExpressions;




namespace PGCAPP_New
{
    public partial class esign2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        private void PostDataToServer(string esignXML)
        {
            // Response.Redirect("fromReturnESign.aspx", false);
            string url = System.Configuration.ConfigurationManager.AppSettings["ESignServicesURL"].ToString(); //https://esignservices.karnataka.gov.in/frmesign.aspx
            Response.Clear();
            var sb = new System.Text.StringBuilder();
            sb.Append("<html>");
            sb.AppendFormat("<body onload='document.forms[0].submit()'>");
            sb.AppendFormat("<form action='{0}' method='post'>", url);
            sb.AppendFormat("<input type='hidden' name='msg' value='{0}'>", esignXML);
            sb.Append("</form>");
            sb.Append("</body>");
            sb.Append("</html>");
            Response.Write(sb.ToString());
            Response.End();

        }





        private string GeteSignHashXML(string userId, string password, string departmentCode, string eTokenNo, int serviceId, string aadharHolderName, string hash, string responseURL, string transactionNo, string authMode)
        {
            string strXML = "<esigndata><departmentcode>T_DEPARTMENTCODE</departmentcode><serviceid>T_SERVICEID</serviceid><userid>T_USERID</userid><password>T_PASSWORD</password><hash>T_HASH</hash><etokenno>T_ETOKEN</etokenno><aadharholdername>T_AADHARHOLDERNAME</aadharholdername><responseurl>T_RESPONSEURL</responseurl><transactionno>T_TRANSACTIONNO</transactionno><authmode>T_AUTHMODE</authmode></esigndata>";
            AESUtils objCrypt = new AESUtils();
            strXML = strXML.Replace("T_DEPARTMENTCODE", departmentCode);
            strXML = strXML.Replace("T_USERID", objCrypt.EncryptStringAES(userId));
            strXML = strXML.Replace("T_PASSWORD", objCrypt.EncryptStringAES(password));
            if (eTokenNo != "")
                strXML = strXML.Replace("T_ETOKEN", objCrypt.EncryptStringAES(eTokenNo));
            else
                strXML = strXML.Replace("T_ETOKEN", "");
            strXML = strXML.Replace("T_TRANSACTIONNO", transactionNo);
            strXML = strXML.Replace("T_SERVICEID", serviceId.ToString());
            strXML = strXML.Replace("T_AADHARHOLDERNAME", aadharHolderName);
            strXML = strXML.Replace("T_HASH", hash);
            strXML = strXML.Replace("T_RESPONSEURL", responseURL);
            strXML = strXML.Replace("T_AUTHMODE", authMode);
            return Convert.ToBase64String(System.Text.UTF8Encoding.UTF8.GetBytes(strXML));
        }



        private string GetPDFHash(string pdfFilePath, string tmpPath)
        {
            //Start generating PDF Hash
            string pdfHash = "";
            string outFile = Guid.NewGuid().ToString() + ".pdf";
            Session["SignedFileName"] = outFile;
            PdfReader reader = new PdfReader(pdfFilePath);
            string timeStamp = DateTime.Now.ToString("yyyy-MM-ddTHH:mm:ss");
            FileStream OutputStream = new FileStream(Path.Combine(tmpPath, outFile), FileMode.CreateNew);

            PdfStamper Stamper = PdfStamper.CreateSignature(reader, OutputStream, '\0');
            PdfSignatureAppearance appearance = Stamper.SignatureAppearance;
            appearance.SignatureCreator = "Bharatraj";
            appearance.Reason = "Digitally Signed";
            appearance.SignDate = Convert.ToDateTime(timeStamp).AddMinutes(1);
            appearance.Acro6Layers = false;

            appearance.SetVisibleSignature(new iTextSharp.text.Rectangle(100, 100, 300, 200), reader.NumberOfPages, "sig");
            int contentEstimated = 8192;
            Dictionary<PdfName, int> exc = new Dictionary<PdfName, int>();
            exc[PdfName.CONTENTS] = contentEstimated * 2 + 2;

            PdfSignature dic = new PdfSignature(PdfName.ADOBE_PPKLITE, PdfName.ADBE_PKCS7_DETACHED);
            Font font = new Font();
            font.Size = 10;
            font.SetFamily("Helvetica");
            font.SetStyle("italic");
            appearance.Layer2Font = font;

            appearance.CertificationLevel = iTextSharp.text.pdf.PdfSignatureAppearance.NOT_CERTIFIED;
            appearance.Image = null;

            dic.Reason = appearance.Reason;
            dic.Location = appearance.Location;
            dic.Contact = appearance.Contact;
            dic.Date = new PdfDate(appearance.SignDate);
            appearance.CryptoDictionary = dic;
            appearance.PreClose(exc);
            pdfHash = CreatePDFSha256Hash(appearance.GetRangeStream());
            Session["Stamper"] = Stamper;
            Session["OutputStream"] = OutputStream;
            Session["reader"] = reader;
            Session["sap"] = appearance;
            return pdfHash;
        }
        public string CreatePDFSha256Hash(Stream StreamToHash)
        {
            StringBuilder Sb = new StringBuilder();
            using (SHA256 hash = SHA256Managed.Create())
            {
                Byte[] result = hash.ComputeHash(StreamToHash);

                foreach (Byte b in result)
                    Sb.Append(b.ToString("x2"));
            }
            return Sb.ToString();
        }

        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            if (hdnHtml.Value.Length > 0)
            {
                string text = hdnHtml.Value;// System.Text.Encoding.ASCII.GetString(Convert.FromBase64String(hdnHtml.Value));
                int mod4 = text.Length % 4;
                if (mod4 > 0)
                {
                    text += new string('=', 4 - mod4);
                }
                byte[] data = Convert.FromBase64String(text);
                text = Encoding.UTF8.GetString(data);
                //Console.WriteLine(decodedString);


                string PageType = "Portrait";

                var pdfDoc = new NReco.PdfGenerator.HtmlToPdfConverter(); //created an object of HtmlToPdfConverter class.
                pdfDoc.CustomWkHtmlArgs = " --load-media-error-handling ignore ";

                if (string.IsNullOrEmpty(PageType))

                    pdfDoc.Orientation = PageOrientation.Default;  //setting orientation.

                else
                {

                    if (PageType == "Landscape")

                        pdfDoc.Orientation = PageOrientation.Landscape;

                    else

                        pdfDoc.Orientation = PageOrientation.Portrait;

                }



                pdfDoc.Size = NReco.PdfGenerator.PageSize.A4;   //8.27 in × 11.02 in //Page Size

                PageMargins pageMargins = new PageMargins();     //Margins in mm

                pageMargins.Bottom = 10;

                pageMargins.Left = 05;

                pageMargins.Right = 05;

                pageMargins.Top = 10;



                pdfDoc.Margins = pageMargins;                      //margins added to PDF.



                pdfDoc.PageFooterHtml = "";



                //for setting background image

                //  text = text.Replace("<body>", "<body background=\"..\\Images\\viewonly.png\">");



                //fnfilesave("converting html to pdf");

                var pdfBytes = pdfDoc.GeneratePdf(text);

                string userId = "esignssp";
                string password = "RZG@6ygUUC";

                int departmentCode = 35;
                int serviceId = 1;
                string esignxml = "";
                string txnNo = Guid.NewGuid().ToString();
                string returnURL = System.Configuration.ConfigurationManager.AppSettings["ReturnURL"].ToString(); //frmReturn.aspx
                string newFileName = "temp" + Guid.NewGuid() + ".pdf";
                string path = Server.MapPath("~/App_Data/Data/") + newFileName;

                File.WriteAllBytes(path, pdfBytes);
                string AadhaarName = "nkd";

                string txtHash = GetPDFHash(path, Server.MapPath("~/App_Data/Data/"));
                esignxml = GeteSignHashXML(userId, password, departmentCode.ToString(), "", serviceId, AadhaarName, txtHash, returnURL, txnNo, "1");
                PostDataToServer(esignxml);

                //File.Delete(path);

            }
        }
    }
}