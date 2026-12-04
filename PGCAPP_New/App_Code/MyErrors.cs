using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace PGCAPP_New
{
    public class MyErrors
    {
        public string Err_Insert(string s)
        {
            using (SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["PGCCon"].ConnectionString))
            {
                SqlCommand cmd = new SqlCommand("Error_Insert", con);
                cmd.CommandType = CommandType.StoredProcedure;
                cmd.Parameters.Add("@ErrName", System.Data.SqlDbType.VarChar).Value = s;
                cmd.Parameters.Add("@ErrNo", SqlDbType.Int).Direction = ParameterDirection.Output;
                con.Open();
                cmd.ExecuteNonQuery();
                string errStr = cmd.Parameters["@ErrNo"].Value.ToString();
                return errStr;
            }
        }
    }
}