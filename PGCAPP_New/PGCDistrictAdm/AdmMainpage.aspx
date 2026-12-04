<%@ Page Title="" Language="C#" MasterPageFile="~/PGCDistrictAdm/DistrictAdmSite.Master" AutoEventWireup="true" CodeBehind="AdmMainpage.aspx.cs" Inherits="PGCAPP_New.PGCDistrictAdm.AdmMainpage" %>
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
                    <asp:HiddenField ID="hidCSRF" runat="server" />

                    <%--<h2> District Adm Mainpage Details ....</h2>--%>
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
                    <br />
                </div>
              </div>
         </ContentTemplate>
         <Triggers>

         </Triggers>
     </asp:UpdatePanel>
</asp:Content>
