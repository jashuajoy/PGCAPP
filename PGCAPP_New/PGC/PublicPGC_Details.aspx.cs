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

namespace PGCAPP_New.PGC
{
    public partial class PublicPGC_Details : System.Web.UI.Page
    {
        PGCGen gen = new PGCGen();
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
                PGCno.Value = "0";
                Page.Form.Attributes.Add("enctype", "multipart/form-data");
                Session.LCID = 2057;
                DDL_Department.Enabled = false;
                DDL_Office.Enabled = false;
                txt_DPhone.Enabled = false;
                DDL_Priority.Enabled = false;
                DDL_Category.Enabled = false;
                txt_NDays.Enabled = false;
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

        protected void DDL_Office_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("Officer_MobileNo_Qry", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@Scode", SqlDbType.VarChar, 2).Value = DDL_State.SelectedValue;
                    cmd.Parameters.Add("@Dcode", SqlDbType.VarChar, 4).Value = DDL_District.SelectedValue;
                    cmd.Parameters.Add("@Deptcode", SqlDbType.SmallInt).Value = DDL_Department.SelectedValue;
                    cmd.Parameters.Add("@Officecode", SqlDbType.SmallInt).Value = DDL_Office.SelectedValue;
                    cmd.Parameters.Add("@GetMobileNo", SqlDbType.VarChar, 200).Direction = ParameterDirection.Output;
                    con.Open();
                    cmd.ExecuteNonQuery();
                    txt_DPhone.Text = cmd.Parameters["@GetMobileNo"].Value.ToString();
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

        }

        protected void DDL_Priority_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    SqlCommand cmd = new SqlCommand("Fetch_TimeBound_Qry", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@pcode", SqlDbType.SmallInt).Value = DDL_Priority.SelectedValue;

                    cmd.Parameters.Add("@TimeBoundDays", SqlDbType.SmallInt).Direction = ParameterDirection.Output;
                    con.Open();
                    cmd.ExecuteNonQuery();
                    txt_NDays.Text = cmd.Parameters["@TimeBoundDays"].Value.ToString();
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
        }


        protected void Cmd_Close_Click(object sender, EventArgs e)
        {
            Response.Redirect("PGCMainpage.aspx");
        }

