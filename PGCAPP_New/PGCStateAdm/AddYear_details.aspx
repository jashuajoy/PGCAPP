<%@ Page Title="" Language="C#" MasterPageFile="~/PGCStateAdm/StateAdmSite.Master" AutoEventWireup="true" CodeBehind="AddYear_details.aspx.cs" Inherits="PGCAPP_New.PGCStateAdm.AddYear_details" %>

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

            if (document.getElementById("<%=txt_Yname_Eng.ClientID%>").value == "") {
                alert("Enter Year.");
                document.getElementById("<%=txt_Yname_Eng.ClientID%>").focus();
                return false;
            }
            if (checkYear.test(document.getElementById("<%=txt_Yname_Eng.ClientID%>").value) == false) {
                alert("Only Digits are allowed in  Year Field.");
                document.getElementById("<%=txt_Yname_Eng.ClientID%>").focus();
                return false;
            }

            var chk = window.confirm("Are you sure to Save this Record.....?")
            if (chk)
                return true;
            else
                return false;
        }

        function ConfirmToUpdate() {

            if (document.getElementById("<%=txt_Yname_Eng.ClientID%>").value == "") {
                alert("Enter Year.");
                document.getElementById("<%=txt_Yname_Eng.ClientID%>").focus();
                return false;
            }
            if (checkYear.test(document.getElementById("<%=txt_Yname_Eng.ClientID%>").value) == false) {
               alert("Only Digits are allowed in  Year Field.");
                document.getElementById("<%=txt_Yname_Eng.ClientID%>").focus();
                return false;
            }

            var chk = window.confirm("Are you sure to Update this Record.....?")
            if (chk)
                return true;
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
                    <div class="col-md-6 mx-auto">
                        <br />
                        <asp:Panel ID="Panel2" runat="server">
                            <div class="card">
                                <div class="card-header">
                                    <h5>Add Year Details</h5>
                                    <asp:HiddenField ID="hidCSRF" runat="server" />

                                </div>
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-12">
                                            <asp:Label ID="Label10" runat="server" Text="Enter Year:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_Yname_Eng" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="txt_Yname_Eng" Display="None" ErrorMessage="Enter Year" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator9_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator9_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator9">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txt_Yname_Eng" Display="None" ErrorMessage="Enter only Digits." ForeColor="Red" SetFocusOnError="True" ValidationExpression="\d{4}" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator2_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator2_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator2">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>

                                    </div>


                                    <div class="row">

                                        <div class="col-3">
                                            <asp:Button ID="Cmd_Save" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text="Save" ValidationGroup="VGroup3" OnClick="Cmd_Save_Click" OnClientClick="return ConfirmToSave();" />
                                        </div>
                                        <div class="col-3">
                                            <asp:Button ID="Cmd_Update" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text="Update" ValidationGroup="VGroup3" OnClick="Cmd_Update_Click" OnClientClick="return ConfirmToUpdate();" />
                                        </div>
                                        <div class="col-3">
                                            <asp:Button ID="Cmd_Clear" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text="Clear" ValidationGroup="VGroup4" OnClick="Cmd_Clear_Click" />
                                        </div>
                                        <div class="col-3">
                                            <asp:Button ID="Cmd_Close" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text="Close" ValidationGroup="VGroup4" OnClick="Cmd_Close_Click" />
                                        </div>

                                    </div>

                                    <div class="row">
                                        <div class="col-12">
                                        </div>
                                    </div>
                                    <br />
                                    <div class="row">
                                        <asp:HiddenField ID="Ycode" runat="server" />
                                        <div class="col-sm-12 overflow-auto">
                                            <div class="form-group">
                                                <asp:GridView ID="GridView1" runat="server" CellPadding="4" ForeColor="#333333" GridLines="None" AllowPaging="True" AutoGenerateColumns="False" OnSelectedIndexChanged="GridView1_SelectedIndexChanged" DataKeyNames="Year Name" DataSourceID="SqlDataSource1">
                                                    <RowStyle BackColor="#E3EAEB" HorizontalAlign="Left" Font-Names="Verdana" Font-Size="small" />
                                                    <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" HorizontalAlign="Left" Font-Names="Verdana" Font-Size="small" />
                                                    <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                                                    <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                                                    <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" HorizontalAlign="Left" Font-Names="Verdana" Font-Size="small" />
                                                    <EditRowStyle BackColor="#7C6F57" HorizontalAlign="Left" Font-Names="Verdana" Font-Size="small" />
                                                    <AlternatingRowStyle BackColor="White" />
                                                    <Columns>
                                                        <asp:CommandField ShowSelectButton="True" />
                                                        <asp:BoundField DataField="Year Code" HeaderText="Year Code" SortExpression="Year Code" />
                                                        <asp:BoundField DataField="Year Name" HeaderText="Year Name" ReadOnly="True" SortExpression="Year Name" />
                                                        <asp:BoundField DataField="Date of Creation" HeaderText="Date of Creation" ReadOnly="True"
                                                            SortExpression="Date of Creation" />
                                                        <asp:BoundField DataField="Created By" HeaderText="Created By" SortExpression="Created By" />
                                                        <asp:BoundField DataField="Modification Date" HeaderText="Modification Date" ReadOnly="True"
                                                            SortExpression="Modification Date" />
                                                    </Columns>
                                                </asp:GridView>
                                                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                                    SelectCommand="Year_Grid_Qry" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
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
            <asp:PostBackTrigger ControlID="Cmd_Save" />
            <asp:PostBackTrigger ControlID="Cmd_Update" />
        </Triggers>
    </asp:UpdatePanel>


</asp:Content>
