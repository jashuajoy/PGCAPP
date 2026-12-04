using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Security.Cryptography;
using System.Text;
using System.Net.NetworkInformation;
using System.Text.RegularExpressions;
using System.Data.SqlClient;
using System.Data;
using System.Web.SessionState;
using System.Reflection;
using System.IO;

namespace PGCAPP_New
{
    public class PGCGen
    {
        public string getIP()
        {
            string ip = System.Web.HttpContext.Current.Request.ServerVariables["HTTP_X_FORWARDED_FOR"];
            //Dim ip As String = System.Web.HttpContext.Current.Request.ServerVariables("HTTP_X_FORWARDED_FOR")
            string clientip = "";
            if (!string.IsNullOrEmpty(ip))
            {
                clientip = ip.Split(',')[0];
                // ScriptManager.RegisterStartupScript(this, this.GetType(), "alertmessage", "javascript:alert('ip=" + ip.Split(',')[0] + "')", true);
            }
            clientip = System.Web.HttpContext.Current.Request.ServerVariables["REMOTE_ADDR"];
            return clientip;
        }
        public string getMac()
        {
            NetworkInterface[] nics = NetworkInterface.GetAllNetworkInterfaces();
            String sMacAddress = string.Empty;
            foreach (NetworkInterface adapter in nics)
            {
                if (sMacAddress == String.Empty)// only return MAC Address from first card
                {
                    IPInterfaceProperties properties = adapter.GetIPProperties();
                    sMacAddress = adapter.GetPhysicalAddress().ToString();
                }
            }
            return sMacAddress;
        }

        bool checkDate(String dt)
        {
            int yr, mn, dd;
            //yr = int.tryParse(dt.substring(6, 10)) == null ? 0 : int.tryParse(dt.substring(6, 10));
            //mn = int.tryParse(dt.substring(3, 5)) == null ? 0 : int.tryParse(dt.substring(3, 5));
            //dd = int.tryParse(dt.substring(0, 2)) == null ? 0 : int.tryParse(dt.substring(0, 2));

            yr = dt.Substring(6, 10) == null ? 0 : Int32.Parse(dt.Substring(6, 10));
            mn = dt.Substring(3, 5) == null ? 0 : Int32.Parse(dt.Substring(3, 5));
            dd = dt.Substring(0, 2) == null ? 0 : Int32.Parse(dt.Substring(0, 2));

            //List<int> monArr = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
            int[] monArr = { 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31 };
            if (yr == 0) return false;
            if (mn == 0) return false;
            if (dd == 0) return false;

            if (yr % 4 == 0 && (yr % 400 == 0 || yr % 100 != 0))
            {
                //monArr = [31, 29, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
                monArr[1] = 29;
            }
            if (mn > 12 || mn < 1)
                return false;
            else if (dd > monArr[mn - 1] || dd <= 0)
                return false;
            else
                return true;
        }
        public void LoginActivityInsert(string strLoginId, int ActivityCode, string strActionOn)
        {
            SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString);

            con.Open();
            //Login Activity Details History record
            SqlCommand sqlcomLA = new SqlCommand();
            sqlcomLA.CommandType = CommandType.StoredProcedure;
            sqlcomLA.CommandText = "Login_Activity_Details_Insert";
            sqlcomLA.Connection = con;
            sqlcomLA.Parameters.Add(new SqlParameter("@Lid", SqlDbType.VarChar, 50)).Value = strLoginId;
            sqlcomLA.Parameters.Add(new SqlParameter("@activity_date", SqlDbType.DateTime)).Value = DateTime.Now;
            sqlcomLA.Parameters.Add(new SqlParameter("@activity_code", SqlDbType.SmallInt)).Value = ActivityCode; //Transaction History
            sqlcomLA.Parameters.Add(new SqlParameter("@Client_IP", SqlDbType.VarChar, 50)).Value = getIP();
            sqlcomLA.Parameters.Add(new SqlParameter("@Client_MAC", SqlDbType.VarChar, 50)).Value = getMac();
            sqlcomLA.Parameters.Add(new SqlParameter("@Action_On", SqlDbType.NVarChar, 1000)).Value = strActionOn;
            sqlcomLA.ExecuteNonQuery();
        }
    }
}