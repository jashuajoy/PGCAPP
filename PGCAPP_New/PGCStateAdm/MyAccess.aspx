<%@ Page Title="" Language="C#" MasterPageFile="~/PGCStateAdm/StateAdmSite.Master" AutoEventWireup="true" CodeBehind="MyAccess.aspx.cs" Inherits="PGCAPP_New.PGCStateAdm.MyAccess" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script type="text/javascript">
        const CheckSpecialChar = new RegExp("[@='!$%&*_;:<>?{}~|\\`]");
        const CheckAlphaNumeric = new RegExp("^[a-zA-Z0-9/_,. ]+$");
        const checkNumerics = new RegExp("[0-9]+$");
        const checkEmail = new RegExp("^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$");
        const checkMobile = new RegExp("^([0-9]{10})$");
        const checkYear = new RegExp("^([0-9]{4})$");
        function CheckCaptcha() {

            if (document.getElementById("<%=txt_captcha.ClientID%>").value == "") {
                alert("Enter Captcha ..");
                document.getElementById("<%=txt_captcha.ClientID%>").focus();
                return false;
            }
        }
        function CheckOTP() {

            if (document.getElementById("<%=txt_OTP.ClientID%>").value == "") {
                alert("Enter OTP ..");
                document.getElementById("<%=txt_OTP.ClientID%>").focus();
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
                    <div class="col-md-10 mx-auto">
                        <br />
                        <asp:Panel ID="Panel2" runat="server">
                            <div class="card">
                                <div class="card-header">
                                    <h5>Database  Access</h5>
                                    <asp:HiddenField ID="hidCSRF" runat="server" />

                                </div>
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-2">
                                            <asp:Label ID="Label10" runat="server" Text="Captcha:"></asp:Label>
                                            <div class="form-group">
                                                <asp:Image ID="img_captcha" runat="server" Width="140" Height="45" ImageUrl="~/Captcha.aspx" />
                                            </div>
                                        </div>
                                        <div class="col-1">
                                            <asp:Label ID="Label2" runat="server" Text="A" ForeColor="White"></asp:Label>
                                            <div class="form-group">
                                                <asp:ImageButton ID="ImageButton1" runat="server" CausesValidation="False" ValidationGroup="captcha" Width="40" Height="45" ImageUrl="~/Imgs/refresh.jpg" />
                                            </div>
                                        </div>
                                        <div class="col-3">
                                            <asp:Label ID="Label3" runat="server" Text="Captcha Here .."></asp:Label>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_captcha" runat="server" CssClass="form-control" CausesValidation="False" ValidationGroup="VGroup3" AutoCompleteType="Disabled"></asp:TextBox>
                                            </div>
                                        </div>
                                        <div class="col-2">
                                            <asp:Label ID="Label1" runat="server" Text="W" ForeColor="White"></asp:Label>
                                            <div class="form-group">
                                                <asp:Button ID="Cmd_GetOTP" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text="GET OTP" ValidationGroup="VGroup3" OnClientClick="return CheckCaptcha();" OnClick="Cmd_GetOTP_Click" />
                                                <asp:Label ID="lbl_otpmsg" runat="server"></asp:Label>
                                                <asp:HiddenField ID="hrno" runat="server" />
                                            </div>
                                        </div>
                                        <div class="col-2">
                                            <asp:Label ID="Label4" runat="server" Text="OTP Here .."></asp:Label>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_OTP" runat="server" CssClass="form-control" CausesValidation="False" ValidationGroup="VGroup3" AutoCompleteType="Disabled"></asp:TextBox>
                                            </div>
                                        </div>
                                        <div class="col-2">
                                            <asp:Label ID="Label5" runat="server" Text="W" ForeColor="White"></asp:Label>
                                            <div class="form-group">
                                                <asp:Button ID="Cmd_Verify" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text="Verify OTP" ValidationGroup="VGroup4" OnClientClick="return CheckOTP();" OnClick="Cmd_Verify_Click" />
                                            </div>
                                        </div>
                                    </div>

                                    <br />
                                    <div id="p1" runat="server">
                                        <div class="row">
                                            <div class="col-12">
                                                <div class="form-group">
                                                    <asp:RadioButtonList ID="rbl_stmttype" runat="server" AutoPostBack="True" CssClass="form-control" OnSelectedIndexChanged="rbl_stmttype_SelectedIndexChanged" RepeatDirection="Horizontal" RepeatLayout="Flow">
                                                        <asp:ListItem Value="TL">Table List</asp:ListItem>
                                                        <asp:ListItem Value="PL">Procedure List</asp:ListItem>
                                                        <asp:ListItem Value="CL">Columns List</asp:ListItem>
                                                    </asp:RadioButtonList>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row">
                                            <div class="col-12">
                                                <asp:Label ID="Label6" runat="server" Text="Enter SQL Query"></asp:Label>
                                                <div class="form-group">
                                                    <asp:TextBox ID="txt_Qry" runat="server" OnTextChanged="txt_Qry_TextChanged" CssClass="form-control" TextMode="MultiLine" Rows="5"></asp:TextBox>
                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txt_Qry" Display="None" ErrorMessage="Enter Your SQL Query" ForeColor="Red"></asp:RequiredFieldValidator>
                                                    <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator1_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator1_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator1">
                                                    </ajaxToolkit:ValidatorCalloutExtender>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="row">
                                            <div class="col-3">
                                                <asp:Button ID="Cmd_Select" runat="server" Style="font-family: Verdana; font-size: medium;" Text="Select" OnClick="Cmd_Select_Click" />
                                            </div>
                                            <div class="col-3">
                                                <asp:Button ID="Cmd_Update" runat="server" Style="font-family: Verdana; font-size: medium;" Text="Update" OnClick="Cmd_Update_Click" />
                                            </div>
                                            <div class="col-3">
                                                <asp:Button ID="Cmd_Delete" runat="server" Style="font-family: Verdana; font-size: medium;" Text="Delete" OnClick="Cmd_Delete_Click" />
                                            </div>
                                            <div class="col-3">
                                                <asp:Button ID="cmd_storeproc" runat="server" Style="font-family: Verdana; font-size: medium;" Text="Alter Procedure" OnClick="cmd_storeproc_Click" />
                                            </div>
                                        </div>
                                        <br />
                                        <div class="row">
                                            <div class="col-3">
                                                <asp:Button ID="Cmd_Select11" runat="server" Style="font-family: Verdana; font-size: medium;" Text="select * from" OnClick="Cmd_Select11_Click" />
                                            </div>
                                            <div class="col-3">
                                                <asp:Button ID="Cmd_Update22" runat="server" Style="font-family: Verdana; font-size: medium;" Text="Update pgc_details set" OnClick="Cmd_Update22_Click" />
                                            </div>
                                            <div class="col-3">
                                                <asp:Button ID="Cmd_Delete22" runat="server" Style="font-family: Verdana; font-size: medium;" Text="delete from" OnClick="Cmd_Delete22_Click" />
                                            </div>
                                            <div class="col-3">
                                                <asp:Button ID="Cmd_Close" runat="server" CausesValidation="False" OnClick="Cmd_Close_Click" Style="font-family: Verdana; font-size: medium" Text="Close" />
                                            </div>
                                        </div>

                                        <div class="row">
                                            <div class="col-12">
                                                <asp:Label ID="Label7" runat="server" Text="Label"></asp:Label>
                                            </div>
                                        </div>

                                        <div class="row">
                                            <div class="col-12 overflow-auto">
                                                <asp:GridView ID="GridView1" runat="server" CellPadding="4" ForeColor="#333333" align="center"
                                                    GridLines="None" Style="text-align: left" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
                                                    <AlternatingRowStyle BackColor="White" />
                                                    <EditRowStyle BackColor="#7C6F57" />
                                                    <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                    <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                    <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                                                    <RowStyle BackColor="#E3EAEB" />
                                                    <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                                                    <SortedAscendingCellStyle BackColor="#F8FAFA" />
                                                    <SortedAscendingHeaderStyle BackColor="#246B61" />
                                                    <SortedDescendingCellStyle BackColor="#D4DFE1" />
                                                    <SortedDescendingHeaderStyle BackColor="#15524A" />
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
            <asp:PostBackTrigger ControlID="Cmd_GetOTP" />
            <asp:PostBackTrigger ControlID="ImageButton1" />
            <%--<asp:PostBackTrigger ControlID="Cmd_Verify" />--%>
        </Triggers>
    </asp:UpdatePanel>


</asp:Content>


