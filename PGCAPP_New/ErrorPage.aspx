<%@ Page Title="" Language="C#" MasterPageFile="~/MainSite.Master" AutoEventWireup="true" CodeBehind="ErrorPage.aspx.cs" Inherits="PGCAPP_New.ErrorPage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="container">
          <div class="row">
             <div class="col-md-12">
                 <br /><br /><br /><br /><br /><br /><br /><br />
                 <asp:Label ID="Label1" runat="server" ></asp:Label>
              </div>
           </div>
     </div>
     <div class="container">
          <div class="row">
             <div class="col-md-12">
                 <asp:Label ID="Label2" runat="server" Font-Bold="True" Font-Size="Medium"></asp:Label>
                 <br /><br /><br /><br /><br /><br /><br />
              </div>
           </div>
     </div>
</asp:Content>
