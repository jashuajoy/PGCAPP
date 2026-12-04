<%@ Page Title="" Language="C#" MasterPageFile="~/PGCStateAdm/StateAdmSite.Master" AutoEventWireup="true" CodeBehind="UnlockUsers.aspx.cs" Inherits="PGCAPP_New.PGCStateAdm.UnlockUsers" %>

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

            if (document.getElementById("<%=txt_Userid.ClientID%>").value == "") {
                alert("Enter User ID.");
                document.getElementById("<%=txt_Userid.ClientID%>").focus();
                return false;
            }
            if (CheckAlphaNumeric.test(document.getElementById("<%=txt_Userid.ClientID%>").value) == false) {
                alert("Special Character not allowed in User ID Field.");
                document.getElementById("<%=txt_Userid.ClientID%>").focus();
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
                    <div class="col-md-6 mx-auto">
                        <br />
                        <asp:Panel ID="Panel2" runat="server">
                            <div class="card">
                                <div class="card-header">
                                    <h5>This form is used to Unlock Users on Current Date</h5>
                                    <asp:HiddenField ID="hidCSRF" runat="server" />

                                </div>
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-12">
                                            <asp:Label ID="Label10" runat="server" Text="User ID:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_Userid" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="txt_Userid" Display="None" ErrorMessage="Enter User ID" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator9_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator9_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator9">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txt_Userid" Display="None" ErrorMessage="Enter User ID" ForeColor="Red" SetFocusOnError="True" ValidationExpression="^[A-Za-z0-9][A-Za-z0-9_]+$" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator2_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator2_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator2">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>

                                    </div>


                                    <div class="row">
                                        <div class="col-4">
                                            <asp:Button ID="Cmd_Go" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text=" GO " ValidationGroup="VGroup3"  OnClientClick="return ConfirmToSave();" OnClick="Cmd_Go_Click" />
                                        </div>
                                        <div class="col-4">
                                            <asp:Button ID="Cmd_Close" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text="Close" ValidationGroup="VGroup4" OnClick="Cmd_Close_Click" />
                                        </div>
                                        <div class="col-4">
                                            <asp:Button ID="Cmd_UnLock" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text="UnLock Users" ValidationGroup="VGroup3"  OnClientClick="return ConfirmToSave();" OnClick="Cmd_UnLock_Click" />
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-12">
                                        </div>
                                    </div>
                                    <br />
                                    <div class="row">

                                        <div class="col-sm-12 overflow-auto">
                                            <div class="form-group">
                                                <asp:GridView ID="GridView1" runat="server" CellPadding="4" ForeColor="#333333" GridLines="None">
                                                    <RowStyle BackColor="#E3EAEB" />
                                                    <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                    <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                                                    <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                                                    <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                    <EditRowStyle BackColor="#7C6F57" />
                                                    <AlternatingRowStyle BackColor="White" />
                                                </asp:GridView>
                                            </div>

                                        </div>
                                    </div>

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
            <asp:PostBackTrigger ControlID="Cmd_UnLock" />
        </Triggers>
    </asp:UpdatePanel>


</asp:Content>
