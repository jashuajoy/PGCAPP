<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="esign2.aspx.cs" Inherits="PGCAPP_New.esign2" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>

     <script type="text/javascript">
       
        function beforeSubmit() {
            //var myhtml = window.frames[0].document.body.innerHTML;
            var myhtml = document.getElementById('Grid').innerHTML;
            myhtml = window.btoa(unescape(encodeURIComponent(myhtml)));
            var hdn = document.getElementById('<%=hdnHtml.ClientID%>');
            hdn.value = myhtml;

            if (Page_ClientValidate()) {return true; } else { return false; }

        }
        function showmpe() {
            $find('RequoteModal').show();
        }
        function closempe() {
            $find('RequoteModal').hide();
        }
    </script>
</head>
<body id="bodyid">
    <form id="form1" runat="server">
    <div>
        <asp:HiddenField ID="hdnHtml" runat="server" />
         <div id="Grid">

           <table>
            <tr>
                <th style = "background-color: #B8DBFD;border: 1px solid #ccc">Customer Id</th>
                <th style = "background-color: #B8DBFD;border: 1px solid #ccc">Name</th>
                <th style = "background-color: #B8DBFD;border: 1px solid #ccc">Country</th>
            </tr>
            <tr>
                <td style="width:120px;border: 1px solid #ccc">1</td>
                <td style="width:150px;border: 1px solid #ccc">John Hammond</td>
                <td style="width:120px;border: 1px solid #ccc">United States</td>
            </tr>
            <tr>
                <td style="width:120px;border: 1px solid #ccc">2</td>
                <td style="width:150px;border: 1px solid #ccc">Mudassar Khan</td>
                <td style="width:120px;border: 1px solid #ccc">India</td>
            </tr>
            <tr>
                <td style="width:120px;border: 1px solid #ccc">3</td>
                <td style="width:150px;border: 1px solid #ccc">Suzanne Mathews</td>
                <td style="width:120px;border: 1px solid #ccc">France</td>
            </tr>
            <tr>
                <td style="width:120px;border: 1px solid #ccc">4</td>
                <td style="width:150px;border: 1px solid #ccc">Robert Schidner</td>
                <td style="width:120px;border: 1px solid #ccc">Russia</td>
            </tr>
        </table>
        </div>
        <asp:Button ID="btnsubmit" runat="server" CssClass="btn btn-success" 
                                    Text="eSign" onclick="btnsubmit_Click" OnClientClick="return beforeSubmit();"/>
    </div>
    </form>

   
</body>
</html>
