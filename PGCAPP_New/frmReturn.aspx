<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="frmReturn.aspx.cs" Inherits="PGCAPP_New.frmReturn" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
   <%-- <div id="confirmDialog" class="modal fade" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div id="modalheader" runat="server" class="modal-header alert-danger">
                    <button type="button" class="close" data-dismiss="modal" aria-hidden="true">
                        ×</button>
                    <h4 class="modal-title"><%=Resources.Resource.Scholarship_Portal_Karnataka %></h4>
                </div>
                <div class="modal-body" id="modalbody" runat="server">
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-primary" data-dismiss="modal">
                        Ok</button>
                </div>
            </div>
        </div>
    </div>--%>
    <div class="container">
    <div id="divmessage" runat="server" visible="false">
        <asp:Label ID="lblmessage" runat="server" Text="" ForeColor="Red" ></asp:Label>
    </div>
    <div id="esignsucs" runat="server" visible="false">
    <div class="table-responsive">
    <table width="90%" align="center" cellpadding="10px" cellspacing="10px">
        <tr>
            <td align="center">
            <%--<asp:Label runat="server" ID="lblMsg" Text="<%$Resources:Resource,esign_success%>" BackColor="White" 
                    Font-Bold="True" Font-Size="XX-Large" ForeColor="#0066CC"></asp:Label>--%>
            
            </td>
        </tr>
        <tr>
            <td align="center">
                <asp:Button runat="server" ID="btnDownload" Text="Download your e-Signed PDF Document" 
                    onclick="btnDownload_Click" />
                <asp:HiddenField ID="msg" runat="server" />
            </td>
        </tr>
        <tr>
            <td align="center">
            <asp:HyperLink runat="server" ID="lnkHome" Text="Home" NavigateUrl="studenthome.aspx" ToolTip="click to go your Home Page" Font-Size="Larger"></asp:HyperLink>
            </td>
        </tr>
    </table>
    </div>
    </div>
    </div>

    <script type="text/javascript">
        //function Confirm() {
        //    console.log("confirm");
        //    $('#confirmDialog').modal('show');

        //    return true;
        //};
    </script>
    </form>
</body>
</html>

