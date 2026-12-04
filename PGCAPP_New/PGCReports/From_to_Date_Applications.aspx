<%@ Page Title="" Language="C#" MasterPageFile="~/PGC/PGCSite.Master" AutoEventWireup="true" CodeBehind="From_to_Date_Applications.aspx.cs" Inherits="PGCAPP_New.PGCReports.From_to_Date_Applications" %>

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
                                    <h5>Date wise Applications Received Details</h5>
                                    <asp:HiddenField ID="hidCSRF" runat="server" />

                                </div>
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-sm-2">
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
                                            <asp:Label ID="Label16" runat="server" Text="From Date"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="fdate" CssClass="form-control" runat="server" MaxLength="10" ValidationGroup="VGroup3"></asp:TextBox>
                                                <ajaxToolkit:CalendarExtender ID="fdate_CalendarExtender" runat="server" BehaviorID="fdate_CalendarExtender" Format="dd/MM/yyyy" TargetControlID="fdate" />
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                                                    ControlToValidate="fdate" Display="None" ErrorMessage="Select From Date" ValidationGroup="VGroup3" ForeColor="Red"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator1_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator1_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator1">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>

                                        <div class="col-sm-2">
                                            <asp:Label ID="Label4" runat="server" Text="To Date"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:TextBox ID="tdate" CssClass="form-control" runat="server" MaxLength="10" ValidationGroup="VGroup3"></asp:TextBox>
                                                <ajaxToolkit:CalendarExtender ID="tdate_CalendarExtender" runat="server" BehaviorID="tdate_CalendarExtender" Format="dd/MM/yyyy" TargetControlID="tdate" />
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="tdate" Display="None" ErrorMessage="Select To Date" ValidationGroup="VGroup3" ForeColor="Red"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator2_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator2_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator2">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                        <div class="col-sm-3">
                                            <asp:Label ID="Label5" runat="server" Text="Category"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: white">*</span>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_Category" CssClass="form-control" runat="server" DataSourceID="SqlDataSource3" DataTextField="Category_name_eng" DataValueField="Category_code"></asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Category_Combo_Qry" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-sm-5">
                                            <span style="color: #cc3300">Note: 'Select Category' means All Categories</span>
                                        </div>
                                        <div class="col-sm-3">
                                            <asp:Label ID="Label6" runat="server" Text="Status"></asp:Label>
                                            <div class="form-group">
                                                <asp:RadioButtonList ID="rbl_status" runat="server" RepeatDirection="Horizontal" ValidationGroup="VGroup3">
                                                    <asp:ListItem Value="P" Selected="True">Pending</asp:ListItem>
                                                    <asp:ListItem Value="C">Closed</asp:ListItem>
                                                    <asp:ListItem Value="B">Both</asp:ListItem>
                                                </asp:RadioButtonList>
                                            </div>
                                        </div>

                                        <div class="col-sm-2">
                                            <asp:Label ID="Label1" runat="server" Text="W" Style="color: white"></asp:Label>
                                            <div class="form-group">
                                                <asp:Button ID="Cmd_Show" CssClass="btn btn-primary btn-block btn-sm" runat="server" Text="Show" ValidationGroup="VGroup3" OnClick="Cmd_Show_Click" />

                                            </div>
                                        </div>
                                        <div class="col-sm-2">
                                            <asp:Label ID="Label7" runat="server" Text="W" Style="color: white"></asp:Label>
                                            <div class="form-group">
                                                <asp:Button ID="Cmd_Excel" CssClass="btn btn-secondary btn-block btn-sm" runat="server" Text="Export to Excel" ValidationGroup="VGroup3" OnClick="Cmd_Excel_Click" />
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-sm-12">

                                            <asp:GridView ID="GridView1" runat="server" CellPadding="4" DataSourceID="SqlDataSource4"
                                                ForeColor="#333333" GridLines="None" AutoGenerateColumns="False" DataKeyNames="PGC NO">
                                                <RowStyle BackColor="#E3EAEB" Font-Names='Verdana' Font-Size='Small' />
                                                <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                                                <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                                                <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" Font-Names='Verdana' Font-Size='Small' />
                                                <EditRowStyle BackColor="#7C6F57" />
                                                <AlternatingRowStyle BackColor="White" />
                                                <Columns>
                                                    <asp:BoundField DataField="Taluk Name" HeaderText="Taluk Name" SortExpression="Taluk Name">
                                                        <HeaderStyle HorizontalAlign="Left" />
                                                        <ItemStyle HorizontalAlign="Left" />
                                                    </asp:BoundField>
                                                    <asp:BoundField DataField="PGC NO" HeaderText="PGC NO" ReadOnly="True" SortExpression="PGC NO" />
                                                    <asp:BoundField DataField="PGC Name" HeaderText="PGC Name" SortExpression="PGC Name">
                                                        <HeaderStyle HorizontalAlign="Left" />
                                                        <ItemStyle HorizontalAlign="Left" />
                                                    </asp:BoundField>
                                                    <asp:BoundField DataField="PGC Date" HeaderText="PGC Date" ReadOnly="True" SortExpression="PGC Date" />
                                                    <asp:BoundField DataField="Subject" HeaderText="Subject" SortExpression="Subject">
                                                        <HeaderStyle HorizontalAlign="Left" Width="200px" />
                                                        <ItemStyle HorizontalAlign="Left" />
                                                    </asp:BoundField>
                                                    <asp:BoundField DataField="Office Name" HeaderText="Office Name" SortExpression="Office Name">
                                                        <HeaderStyle HorizontalAlign="Left" />
                                                        <ItemStyle HorizontalAlign="Left" />
                                                    </asp:BoundField>
                                                    <asp:BoundField DataField="Category" HeaderText="Category" SortExpression="Category">
                                                        <HeaderStyle HorizontalAlign="Left" />
                                                        <ItemStyle HorizontalAlign="Left" />
                                                    </asp:BoundField>
                                                    <asp:BoundField DataField="PGC Status" HeaderText="PGC Status" SortExpression="PGC Status">
                                                        <HeaderStyle HorizontalAlign="Left" />
                                                        <ItemStyle HorizontalAlign="Left" />
                                                    </asp:BoundField>
                                                    <asp:BoundField DataField="Closed Date" HeaderText="Closed Date" ReadOnly="True"
                                                        SortExpression="Closed Date" />
                                                </Columns>
                                            </asp:GridView>
                                            <asp:SqlDataSource ID="SqlDataSource4" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                                SelectCommand="From_To_Date_Applications_Grid" SelectCommandType="StoredProcedure">
                                                <SelectParameters>
                                                    <asp:ControlParameter ControlID="DDL_State" DefaultValue="0" Name="Scode" PropertyName="SelectedValue"
                                                        Type="String" />
                                                    <asp:ControlParameter ControlID="DDL_District" DefaultValue="0" Name="Dcode" PropertyName="SelectedValue"
                                                        Type="String" />
                                                    <asp:ControlParameter ControlID="fdate" Type="String" DefaultValue="0" Name="fdate" />
                                                    <asp:ControlParameter ControlID="tdate" Type="String" DefaultValue="0" Name="tdate" />
                                                    <asp:ControlParameter ControlID="ddl_category" DefaultValue="0" Name="cat" Type="Int16" />
                                                    <asp:ControlParameter ControlID="rbl_status" DefaultValue="P" Name="pstatus" PropertyName="SelectedValue"
                                                        Type="String" />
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
            <asp:PostBackTrigger ControlID="Cmd_Show" />
            <asp:PostBackTrigger ControlID="Cmd_Excel" />
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>

