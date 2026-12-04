<%@ Page Title="" Language="C#" MasterPageFile="~/MainSite.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="PGCAPP_New.Login" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="javascripts/SHA.js" type="text/javascript"></script>
    <script lang="javascript" type="text/javascript">

        function Encryptpwd() {
            document.getElementById("<%= txt_PWD.ClientID%>").value = SHA512(SHA512(document.getElementById("<%= txt_PWD.ClientID%>").value) + document.getElementById("<%= hr.ClientID%>").value);
        document.getElementById("<%= hr.ClientID%>").value = "";
            return true;
        };
    </script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" ScriptMode="Release">
    </asp:ScriptManager>
    <asp:UpdateProgress ID="updProgress" AssociatedUpdatePanelID="UpdatePanel1" runat="server">
        <ProgressTemplate>
            <div>
                <center> <img alt="progress" src="Imgs/waiting.gif" height="40"/>         Processing...</center>
            </div>
        </ProgressTemplate>
    </asp:UpdateProgress>

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <div class="container">
                <div class="row">
                    <div class="col-md-5 mx-auto">

                        <br />
                        <div class="card">
                            <div class="card-body">
                                <div class="row">
                                    <div class="col">
                                        <center>
                                    <img src="Imgs/loginicon2.jpg" height="50"/>
                                     <asp:HiddenField ID="hr" runat="server" />
                                </center>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col">
                                        <center>
                                   <h6>Login Authentication</h6>
                                           

                                </center>
                                    </div>
                                </div>
                                <div class="form-group">
                                    <div class="row">
                                        <div class="col-4">
                                            <asp:Label ID="Label1" runat="server" Text="Login ID/ಲಾಗಿನ್ ಐಡಿ:"></asp:Label>
                                            <asp:HiddenField ID="hidCSRF" runat="server" />
                                        </div>
                                        <div class="col-8">
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txt_Uname" Display="None" ErrorMessage="Enter Username" SetFocusOnError="True" ValidationGroup="VGroup1"></asp:RequiredFieldValidator>
                                            <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator1_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator1_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator1">
                                            </ajaxToolkit:ValidatorCalloutExtender>

                                            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txt_Uname" Display="None" ErrorMessage="Special Characters are not allowed." SetFocusOnError="True" ValidationExpression="^[A-Za-z0-9][A-Za-z0-9_]+$" ValidationGroup="VGroup1"></asp:RegularExpressionValidator>
                                            <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator1_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator1_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator1">
                                            </ajaxToolkit:ValidatorCalloutExtender>

                                            <asp:TextBox ID="txt_Uname" CssClass="form-control" runat="server" placeholder="Login ID" AutoCompleteType="Disabled" ValidationGroup="VGroup1"></asp:TextBox>
                                        </div>
                                    </div>
                                </div>

                                <div class="form-group">
                                    <div class="row">
                                        <div class="col-4">
                                            <asp:Label ID="Label2" runat="server" Text="Password/ಪಾಸ್ವರ್ಡ್:"></asp:Label>
                                        </div>
                                        <div class="col-8">
                                            <asp:TextBox ID="txt_PWD" class="form-control" runat="server" placeholder="Password" TextMode="Password" AutoCompleteType="Disabled" ValidationGroup="VGroup1"></asp:TextBox>
                                         
                                        </div>
                                    </div>
                                </div>
                                <div class="form-group">
                                    <div class="row">
                                        <div class="col-4">
                                        </div>

                                        <div class="col-5">
                                            <%-- <img src="Captcha.aspx" width="140" height="45" />--%>
                                            <asp:Image ID="img_captcha" runat="server" Width="140" Height="45" ImageUrl="~/Captcha.aspx" />
                                           
                                        </div>
                                        <div class="col-3">
                                            <%--<a src="Captcha.aspx"><img src="Imgs/refresh.jpg" width="40" height="40" /></a>--%>
                                            <asp:ImageButton ID="ImageButton1" runat="server" CausesValidation="False" ValidationGroup="captcha" Width="40" Height="45" ImageUrl="~/Imgs/refresh.jpg" />
                                        </div>
                                    </div>
                                </div>
                                <div class="form-group">
                                    <div class="row">
                                        <div class="col-4">
                                            <asp:Label ID="Label4" runat="server" Text="CAPTCHA Code  /ಕ್ಯಾಪ್ಚಾ ಕೋಡ್"></asp:Label>
                                        </div>
                                        <div class="col-8">
                                            <asp:TextBox ID="txt_Vcode" CssClass="form-control" runat="server" placeholder="Verification Code" AutoCompleteType="Disabled" ValidationGroup="VGroup1"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Enter Captcha Code" ControlToValidate="txt_Vcode" Display="None" SetFocusOnError="True" ValidationGroup="VGroup1"></asp:RequiredFieldValidator>

                                            <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator3_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator3_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator3">
                                            </ajaxToolkit:ValidatorCalloutExtender>

                                        </div>

                                    </div>
                                </div>
                                <div class="form-group">
                                    <div class="row">
                                        <div class="col-6">
                                            <asp:Button ID="cmd_login" CssClass="btn btn-primary btn-block btn-lg" runat="server" Text="Login" OnClientClick="Encryptpwd()" OnClick="cmd_login_Click" ValidationGroup="VGroup1" />

                                        </div>
                                        <div class="col-6">
                                            <asp:Button ID="cmd_cancel" CssClass="btn btn-info btn-block btn-lg" runat="server" Text="Cancel" OnClick="cmd_cancel_Click" ValidationGroup="VGroup2" />
                                        </div>

                                    </div>
                                </div>

                            </div>
                        </div>

                        <br />
                    </div>
                </div>
            </div>
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="cmd_login" />
            <asp:PostBackTrigger ControlID="ImageButton1" />
        </Triggers>
    </asp:UpdatePanel>

</asp:Content>
