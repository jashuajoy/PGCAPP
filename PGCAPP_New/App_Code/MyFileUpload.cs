using System;
using System.Collections;
using System.Collections.Generic;
using System.Data;
using System.Diagnostics;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI.WebControls;
using System.Web;

namespace PGCAPP_New
{
    public class MyFileUpload
    {
        string fname;
        string fextension;
        long filesize;
        public void MyFile(FileUpload fileupload)
        {
            try
            {
                string theFileName = Path.GetFileNameWithoutExtension(fileupload.FileName);
                fname = "_" + DateTime.Now.Day.ToString() + DateTime.Now.Month.ToString() + DateTime.Now.Year.ToString() + "_" + DateTime.Now.Hour.ToString() + DateTime.Now.Minute.ToString() + DateTime.Now.Second.ToString() + "_" + DateTime.Now.Millisecond.ToString();
                fextension = Path.GetExtension(fileupload.FileName);
                HttpPostedFile f = (HttpPostedFile)fileupload.PostedFile;
                filesize = f.ContentLength;
            }
            catch (Exception ex)
            {
                Console.Write(ex.ToString());
                filesize = 0;
            }
        }
        public string getFileName()
        {
            return fname;
        }
        public string getFileType()
        {
            return fextension;
        }
        public long getFileSize()
        {
            return filesize;
        }
    }
}