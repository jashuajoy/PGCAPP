using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web;

namespace PGCAPP_New
{
    public class CheckSpecialChars
    {
        public static bool checkChar(string s)
        {
            // if (Regex.IsMatch(s, "[@='!$%&*()_;:<>?,/{}~|\\`]"))
            if (Regex.IsMatch(s, "[@='!$%&*_;:<>?{}~|\\`]"))
                return true;
            else
                return false;
        }

        public static bool checkAlphanumerics(string s)
        {
            if (Regex.IsMatch(s, "^[a-zA-Z0-9/_,-. ]+$"))
                return true;
            else
                return false;
        }

        public static bool checkNumerics(string s)
        {
            if (Regex.IsMatch(s, "^[0-9]+$"))
                return true;
            else
                return false;
        }

        public static bool checkDate(string s)
        {
            //"^([1-9]|0[1-9]|1[012])[- /.]([1-9]|0[1-9]|[12][0-9]|3[01])[- /.][0-9]{4}$"
            //(@"^[a-zA-Z0-9]\d{2}[a-zA-Z0-9](-\d{3}){2}[A-Za-z0-9]$"
            if (Regex.IsMatch(s, @"^(0?[1-9]|[12][0-9]|3[01])[\/\-](0?[1-9]|1[012])[\/\-]\d{4}$"))
                return true;
            else
                return false;
        }

        public static bool checkMobile(string s)
        {
            if (Regex.IsMatch(s, @"^\d{10}$"))
                return true;
            else
                return false;
        }

        public static bool checkYear(string s)
        {
            if (Regex.IsMatch(s, @"^\d{4}$"))
                return true;
            else
                return false;
        }

        public static bool checkCaptcha(string s)
        {
            if (Regex.IsMatch(s, "^[a-zA-Z0-9]+$"))
                return true;
            else
                return false;
        }

        public static bool checkEmail(string s)
        {
            if (Regex.IsMatch(s, @"^[a-zA-Z0-9_.+-]+@[a-zA-Z0-9-]+\.[a-zA-Z0-9-.]+$"))
                return true;
            else
                return false;
        }
    }
}