        protected void Cmd_Forward_Click(object sender, EventArgs e)
        {
            if (DDL_Priority.SelectedValue == "0")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select Priority ....')", true);
                return;
            }
            else if (DDL_Category.SelectedValue == "0")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select Category ....')", true);
                return;
            }
            else if (DDL_Department.SelectedValue == "0")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select Department ....')", true);
                return;
            }
            else if (DDL_Office.SelectedValue == "0")
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('Select Office ....')", true);
                return;
            }
            else
            {
                try
                {
                    using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                    {
                        SqlCommand cmd = new SqlCommand("PublicPGCDetails_Update", con);
                        cmd.CommandType = CommandType.StoredProcedure;
                        cmd.Parameters.Add("@Pgcno", SqlDbType.VarChar, 14).Value = PGCno.Value;
                        cmd.Parameters.Add("@Actdet", SqlDbType.NVarChar, 3000).Value = "Forwarded from " + Session["Deptname"].ToString() + " - " + Session["Officename"].ToString() + " on " + DateTime.Now.ToString();
                        cmd.Parameters.Add("@Deptcode", SqlDbType.SmallInt).Value = DDL_Department.SelectedValue;
                        cmd.Parameters.Add("@Officecode", SqlDbType.SmallInt).Value = DDL_Office.SelectedValue;
                        cmd.Parameters.Add("@cat", SqlDbType.SmallInt).Value = DDL_Category.SelectedValue;
                        cmd.Parameters.Add("@priority", SqlDbType.SmallInt).Value = DDL_Priority.SelectedValue;
                        cmd.Parameters.Add("@TimeBoundDays", SqlDbType.SmallInt).Value = txt_NDays.Text;
                        cmd.Parameters.Add("@section", SqlDbType.SmallInt).Value = 0;
                        cmd.Parameters.Add("@createdby", SqlDbType.VarChar, 14).Value = Session["loginid"].ToString();
                        con.Open();
                        cmd.ExecuteNonQuery();  
                    }

                    // Inserts Success attempts into Login_Activity_Details
                    //using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                    //{
                    //    SqlCommand cmd = new SqlCommand("Login_Activity_Details_Insert", con);
                    //    cmd.CommandType = CommandType.StoredProcedure;
                    //    cmd.Parameters.Add("@Lid", SqlDbType.VarChar, 50).Value = Session["loginid"].ToString();
                    //    cmd.Parameters.Add("@activity_date", SqlDbType.DateTime).Value = DateTime.Now;
                    //    cmd.Parameters.Add("@activity_code", SqlDbType.SmallInt).Value = 10;
                    //    cmd.Parameters.Add("@Client_IP", SqlDbType.VarChar, 50).Value = gen.getIP();
                    //    cmd.Parameters.Add("@Client_MAC", SqlDbType.VarChar, 50).Value = gen.getMac();
                    //    cmd.Parameters.Add("@Action_On", SqlDbType.VarChar, 200).Value = "PGC Action of  " + PGCno.Value;

                    //    con.Open();
                    //    cmd.ExecuteNonQuery();
                    //}
                    //Login Activity Details History record                
                    string strActionOn = "PGC No. " + PGCno.Value + "Forwarded from " + Session["Deptname"].ToString() + " - " + Session["Officename"].ToString() + " has been forwarded to " + DDL_Office.SelectedItem.Text+ " on " + DateTime.Now.ToString();
                    gen.LoginActivityInsert(Session["loginid"].ToString(), 10, strActionOn);

                    string msg = "PGC No. " + PGCno.Value + " has been forwarded to " + DDL_Office.SelectedItem.Text;
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('"+ msg + "')", true);
                    // Send SMS Code if required

                    GridView1.DataSourceID = "SqlDataSource10";
                    GridView1.DataBind();
                    PGCno.Value = "0";
                    txt_Subject.Text = "";
                    GridView2.DataSourceID = "SqlDataSource11";
                    GridView2.DataBind();

                    DDL_Department.Enabled = false;
                    DDL_Office.Enabled = false;
                    txt_DPhone.Enabled = false;
                    DDL_Priority.Enabled = false;
                    DDL_Category.Enabled = false;
                    txt_NDays.Enabled = false;
                }
                catch (Exception ex)
                {
                    MyErrors err1 = new MyErrors();
                    string a = "USER NAME: " + Session["loginid"].ToString() + " FORM NAME: " + Path.GetFileNameWithoutExtension(Request.Path).ToString() + " EXCEPTION DESCRIPTION: " + ex.ToString();
                    string errno = err1.Err_Insert(a);
                    Session["ErrNo"] = errno;
                    Response.Redirect("~/ErrorPage.aspx");
                }
            }
        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
                {
                    string hpgcno = GridView1.SelectedRow.Cells[1].Text;
                    if (Regex.IsMatch(hpgcno, "^[a-zA-Z0-9]+$"))
                    {
                        PGCno.Value = hpgcno;
                    }
                    SqlCommand cmd = new SqlCommand("PGCDetails_Select", con);
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.Add("@Pgccode", SqlDbType.VarChar, 14).Value = GridView1.SelectedRow.Cells[1].Text;
                    con.Open();
                    SqlDataAdapter sda = new SqlDataAdapter(cmd);
                    DataSet dt = new DataSet();
                    dt.Clear();
                    sda.Fill(dt, "PGCDetails_Select");

                    DDL_Department.Enabled = true;
                    DDL_Office.Enabled = true;
                    DDL_Priority.Enabled = true;
                    txt_NDays.Enabled = true;

                    DDL_State.DataSourceID = "SqlDataSource1";
                    DDL_State.DataBind();
                    DDL_State.SelectedValue = Server.HtmlEncode(dt.Tables["PGCDetails_Select"].Rows[0]["state_code"].ToString());

                    DDL_District.DataSourceID = "SqlDataSource2";
                    DDL_District.DataBind();
                    DDL_District.SelectedValue = Server.HtmlEncode(dt.Tables["PGCDetails_Select"].Rows[0]["District_code"].ToString());

                    DDL_Taluk.DataSourceID = "SqlDataSource3";
                    DDL_Taluk.DataBind();
                    DDL_Taluk.SelectedValue = Server.HtmlEncode(dt.Tables["PGCDetails_Select"].Rows[0]["Taluk_code"].ToString());

                    DDL_Hobli.DataSourceID = "SqlDataSource4";
                    DDL_Hobli.DataBind();
                    DDL_Hobli.SelectedValue = Server.HtmlEncode(dt.Tables["PGCDetails_Select"].Rows[0]["Hob_pan_code"].ToString());

                    DDL_Village.DataSourceID = "SqlDataSource5";
                    DDL_Village.DataBind();
                    DDL_Village.SelectedValue = Server.HtmlEncode(dt.Tables["PGCDetails_Select"].Rows[0]["Village_code"].ToString());


                    DDL_Category.DataSourceID = "SqlDataSource7";
                    DDL_Category.DataBind();
                    DDL_Category.SelectedValue = Server.HtmlEncode(dt.Tables["PGCDetails_Select"].Rows[0]["category_code"].ToString());


                    txt_Gname.Text = dt.Tables["PGCDetails_Select"].Rows[0]["pgc_name"].ToString();
                    txt_Inward.Text = dt.Tables["PGCDetails_Select"].Rows[0]["Inward_no"].ToString();
                    txt_GreDate.Text = dt.Tables["PGCDetails_Select"].Rows[0]["pgc_date"].ToString();
                    txt_Subject.Text = dt.Tables["PGCDetails_Select"].Rows[0]["psubject"].ToString();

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
        }

        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.Header)
            {
                e.Row.Cells[1].Text = "PGC No.";
                e.Row.Cells[1].HorizontalAlign = HorizontalAlign.Center;
                e.Row.Cells[2].Text = "Pending Days";
                e.Row.Cells[2].HorizontalAlign = HorizontalAlign.Center;
                e.Row.Cells[3].Visible = false;
                e.Row.Cells[4].Visible = false;
            }
            else if (e.Row.RowType == DataControlRowType.DataRow)
            {
                e.Row.Cells[1].HorizontalAlign = HorizontalAlign.Center;
                e.Row.Cells[2].HorizontalAlign = HorizontalAlign.Center;
                e.Row.Cells[3].Visible = false;
                e.Row.Cells[4].Visible = false;
                //we need to convert hyperlink field to template field for this to implement
                HyperLink link = (HyperLink)(e.Row.FindControl("HyperLink1"));

                if (e.Row.Cells[4].Text != ".pdf" || e.Row.Cells[4].Text == "&nbsp;")
                {
                    link.Text = "No File";
                    link.Enabled = false;
                }
                else
                {
                    string url = "~/PGCOfficers/RemainderImgLetter.aspx?pgc_no=" + EnCryptDecrypt.CryptorEngine.Encrypt(e.Row.Cells[1].Text, true) + "&scanned_image_path=" + EnCryptDecrypt.CryptorEngine.Encrypt(ConfigurationManager.AppSettings["PGCFilesPath"] + e.Row.Cells[3].Text, true) + "&scanned_image_type=" + EnCryptDecrypt.CryptorEngine.Encrypt(e.Row.Cells[4].Text, true);
                    //Response.Write("Url=" + url + "<br>");
                    //Response.Write("Url=" + (url!=null) + "<br>");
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
            }
        }

        protected void GridView2_RowDataBound(object sender, GridViewRowEventArgs e)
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