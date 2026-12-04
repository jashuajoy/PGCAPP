<%@ Page Title="" Language="C#" MasterPageFile="~/PGCStateAdm/StateAdmSite.Master" AutoEventWireup="true" CodeBehind="ShowErrors.aspx.cs" Inherits="PGCAPP_New.PGCStateAdm.ShowErrors" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script type="text/javascript">
        const CheckSpecialChar = new RegExp("[@='!$%&*_;:<>?{}~|\\`]");
        const CheckAlphaNumeric = new RegExp("^[a-zA-Z0-9/_,. ]+$");
        const checkNumerics = new RegExp("[0-9]+$");
        const checkEmail = new RegExp("^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$");
        const checkMobile = new RegExp("^([0-9]{10})$");
        const checkYear = new RegExp("^([0-9]{4})$");
        function ConfirmToSave() {

            if (document.getElementById("<%=txt_Errno.ClientID%>").value == "") {
                alert("Enter Error No..");
                document.getElementById("<%=txt_Errno.ClientID%>").focus();
                return false;
            }
            if (checkNumerics.test(document.getElementById("<%=txt_Errno.ClientID%>").value) == false) {
                alert("Special Character not allowed in Erro No. Field.");
                document.getElementById("<%=txt_Errno.ClientID%>").focus();
                return false;
            }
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
                    <div class="col-md-8 mx-auto">
                        <br />
                        <asp:Panel ID="Panel2" runat="server">
                            <div class="card">
                                <div class="card-header">
                                    <h5>Show Error Details</h5>
                                    <asp:HiddenField ID="hidCSRF" runat="server" />

                                </div>
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-6">
                                            <asp:Label ID="Label10" runat="server" Text="Enter Error No.:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_Errno" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="txt_Errno" Display="None" ErrorMessage="Enter Error No." ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator9_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator9_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator9">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txt_Errno" Display="None" ErrorMessage="Enter User ID" ForeColor="Red" SetFocusOnError="True" ValidationExpression="^[0-9]+$" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator2_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator2_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator2">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                        <div class="col-3">
                                            <asp:Label ID="Label1" runat="server" Text="W" ForeColor="White"></asp:Label>
                                            <div class="form-group">
                                                <asp:Button ID="Cmd_Go" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text=" GO " ValidationGroup="VGroup3" OnClientClick="return ConfirmToSave();" OnClick="Cmd_Go_Click" />
                                            </div>

                                        </div>
                                        <div class="col-3">
                                            <asp:Label ID="Label2" runat="server" Text="W" ForeColor="White"></asp:Label>
                                            <div class="form-group">
                                                <asp:Button ID="Cmd_Close" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text="Close" ValidationGroup="VGroup4" OnClick="Cmd_Close_Click" />
                                            </div>
                                        </div>
                                    </div>


                                    <div class="row">
                                        <div class="col-12">
                                            <asp:TextBox ID="txt_errorMessage" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3" ReadOnly="True" TextMode="MultiLine" Rows="10"></asp:TextBox>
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
            <asp:PostBackTrigger ControlID="Cmd_Go" />
        </Triggers>
    </asp:UpdatePanel>


</asp:Content>

