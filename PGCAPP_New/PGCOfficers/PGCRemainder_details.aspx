<%@ Page Title="" Language="C#" MasterPageFile="~/PGCOfficers/OfficerSite.Master" AutoEventWireup="true" CodeBehind="PGCRemainder_details.aspx.cs" Inherits="PGCAPP_New.PGCOfficers.PGCRemainder_details" %>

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
                    <div class="col-md-12">
                        <asp:Panel ID="Panel1" runat="server">
                            <br />
                            <div class="card">
                                <div class="card-header">
                                    <h5>Remainder from PGC Section</h5>
                                    <asp:HiddenField ID="hidCSRF" runat="server" />

                                </div>
                                <div class="card-body">
                                    <div class="row">
                                        <asp:HiddenField ID="Hyear" runat="server" />
                                        <div class="col-sm-3">
                                            <asp:Label ID="Label2" runat="server" Text="State/ ರಾಜ್ಯ:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_State" CssClass="form-control" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="State_name_Eng" DataValueField="State_code" ValidationGroup="VGroup3" Enabled="False"></asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="State_Combo_Qry" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="DDL_State" Display="None" ErrorMessage="Select State" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator4_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator4_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator4">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>

                                        <div class="col-sm-3">
                                            <asp:Label ID="Label3" runat="server" Text="District/ ಜಿಲ್ಲೆ:"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_District" CssClass="form-control" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource2" DataTextField="district_name_Eng" DataValueField="district_code" ValidationGroup="VGroup3" Enabled="False"></asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="District_Combo_Qry" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="DDL_State" DefaultValue="0" Name="Scode" PropertyName="SelectedValue" Type="String" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="DDL_District" Display="None" ErrorMessage="Select District" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator5_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator5_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator5">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                        <div class="col-sm-2">
                                        </div>

                                        <div class="col-sm-2">
                                        </div>
                                        <div class="col-sm-2">
                                        </div>
                                    </div>




                                    <div class="row">
                                        <div class="col-sm-12">

                                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                                                CellPadding="4" DataSourceID="SqlDataSource4" ForeColor="#333333"
                                                GridLines="None" OnRowDataBound="GridView1_RowDataBound">
                                                <AlternatingRowStyle BackColor="White" />
                                                <Columns>
                                                    <asp:BoundField DataField="PGC_No" HeaderText="PGC_No" SortExpression="PGC_No" />
                                                    <asp:BoundField DataField="Remainder_no" HeaderText="Remainder_no" SortExpression="Remainder_no" />
                                                    <asp:BoundField DataField="Remainder Date" HeaderText="Remainder Date" ReadOnly="True" SortExpression="Remainder Date" />
                                                    <asp:BoundField DataField="Remarks" HeaderText="Remarks" SortExpression="Remarks" />
                                                    <asp:BoundField DataField="PGC_Name" HeaderText="PGC_Name" SortExpression="PGC_Name" />
                                                    <asp:BoundField DataField="PGC Date" HeaderText="PGC Date" ReadOnly="True" SortExpression="PGC Date" />
                                                    <asp:BoundField DataField="PSubject" HeaderText="PSubject" SortExpression="PSubject" />
                                                    <asp:BoundField DataField="scanned_image_path" HeaderText="scanned_image_path" SortExpression="scanned_image_path" />
                                                    <asp:BoundField DataField="scanned_image_type" HeaderText="scanned_image_type" SortExpression="scanned_image_type" />
                                                    <asp:TemplateField HeaderText="Scanned Letter">
                                                        <ItemTemplate>
                                                            <asp:HyperLink ID="HyperLink1" runat="server"></asp:HyperLink>
                                                        </ItemTemplate>
                                                    </asp:TemplateField>

                                                </Columns>
                                                <EditRowStyle BackColor="#2461BF" />
                                                <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                                                <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                                                <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Center" />
                                                <RowStyle BackColor="#EFF3FB" />
                                                <SelectedRowStyle BackColor="#D1DDF1" Font-Bold="True" ForeColor="#333333" />
                                                <SortedAscendingCellStyle BackColor="#F5F7FB" />
                                                <SortedAscendingHeaderStyle BackColor="#6D95E1" />
                                                <SortedDescendingCellStyle BackColor="#E9EBEF" />
                                                <SortedDescendingHeaderStyle BackColor="#4870BE" />
                                            </asp:GridView>
                                            <asp:SqlDataSource ID="SqlDataSource4" runat="server"
                                                ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                                SelectCommand="Show_Remainder_Grid_Qry"
                                                SelectCommandType="StoredProcedure">
                                                <SelectParameters>
                                                    <asp:ControlParameter ControlID="DDL_State" DefaultValue="0" Name="Scode"
                                                        PropertyName="SelectedValue" Type="String" />
                                                    <asp:ControlParameter ControlID="DDL_District" DefaultValue="0" Name="Dcode"
                                                        PropertyName="SelectedValue" Type="String" />
                                                    <asp:SessionParameter DefaultValue="0" Name="deptcode" SessionField="Deptcode"
                                                        Type="Int16" />
                                                    <asp:SessionParameter DefaultValue="0" Name="officecode" SessionField="Offcode"
                                                        Type="Int16" />
                                                </SelectParameters>
                                            </asp:SqlDataSource>

                                        </div>
                                    </div>

                                </div>
                                <br />
                        </asp:Panel>
                    </div>
                </div>
            </div>

        </ContentTemplate>
        <Triggers>
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>




