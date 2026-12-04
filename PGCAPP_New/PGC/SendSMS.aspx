<%@ Page Title="" Language="C#" MasterPageFile="~/PGC/PGCSite.Master" AutoEventWireup="true" CodeBehind="SendSMS.aspx.cs" Inherits="PGCAPP_New.PGC.SendSMS" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" ScriptMode="Release">
    </asp:ScriptManager>

    <asp:UpdateProgress ID="updProgress" AssociatedUpdatePanelID="UpdatePanel1" runat="server">
        <ProgressTemplate>
            <div>
                <center> <img alt="progress" src="../Imgs/waiting.gif" height="40"/>         Processing...</center>
            </div>
        </ProgressTemplate>
    </asp:UpdateProgress>

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <div class="container">
                <div class="row">
                    <div class="col-md-8 mx-auto">
                        <asp:Panel ID="Panel1" runat="server">
                            <br />
                            <div class="card">
                                <div class="card-header">
                                    <h5>Send SMS</h5>
                                    <asp:HiddenField ID="hidCSRF" runat="server" />

                                </div>
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-sm-12">
                                            <asp:Label ID="Label2" runat="server" Text="Message"></asp:Label>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_msg" CssClass="form-control" runat="server" TextMode="MultiLine"></asp:TextBox>                      
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-sm-12">
                                            <asp:Label ID="Label6" runat="server" Text="List of Mobile No.s"></asp:Label>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_mobilenos"  CssClass="form-control" runat="server" TextMode="MultiLine"></asp:TextBox>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-sm-2">
                                        </div>     
                                        <div class="col-sm-4">
                                            <asp:Label ID="Label1" runat="server" Text="W" Style="color: white"></asp:Label>
                                            <div class="form-group">
                                                <asp:Button ID="Button3" runat="server" Text="Send SMS" CssClass="btn btn-primary btn-block btn-lg" ValidationGroup="VGroup3" OnClick="Button3_Click"/> 
                                            </div>
                                        </div>   
                                        <div class="col-sm-4">
                                            <asp:Label ID="Label3" runat="server" Text="W" Style="color: white"></asp:Label>
                                            <div class="form-group">
                                                <asp:Button ID="Button2" runat="server" CssClass="btn btn-primary btn-block btn-lg" OnClick="Button2_Click" Text="Send Unicode SMS" ValidationGroup="VGroup3" />
                                            </div>
                                        </div>   
                                        <div class="col-sm-2"> 
                                            
                                        </div>     
                                    </div>

                                    <div class="row">
                                        <div class="col-sm-12">
                                            <asp:Label ID="Label4" runat="server" Text=""></asp:Label>
                                        </div>
                                    </div>
                                </div>
                               
                            </div>
                        </asp:Panel>
                    </div>
                </div> 
            </div>
        </ContentTemplate>
        <Triggers>
            <%--<asp:PostBackTrigger ControlID="Cmd_Send" />--%>
            <%--<asp:PostBackTrigger ControlID="Cmd_SendUnicode1" />--%>
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>



