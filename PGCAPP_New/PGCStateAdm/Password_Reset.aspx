<%@ Page Title="Reset Password" Language="C#" MasterPageFile="~/PGCStateAdm/StateAdmSite.Master" AutoEventWireup="true" CodeBehind="Password_Reset.aspx.cs" Inherits="PGCAPP_New.PGCStateAdm.Password_Reset" %>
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
       
        function ConfirmToReset() {
            if (document.getElementById("<%=txt_LoginID.ClientID%>").value == "") {
                alert("Enter Login ID. ..!");
                document.getElementById("<%=txt_LoginID.ClientID%>").focus();
                return false;
            }
            if (CheckAlphaNumeric.test(document.getElementById("<%=txt_LoginID.ClientID%>").value) == false) {
                alert("Special Characters are not allowed in Login ID Field. ..!");
                document.getElementById("<%=txt_LoginID.ClientID%>").focus();
                return false;
            }
            if (document.getElementById("<%=txt_ResetPWD.ClientID%>").value == "") {
                alert("Enter Password. ..!");
                document.getElementById("<%=txt_ResetPWD.ClientID%>").focus();
                return false;
            }
            var pwd1 = document.getElementById("<%= txt_ResetPWD.ClientID %>").value
            if (!IsValidPwd(pwd1)) {
              alert("Password Should be minimum 8 Characters and atlest one upper case,one lower case letter, one special character, one digit ..!");
              return false;
            }  

            if (document.getElementById("<%=txt_ConfirmResetPWD.ClientID%>").value == "") {
                alert("Enter Password. ..!");
                document.getElementById("<%=txt_ConfirmResetPWD.ClientID%>").focus();
                return false;
            }
            var pwd2 = document.getElementById("<%= txt_ConfirmResetPWD.ClientID %>").value
            if (!IsValidPwd(pwd2)) {
              alert("Password Should be minimum 8 Characters and atlest one upper case,one lower case letter, one special character, one digit ..!");
              return false;
            }  
            if (document.getElementById("<%=txt_ConfirmResetPWD.ClientID%>").value != pwd1) {
                alert("Password and Confirm Passowrd Not Matching. ..!");
                document.getElementById("<%=txt_ConfirmResetPWD.ClientID%>").focus();
                return false;
            }
           
            
            var chk = window.confirm("Are you sure to Reset the Password .....?")
            if (chk) {
                document.getElementById("<%= txt_ResetPWD.ClientID %>").value = SHA512(document.getElementById("<%= txt_ResetPWD.ClientID %>").value);
                document.getElementById("<%= txt_ConfirmResetPWD.ClientID %>").value = SHA512(document.getElementById("<%= txt_ConfirmResetPWD.ClientID %>").value);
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
                                    <h5>Reset Password</h5>
                                    <asp:HiddenField ID="hidCSRF" runat="server" />

                                </div>
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-12">
                                            <asp:Label ID="Label10" runat="server" Text="Login ID:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_LoginID" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="txt_LoginID" Display="None" ErrorMessage="Enter Login ID" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator9_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator9_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator9">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txt_LoginID" Display="None" ErrorMessage="Special Characters not Allowed." ForeColor="Red" SetFocusOnError="True" ValidationExpression="[^@='!$%&amp;*();:&lt;&gt;?/{}~|\\`]+$" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator2_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator2_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator2">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">    
                                        <div class="col-12">
                                            <asp:Label ID="Label17" runat="server" Text="Password:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_ResetPWD" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3" TextMode="Password"></asp:TextBox>                                                
                                            </div>
                                        </div>
                                    </div>

                                    <div class="row">    
                                        <div class="col-12">
                                            <asp:Label ID="Label1" runat="server" Text="Confirm Password:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_ConfirmResetPWD" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3" TextMode="Password"></asp:TextBox>
                                                <span style="font-size: 9pt; font-family: Arial; color: red">
                                                   Password Should be minimum 8 Characters and atleast one upper case,one lower case letter, one special character, one digit
                                                </span>
                                            </div>
                                        </div>
                                    </div>


                                    <div class="row">
                                        <div class="col-12">
                                            <%--<span style="font-size: 9pt; font-family: Arial; color: red">
                                                <br />Password Should be minimum 8 Characters and atleast one upper case,one lower case letter, one special character, one digit
                                            </span>--%>
                                        </div> 
                                    </div>


                                    <div class="row">
                                       
                                        <div class="col-6">
                                            <asp:Button ID="Cmd_Reset" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text="Reset Password" ValidationGroup="VGroup3"  OnClientClick="return ConfirmToReset();" OnClick="Cmd_Reset_Click" />
                                        </div>
                                        
                                        <div class="col-6">
                                            <asp:Button ID="Cmd_Close" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text="Close" ValidationGroup="VGroup4" OnClick="Cmd_Close_Click" />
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
            <asp:PostBackTrigger ControlID="Cmd_Reset" />
        </Triggers>
    </asp:UpdatePanel>


</asp:Content>
