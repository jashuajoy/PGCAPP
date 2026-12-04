<%@ Page Title="Change Password" Language="C#" MasterPageFile="~/PGCStateAdm/StateAdmSite.Master" AutoEventWireup="true" CodeBehind="Password_Change.aspx.cs" Inherits="PGCAPP_New.PGCStateAdm.Password_Change" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="../javascripts/SHA.js" type="text/javascript"></script>
    <script type="text/javascript">
        const CheckSpecialChar = new RegExp("[@='!$%&*_;:<>?{}~|\\`]");
        const CheckAlphaNumeric = new RegExp("^[a-zA-Z0-9/_,-. ]+$");
        const checkNumerics = new RegExp("[0-9]+$");
        const checkEmail = new RegExp("^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$");
        const checkMobile = new RegExp("^([0-9]{10})$");

        function IsValidPwd(pwd) {
             var expr = /^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[#?!@$%^&*-]).{8,}$/;
             return expr.test(pwd);
        }
       
        function ConfirmToChangePWD() {

            if (document.getElementById("<%=txt_currentPWD.ClientID%>").value == "") {
                alert("Enter Current Password");
                document.getElementById("<%=txt_currentPWD.ClientID%>").focus();
                return false;
            }
            var pwd1 = document.getElementById("<%= txt_currentPWD.ClientID %>").value

            if (document.getElementById("<%=txt_newPWD.ClientID%>").value == "") {
                alert("Enter new password");
                document.getElementById("<%=txt_newPWD.ClientID%>").focus();
                return false;
            }
            var pwd2 = document.getElementById("<%= txt_newPWD.ClientID %>").value
            if (!IsValidPwd(pwd2)) {
                alert("New Password Should be minimum 8 Characters and atlest one upper case,one lower case letter, one special character, one digit ... ?");
                return false;
            }

            if (document.getElementById("<%=txt_confirmPWD.ClientID%>").value == "") {
                alert("Enter Confirm password");
                document.getElementById("<%=txt_confirmPWD.ClientID%>").focus();
                return false;
            }   
            var pwd3 = document.getElementById("<%= txt_confirmPWD.ClientID %>").value
            if (!IsValidPwd(pwd3)) {
                alert("Confirm Password Should be minimum 8 Characters and atlest one upper case,one lower case letter, one special character, one digit ... ?");
                return false;
            }
            if (pwd1 == pwd2) {
                alert("Current Password and New Password cannot be same ... ?");
                return false;
            }
            if (pwd1 == pwd3) {
                alert("Current Password and Confirm Password cannot be same ... ?");
                return false;
            }
            if (pwd2 != pwd3) {
                alert("New Password and Confirm Password should be same ... ?");
                return false;
            }  
           
            
            var chk = window.confirm("Are you sure to Change the Password .....?")
            if (chk) {
                document.getElementById("<%= txt_currentPWD.ClientID %>").value = SHA512(document.getElementById("<%= txt_currentPWD.ClientID %>").value);
                document.getElementById("<%= txt_newPWD.ClientID %>").value = SHA512(document.getElementById("<%= txt_newPWD.ClientID %>").value);
                document.getElementById("<%= txt_confirmPWD.ClientID %>").value = SHA512(document.getElementById("<%= txt_confirmPWD.ClientID %>").value);
                return true;
            }
            else
                return false;
        }
    </script>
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
                    <div class="col-md-5 mx-auto">
                        <br />
                        <asp:Panel ID="Panel2" runat="server">
                            <div class="card">
                                <div class="card-header">
                                    <h5>Change Password</h5>
                                    <asp:HiddenField ID="hidCSRF" runat="server" />

                                </div>
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-12">
                                            <asp:Label ID="Label10" runat="server" Text="Current Password:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_currentPWD" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3" TextMode="Password"></asp:TextBox>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">    
                                        <div class="col-12">
                                            <asp:Label ID="Label17" runat="server" Text="New Password:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_newPWD" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3" TextMode="Password"></asp:TextBox>
                                            </div>
                                        </div>
                                    </div>


                                    <div class="row">
                                        <div class="col-12">
                                           <asp:Label ID="Label1" runat="server" Text="Confirm Password:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_confirmPWD" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3" TextMode="Password"></asp:TextBox>
                                                <span style="font-size: 9pt; font-family: Arial; color: red">
                                                   Password should contains minimum 8 characters, at least one captital letter, one small letter, one numeric, one special character such as(#?!@$%^&*-)
                                                </span>
                                            </div>
                                        </div> 
                                    </div>


                                    <div class="row">
                                       
                                        <div class="col-6">
                                            <asp:Button ID="Cmd_changePWD" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text="Change Password" ValidationGroup="VGroup3"  OnClientClick="return ConfirmToChangePWD();" OnClick="Cmd_changePWD_Click"  />
                                        </div>
                                        
                                        <div class="col-6">
                                            <asp:Button ID="Cmd_Close" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text="Close" ValidationGroup="VGroup4" OnClick="Cmd_Close_Click"  />
                                        </div>
                                      
                                    </div>

                                    <br />
                                  
                                </div>
                            </div>
                        </asp:Panel>


                        <br />
                    </div>
                </div>
            </div>

        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="Cmd_changePWD"  />
        </Triggers>
    </asp:UpdatePanel>


</asp:Content>

