<%@ Page Title="" Language="C#" MasterPageFile="~/PGCStateAdm/StateAdmSite.Master" AutoEventWireup="true" CodeBehind="StateAdmMainpage.aspx.cs" Inherits="PGCAPP_New.PGCStateAdm.StateAdmMainpage" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" ScriptMode="Release">
    </asp:ScriptManager>
     <asp:UpdateProgress ID="updProgress" AssociatedUpdatePanelID="UpdatePanel1" runat="server">
       <%-- <ProgressTemplate>
            <div>
                <center> <img alt="progress" src="Imgs/waiting.gif" height="40"/>         Processing...</center>
            </div>
        </ProgressTemplate>--%>
    </asp:UpdateProgress>
     <asp:UpdatePanel ID="UpdatePanel1" runat="server">
         <ContentTemplate>
              <div class="container">
                <div class="row">
                    <%--<h2> State Adm Mainpage Details ....</h2>--%>
                    <br /><asp:HiddenField ID="hidCSRF" runat="server" />
                    <br />
                    <br />
                    <br />
                    <br />
                    <br />
                    <br />
                    <br />
                    <br />
                    <br />
                    <br />
                    <br />
                    <br />
                    <br />
                    <br />
                    <br />
                    <br />
                    <br />
                </div>
              </div>
         </ContentTemplate>
         <Triggers>

         </Triggers>
     </asp:UpdatePanel>
</asp:Content>

