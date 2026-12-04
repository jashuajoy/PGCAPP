<%@ Page Title="" Language="C#" MasterPageFile="~/PGCStateAdm/StateAdmSite.Master" AutoEventWireup="true" CodeBehind="UserActivityLog_Report.aspx.cs" Inherits="PGCAPP_New.PGCStateAdm.UserActivityLog_Report" %>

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

            if (document.getElementById("<%=txt_Username.ClientID%>").value == "") {
                alert("Enter Username ..");
                document.getElementById("<%=txt_Username.ClientID%>").focus();
                return false;
            }
            if (CheckAlphaNumeric.test(document.getElementById("<%=txt_Username.ClientID%>").value) == false) {
                alert("Special Character not allowed in Username Field.");
                document.getElementById("<%=txt_Username.ClientID%>").focus();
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
                                    <h5>User Activity Log Report</h5>
                                    <asp:HiddenField ID="hidCSRF" runat="server" />

                                </div>
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-3">
                                            <asp:Label ID="Label10" runat="server" Text="Username:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_Username" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3"></asp:TextBox>
                                            </div>
                                        </div>
                                        <div class="col-4">
                                            <asp:Label ID="Label2" runat="server" Text="Select Activity:"></asp:Label>
                                           <%-- <span style="font-size: 15pt; font-family: Arial; color: red">*</span>--%>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_Activity" runat="server" CssClass="form-control" DataSourceID="SqlDataSource1" DataTextField="Activity_name" DataValueField="activity_code">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                                    SelectCommand="Activity_Combo_Qry" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                            </div>
                                        </div>
                                        <div class="col-3">
                                            <asp:Label ID="Label3" runat="server" Text="Select Date:"></asp:Label>
                                           <%-- <span style="font-size: 15pt; font-family: Arial; color: red">*</span>--%>
                                            <div class="form-group">
                                                <asp:TextBox ID="TextBox1" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3"></asp:TextBox>
                                                <ajaxToolkit:CalendarExtender ID="TextBox1_CalendarExtender" runat="server" BehaviorID="TextBox1_CalendarExtender" Format="dd/MM/yyyy" TargetControlID="TextBox1" />
                                            </div>
                                        </div>
                                        <div class="col-2">
                                            <asp:Label ID="Label1" runat="server" Text="W" ForeColor="White"></asp:Label>
                                            <div class="form-group">
                                                <asp:Button ID="Cmd_Show" CssClass="btn btn-secondary btn-block btn-lg" runat="server" Text="Show" ValidationGroup="VGroup3" OnClientClick="return ConfirmToSave();" OnClick="Cmd_Show_Click" />
                                            </div>
                                        </div>

                                    </div>


                                    <div class="row">
                                        <div class="col-12 overflow-auto">
                                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                                                CellPadding="4" DataSourceID="SqlDataSource3" ForeColor="#333333"
                                                GridLines="None" OnSelectedIndexChanged="GridView1_SelectedIndexChanged" OnRowDataBound="GridView1_RowDataBound">
                                                <AlternatingRowStyle BackColor="White" />
                                                <Columns>
                                                    <asp:BoundField DataField="SLNo" HeaderText="SLNo" ReadOnly="True" SortExpression="SLNo" />
                                                    <asp:BoundField DataField="Activity Date" HeaderText="Activity Date" ReadOnly="True" SortExpression="Activity Date" />
                                                    <asp:BoundField DataField="Login ID" HeaderText="Login ID"  SortExpression="Login ID" />
                                                    <asp:BoundField DataField="Activity Name" HeaderText="Activity Name"  SortExpression="Activity Name" />
                                                    <asp:BoundField DataField="IP" HeaderText="IP"  SortExpression="IP" />
                                                    <asp:BoundField DataField="MAC" HeaderText="MAC" SortExpression="MAC" />
                                                    <asp:BoundField DataField="Action On" HeaderText="Action On"  SortExpression="Action On"></asp:BoundField>
                                                </Columns>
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
                                            <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                                SelectCommand="Login_Activity_Log_Grid_Qry" SelectCommandType="StoredProcedure">
                                                <SelectParameters>
                                                    <asp:ControlParameter ControlID="txt_username" DefaultValue=" " Name="username" PropertyName="Text" Type="String" />
                                                    <asp:ControlParameter ControlID="TextBox1" Name="msgdate" PropertyName="Text" Type="String" DefaultValue=" " />
                                                    <asp:ControlParameter ControlID="DDL_Activity" DefaultValue="0" Name="activity_code"  PropertyName="SelectedValue" Type="Int16" />
                                                </SelectParameters>
                                            </asp:SqlDataSource>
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
            <asp:PostBackTrigger ControlID="Cmd_Show" />
        </Triggers>
    </asp:UpdatePanel>


</asp:Content>

