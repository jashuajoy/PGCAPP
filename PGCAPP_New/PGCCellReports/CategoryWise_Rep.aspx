<%@ Page Title="PGC Cell Category Wise Report" Language="C#" MasterPageFile="~/PGC/PGCSite.Master" AutoEventWireup="true" CodePage="65001" CodeBehind="CategoryWise_Rep.aspx.cs" Inherits="PGCAPP_New.PGCCellReports.CategoryWise_Rep" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <meta charset="utf-8" />
    <style>
        .category-report-page {
            max-width: 1700px;
            margin: 0 auto;
            padding: 22px 18px 40px;
            color: #352a24;
        }

        .category-heading {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 14px;
            margin-bottom: 20px;
        }

        .category-heading-mark {
            display: flex;
            width: 46px;
            height: 46px;
            flex: 0 0 46px;
            align-items: center;
            justify-content: center;
            border-radius: 11px;
            background: #f7eee8;
            color: #762b00;
            font-size: 22px;
            font-weight: 750;
        }

        .category-eyebrow {
            margin-bottom: 4px;
            color: #9a6546;
            font-size: 10px;
            font-weight: 750;
            letter-spacing: .12em;
            text-transform: uppercase;
        }

        .category-heading h1 {
            margin: 0;
            color: #531f00;
            font-size: 24px;
            font-weight: 750;
            line-height: 1.25;
        }

        .category-heading p {
            margin: 5px 0 0;
            color: #786b62;
            font-size: 13px;
        }

        .category-card {
            min-width: 0;
            padding: 21px;
            border: 1px solid #eee4dd;
            border-radius: 12px;
            background: #fff;
            box-shadow: 0 2px 9px rgba(61,35,20,.045);
        }

        .category-filter-card {
            margin-bottom: 20px;
        }

        .category-card-heading {
            margin-bottom: 17px;
        }

        .category-card-heading h2 {
            margin: 0;
            color: #531f00;
            font-size: 17px;
            font-weight: 750;
        }

        .category-card-heading p {
            margin: 5px 0 0;
            color: #81736a;
            font-size: 12px;
        }

        .category-filter-grid {
            display: grid;
            grid-template-columns: repeat(12, minmax(0, 1fr));
            gap: 16px 14px;
        }

        .category-field {
            min-width: 0;
            grid-column: span 3;
        }

        .category-field-label {
            display: block;
            margin-bottom: 7px;
            color: #40332c;
            font-size: 12px;
            font-weight: 700;
        }

        .category-report-page .form-control {
            width: 100%;
            min-width: 0;
            height: 41px;
            border: 1px solid #dfd4cd;
            border-radius: 8px;
            padding: 7px 11px;
            background: #fff;
            color: #352a24;
            font-size: 13px;
            box-shadow: none;
        }

        .category-report-page .form-control:focus {
            border-color: #a65b31;
            outline: 0;
            box-shadow: 0 0 0 .2rem rgba(118,43,0,.11);
        }

        .category-report-page .form-control:disabled {
            background: #f7f3f0;
            color: #62564f;
            opacity: 1;
        }

        .category-status-list {
            display: flex;
            min-height: 41px;
            align-items: center;
            flex-wrap: wrap;
            gap: 7px 14px;
            padding: 4px 0;
        }

        .category-status-list input {
            margin-right: 4px;
            accent-color: #762b00;
        }

        .category-status-list label {
            margin: 0 5px 0 0;
            color: #51443d;
            font-size: 12px;
            font-weight: 500;
            cursor: pointer;
        }

        .category-filter-footer {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 12px;
            margin-top: 19px;
            padding-top: 16px;
            border-top: 1px solid #f0e8e2;
        }

        .category-filter-note {
            color: #786b62;
            font-size: 12px;
        }

        .category-filter-note strong {
            color: #762b00;
        }

        .category-filter-buttons {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 9px;
        }

        .category-report-page .btn-report-primary,
        .category-report-page .btn-report-secondary {
            min-height: 40px;
            border-radius: 8px;
            padding: 9px 17px;
            font-size: 12px;
            font-weight: 700;
        }

        .category-report-page .btn-report-primary {
            border: 1px solid #762b00;
            background: #762b00;
            color: #fff;
        }

        .category-report-page .btn-report-primary:hover,
        .category-report-page .btn-report-primary:focus {
            border-color: #531f00;
            background: #531f00;
            color: #fff;
        }

        .category-report-page .btn-report-secondary {
            border: 1px solid #d8c7ba;
            background: #fff;
            color: #65351b;
        }

        .category-report-page .btn-report-secondary:hover,
        .category-report-page .btn-report-secondary:focus {
            border-color: #a65b31;
            background: #fbf6f2;
            color: #531f00;
        }

        .category-report-page .btn-report-secondary:disabled {
            border-color: #e7dfd9;
            background: #f5f2ef;
            color: #a39a94;
            cursor: not-allowed;
            opacity: 1;
        }

        .category-table-wrap {
            width: 100%;
            overflow-x: auto;
            border: 1px solid #eee4dd;
            border-radius: 9px;
            -webkit-overflow-scrolling: touch;
        }

        .category-grid {
            width: 100%;
            min-width: 1350px;
            margin: 0;
            border-collapse: separate;
            border-spacing: 0;
            color: #42362f;
            font-size: 12px;
        }

        .category-grid th {
            padding: 12px 11px;
            border-bottom: 1px solid #e9dcd2;
            background: #fcf8f5;
            color: #5b3928;
            font-weight: 700;
            text-align: left;
            white-space: nowrap;
        }

        .category-grid td {
            padding: 10px 11px;
            border-bottom: 1px solid #f0eae5;
            vertical-align: middle;
        }

        .category-grid tr:last-child td {
            border-bottom: 0;
        }

        .category-grid tr:hover td {
            background: #fdfaf8;
        }

        .category-grid a {
            color: #762b00;
            font-weight: 750;
            text-decoration: none;
        }

        .category-grid a:hover {
            color: #531f00;
            text-decoration: underline;
        }

        .category-grid-empty {
            padding: 24px !important;
            color: #786b62;
            text-align: center;
            background: #fcf8f5;
        }

        .category-progress-overlay {
            position: fixed;
            z-index: 2000;
            inset: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 1rem;
            background: rgba(45,31,23,.28);
        }

        .category-progress-card {
            display: flex;
            align-items: center;
            gap: .8rem;
            padding: 1rem 1.25rem;
            border: 1px solid #eee4dd;
            border-radius: 12px;
            background: #fff;
            color: #531f00;
            box-shadow: 0 12px 36px rgba(40,24,14,.16);
            font-weight: 600;
        }

        .category-progress-card img {
            width: 34px;
            height: 34px;
        }

        .category-required-mark {
            margin-left: 3px;
            color: #b42318;
            font-weight: 750;
        }

        @media (max-width: 900px) {
            .category-field { grid-column: span 6; }
        }

        @media (max-width: 600px) {
            .category-report-page { padding: 12px 10px 24px; }
            .category-card { padding: 15px; }
            .category-heading h1 { font-size: 20px; }
            .category-field { grid-column: span 12; }
            .category-filter-footer { align-items: stretch; }
            .category-filter-buttons { width: 100%; }
            .category-filter-buttons .btn { flex: 1 1 auto; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" ScriptMode="Release" />

    <asp:UpdateProgress ID="updProgress" AssociatedUpdatePanelID="UpdatePanel1" runat="server">
        <ProgressTemplate>
            <div class="category-progress-overlay">
                <div class="category-progress-card">
                    <img alt="" src="../Imgs/waiting.gif" />
                    <span>Loading report...</span>
                </div>
            </div>
        </ProgressTemplate>
    </asp:UpdateProgress>

    <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <div class="category-report-page">
                <div class="category-heading">
                    <div class="category-heading-mark" aria-hidden="true">&#9638;</div>
                    <div>
                        <div class="category-eyebrow">PGC Cell Reports</div>
                        <h1>Category-wise Report</h1>
                        <p>Review pending, disposed, or all applications by category and taluk.</p>
                    </div>
                </div>

                <asp:Panel ID="Panel1" runat="server">
                    <asp:HiddenField ID="hidCSRF" runat="server" />
                    <asp:HiddenField ID="Hyear" runat="server" />

                    <section class="category-card category-filter-card">
                        <div class="category-card-heading">
                            <h2>Report filters</h2>
                            <p>Select the category, year, status, and optional taluk scope.</p>
                        </div>

                        <div class="category-filter-grid">
                            <div class="category-field">
                                <asp:Label ID="Label2" runat="server" AssociatedControlID="DDL_State" CssClass="category-field-label" Text="State" />
                                <asp:DropDownList ID="DDL_State" runat="server" CssClass="form-control" AutoPostBack="True"
                                    DataSourceID="SqlDataSource1" DataTextField="State_name_Eng" DataValueField="State_code" Enabled="False" />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="DDL_State"
                                    Display="None" ErrorMessage="Select State" ForeColor="Red" InitialValue="0"
                                    SetFocusOnError="True" ValidationGroup="VGroup3" />
                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator4_ValidatorCalloutExtender"
                                    runat="server" BehaviorID="RequiredFieldValidator4_ValidatorCalloutExtender"
                                    TargetControlID="RequiredFieldValidator4" />
                            </div>

                            <div class="category-field">
                                <asp:Label ID="Label3" runat="server" AssociatedControlID="DDL_District" CssClass="category-field-label" Text="District" />
                                <asp:DropDownList ID="DDL_District" runat="server" CssClass="form-control" AutoPostBack="True"
                                    DataSourceID="SqlDataSource2" DataTextField="district_name_Eng" DataValueField="district_code" Enabled="False" />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="DDL_District"
                                    Display="None" ErrorMessage="Select District" ForeColor="Red" InitialValue="0"
                                    SetFocusOnError="True" ValidationGroup="VGroup3" />
                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator5_ValidatorCalloutExtender"
                                    runat="server" BehaviorID="RequiredFieldValidator5_ValidatorCalloutExtender"
                                    TargetControlID="RequiredFieldValidator5" />
                            </div>

                            <div class="category-field">
                                <asp:Label ID="Label17" runat="server" AssociatedControlID="DDL_Taluk" CssClass="category-field-label" Text="Taluk" />
                                <asp:DropDownList ID="DDL_Taluk" runat="server" CssClass="form-control"
                                    DataSourceID="SqlDataSource5" DataTextField="taluk_name_eng" DataValueField="taluk_code"
                                    OnDataBound="DDL_Taluk_DataBound" />
                            </div>

                            <div class="category-field">
                                <asp:Label ID="Label4" runat="server" AssociatedControlID="DDL_Category" CssClass="category-field-label" Text="Category">
                                    <span class="category-required-mark">*</span>
                                </asp:Label>
                                <asp:DropDownList ID="DDL_Category" runat="server" CssClass="form-control"
                                    DataSourceID="SqlDataSource3" DataTextField="Category_name_eng" DataValueField="Category_code" />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="DDL_Category"
                                    Display="None" ErrorMessage="Select Category" ForeColor="Red" InitialValue="0"
                                    SetFocusOnError="True" ValidationGroup="VGroup3" />
                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator6_ValidatorCalloutExtender"
                                    runat="server" BehaviorID="RequiredFieldValidator6_ValidatorCalloutExtender"
                                    TargetControlID="RequiredFieldValidator6" />
                            </div>

                            <div class="category-field">
                                <asp:Label ID="Label5" runat="server" AssociatedControlID="DDL_Year" CssClass="category-field-label" Text="Year" />
                                <asp:DropDownList ID="DDL_Year" runat="server" CssClass="form-control"
                                    DataSourceID="SqlDataSource6" DataTextField="Year_name" DataValueField="year_code"
                                    AutoPostBack="True" OnSelectedIndexChanged="DDL_Year_SelectedIndexChanged" />
                            </div>

                            <div class="category-field">
                                <asp:Label ID="Label6" runat="server" AssociatedControlID="rbl_status" CssClass="category-field-label" Text="Application status" />
                                <asp:RadioButtonList ID="rbl_status" runat="server" RepeatDirection="Horizontal"
                                    CssClass="category-status-list" ValidationGroup="VGroup3">
                                    <asp:ListItem Value="P" Selected="True">Pending</asp:ListItem>
                                    <asp:ListItem Value="C">Closed</asp:ListItem>
                                    <asp:ListItem Value="B">Both</asp:ListItem>
                                </asp:RadioButtonList>
                            </div>
                        </div>

                        <div class="category-filter-footer">
                            <div class="category-filter-note">
                                <strong>Note:</strong> Selecting <strong>Select Year</strong> includes all years.
                            </div>
                            <div class="category-filter-buttons">
                                <asp:Button ID="Cmd_Show" runat="server" Text="Show report"
                                    CssClass="btn btn-report-primary" ValidationGroup="VGroup3" OnClick="Cmd_Show_Click" />
                                <asp:Button ID="Cmd_Excel" runat="server" Text="Export to Excel"
                                    CssClass="btn btn-report-secondary" ValidationGroup="VGroup3" OnClick="Cmd_Excel_Click" />
                            </div>
                        </div>
                    </section>

                    <section class="category-card">
                        <div class="category-card-heading">
                            <h2>Application details</h2>
                            <p>Use the PGC number link to open an application in a separate tab.</p>
                        </div>
                        <div class="category-table-wrap">
                            <asp:GridView ID="GridView1" runat="server" CellPadding="0"
                                GridLines="None" AutoGenerateColumns="False"
                                CssClass="category-grid" DataKeyNames="PGC NO" DataSourceID="SqlDataSource4"
                                OnRowDataBound="GridView1_RowDataBound"
                                EmptyDataText="Run the report to view results."
                                <EmptyDataRowStyle CssClass="category-grid-empty" />
                                UseAccessibleHeader="True">
                                <Columns>
                                    <asp:BoundField DataField="State Name" HeaderText="State" SortExpression="State Name" />
                                    <asp:BoundField DataField="District Name" HeaderText="District" SortExpression="District Name" />
                                    <asp:BoundField DataField="Taluk Name" HeaderText="Taluk" SortExpression="Taluk Name" />
                                    <asp:HyperLinkField DataNavigateUrlFields="PGC NO"
                                        DataNavigateUrlFormatString="~/ViewGrievance.aspx?pgc_no={0}"
                                        DataTextField="PGC NO" HeaderText="PGC No" Target="_blank" />
                                    <asp:BoundField DataField="PGC NO" HeaderText="PGC NO" ReadOnly="True" SortExpression="PGC NO" />
                                    <asp:BoundField DataField="PGC Name" HeaderText="Applicant" SortExpression="PGC Name" />
                                    <asp:BoundField DataField="PGC Date" HeaderText="PGC Date" ReadOnly="True" SortExpression="PGC Date" />
                                    <asp:BoundField DataField="Subject" HeaderText="Subject" SortExpression="Subject" />
                                    <asp:BoundField DataField="Action Dept" HeaderText="Action Department" SortExpression="Action Dept" />
                                    <asp:BoundField DataField="Office Name" HeaderText="Office" SortExpression="Office Name" />
                                    <asp:BoundField DataField="Category" HeaderText="Category" SortExpression="Category" />
                                    <asp:BoundField DataField="Pendency Days" HeaderText="Pendency Days" ReadOnly="True" SortExpression="Pendency Days" />
                                    <asp:BoundField DataField="Status" HeaderText="Status" ReadOnly="True" SortExpression="Status" />
                                </Columns>
                            </asp:GridView>
                        </div>
                    </section>

                    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                        ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                        SelectCommand="State_Combo_Qry" SelectCommandType="StoredProcedure" />

                    <asp:SqlDataSource ID="SqlDataSource2" runat="server"
                        ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                        SelectCommand="District_Combo_Qry" SelectCommandType="StoredProcedure">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="DDL_State" DefaultValue="0" Name="Scode"
                                PropertyName="SelectedValue" Type="String" />
                        </SelectParameters>
                    </asp:SqlDataSource>

                    <asp:SqlDataSource ID="SqlDataSource3" runat="server"
                        ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                        SelectCommand="Category_Combo_Qry" SelectCommandType="StoredProcedure" />

                    <asp:SqlDataSource ID="SqlDataSource5" runat="server"
                        ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                        SelectCommand="Taluk_Combo_Qry" SelectCommandType="StoredProcedure">
                        <SelectParameters>
                            <asp:SessionParameter Name="Scode" SessionField="Statecode" Type="String" />
                            <asp:SessionParameter Name="dcode" SessionField="Distcode" Type="String" />
                        </SelectParameters>
                    </asp:SqlDataSource>

                    <asp:SqlDataSource ID="SqlDataSource6" runat="server"
                        ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                        SelectCommand="Year_Combo_Qry" SelectCommandType="StoredProcedure" />

                    <asp:SqlDataSource ID="SqlDataSource4" runat="server"
                        ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                        SelectCommand="PGCCell_Category_Wise_Grid" SelectCommandType="StoredProcedure">
                        <SelectParameters>
                            <asp:SessionParameter Name="Scode" SessionField="Statecode" Type="String" />
                            <asp:SessionParameter Name="Dcode" SessionField="Distcode" Type="String" />
                            <asp:ControlParameter ControlID="DDL_Category" DefaultValue="0" Name="cat"
                                PropertyName="SelectedValue" Type="Int16" />
                            <asp:ControlParameter ControlID="Hyear" DefaultValue="0" Name="yr"
                                PropertyName="Value" Type="String" />
                            <asp:ControlParameter ControlID="rbl_status" DefaultValue="0" Name="pstatus"
                                PropertyName="SelectedValue" Type="String" />
                            <asp:ControlParameter ControlID="DDL_Taluk" DefaultValue="0" Name="Talukcode"
                                PropertyName="SelectedValue" Type="String" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                </asp:Panel>
            </div>
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="Cmd_Show" />
            <asp:PostBackTrigger ControlID="Cmd_Excel" />
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>