<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="PGCAPP_New.WebForm1" %>

<%@ Register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="ajaxToolkit" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
     <script  type="text/javascript">
         const CheckSpecialChar = new RegExp("[@='!$%&*_;:<>?{}~|\\`]");
         const CheckAlphaNumeric = new RegExp("^[a-zA-Z0-9/_,. ]+$");
         const checkNumerics = new RegExp("[0-9]+$");
         const checkEmail = new RegExp("^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$");
         const checkMobile = new RegExp("^([0-9]{10})$");  

         const regex = new RegExp(/^a...s$/);
         function ConfirmToSave()
         {          
            //console.log(regex.test('alias'));
            console.log(CheckAlphaNumeric.test(document.getElementById("<%=txt_name.ClientID%>").value));
            <%--console.log(checkMobile.test(document.getElementById("<%=txt_Mob.ClientID%>").value));--%>
            <%-- console.log(CheckSpecialChar.test(document.getElementById("<%=txt_address.ClientID%>").value));--%>
            <%--  console.log(checkEmail.test(document.getElementById("<%=txt_email.ClientID%>").value));--%>
           <%--console.log(checkNumerics.test(document.getElementById("<%=txt_age.ClientID%>").value));--%>

           if (document.getElementById("<%=txt_name.ClientID%>").value == "")
            {
               alert("Name field cannot be empty ..");
               document.getElementById("<%=txt_name.ClientID%>").focus();
               return false;
             }

            if (CheckAlphaNumeric.test(document.getElementById("<%=txt_name.ClientID%>").value) == false)
            {
               alert("Special Characters  not allowed in the Name Field.");
               document.getElementById("<%=txt_name.ClientID%>").focus();
               return false;
             }
            var mob = document.getElementById("<%=txt_Mob.ClientID%>").value;
            if ( mob.length!=10)
            {
              alert("Mobile Numbers must be of 10 digits");
              document.getElementById("<%=txt_Mob.ClientID%>").focus();
              return false;
             }
            if (document.getElementById("<%=txt_Mob.ClientID%>").value=="")
            {
              alert("Mobile Numbers cannot be empty");
              document.getElementById("<%=txt_Mob.ClientID%>").focus();
              return false;
             }
            if (checkMobile.test(document.getElementById("<%=txt_Mob.ClientID%>").value) == false)
            {
               alert("Only 10 Digit Mobile Numbers allowed.");
              document.getElementById("<%=txt_Mob.ClientID%>").focus();
              return false;
             }
         
            if (document.getElementById("<%=txt_address.ClientID%>").value=="")
            {
               alert("Address Field cannot be Empty");
              document.getElementById("<%=txt_address.ClientID%>").focus();
              return false;
             }

            if (CheckSpecialChar.test(document.getElementById("<%=txt_address.ClientID%>").value) == true)
            {
               alert("Special Characters are not allowed in Address Field.");
              document.getElementById("<%=txt_address.ClientID%>").focus();
              return false;
             }
          
            if (checkEmail.test(document.getElementById("<%=txt_email.ClientID%>").value) == false)
            {
               alert("Check your email id.");
              document.getElementById("<%=txt_email.ClientID%>").focus();
              return false;
             }
         
            if (checkNumerics.test(document.getElementById("<%=txt_age.ClientID%>").value) == false)
            {
               alert("Only Numeric/Digits allowed in age Field");
              document.getElementById("<%=txt_age.ClientID%>").focus();
              return false;
            }
                                                                                                                                     
           var chk=window.confirm("Are you sure to Save this Record.....?")
            if(chk)
                return true;
            else
                return false;      
        }
    </script>
</head>
<body>
    <form id="form1" runat="server" method="post">
        <div>
            <table>
                <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
                <tr>
                    <td>
                         Name:<asp:TextBox ID="txt_name" runat="server" ValidationGroup="B1"></asp:TextBox><br />
                         Mobile:<asp:TextBox ID="txt_Mob" runat="server" ValidationGroup="B1"></asp:TextBox><br />
                         Address:<asp:TextBox ID="txt_address" runat="server" ValidationGroup="B1"></asp:TextBox><br />
                         Email:<asp:TextBox ID="txt_email" runat="server" ValidationGroup="B1"></asp:TextBox><br />
                         Age:<asp:TextBox ID="txt_age" runat="server" ValidationGroup="B1"></asp:TextBox><br />
                        <asp:HiddenField ID="hidCSRF" runat="server" />
                    </td>
                    <td>
                       
                        <asp:Button ID="Button1" runat="server" Text="Button" ValidationGroup="B1" OnClientClick="return ConfirmToSave();" />
                        
                    </td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
