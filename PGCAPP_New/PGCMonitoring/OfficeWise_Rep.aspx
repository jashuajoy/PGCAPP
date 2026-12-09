<%@ Page Title="" Language="C#" MasterPageFile="~/PGCMonitoring/MonitoringSite.Master" AutoEventWireup="true" CodeBehind="OfficeWise_Rep.aspx.cs" Inherits="PGCAPP_New.PGCMonitoring.OfficeWise_Rep" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .officewise-page {
            max-width: 1720px;
            margin: 0 auto;
            padding: 24px 18px 40px;
            color: #352a24;
        }

        .officewise-heading {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 16px;
            margin-bottom: 22px;
        }

        .officewise-heading-main {
            display: flex;
            align-items: center;
            gap: 14px;
            min-width: 0;
        }

        .officewise-heading-mark {
            display: flex;
            flex: 0 0 48px;
            align-items: center;
            justify-content: center;
            width: 48px;
            height: 48px;
            border-radius: 12px;
            background: #f7eee8;
            color: #762b00;
            font-size: 24px;
            font-weight: 700;
        }

        .officewise-eyebrow {
            margin-bottom: 4px;
            color: #9a6546;
            font-size: 10px;
            font-weight: 750;
            letter-spacing: .12em;
            text-transform: uppercase;
        }

        .officewise-heading h1 {
            margin: 0;
            color: #531f00;
            font-size: 24px;
            font-weight: 750;
            line-height: 1.25;
        }

        .officewise-heading p {
            margin: 5px 0 0;
            color: #786b62;
            font-size: 13px;
        }

        .officewise-card {
            min-width: 0;
            padding: 22px;
            border: 1px solid #eee4dd;
            border-radius: 13px;
            background: #fff;
            box-shadow: 0 2px 9px rgba(61,35,20,.045);
        }

        .officewise-filter-card {
            margin-bottom: 22px;
        }

        .officewise-card-heading,
        .officewise-results-heading {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 10px;
            margin-bottom: 19px;
        }

        .officewise-card-heading h2,
        .officewise-results-heading h2 {
            margin: 0;
            color: #531f00;
            font-size: 17px;
            font-weight: 750;
        }

        .officewise-card-heading p,
        .officewise-results-heading p {
            margin: 5px 0 0;
            color: #81736a;
            font-size: 12px;
        }

        .officewise-scope-note {
            display: block;
            margin: 0 0 18px;
            padding: 10px 13px;
            border: 1px solid #eadbce;
            border-radius: 8px;
            background: #fcf8f5;
            color: #68432d;
            font-size: 12px;
            line-height: 1.5;
        }

        .officewise-filter-grid {
            display: grid;
            grid-template-columns: repeat(12, minmax(0, 1fr));
            gap: 17px 15px;
        }

        .officewise-field {
            min-width: 0;
            grid-column: span 3;
        }

        .officewise-field-label {
            display: block;
            margin-bottom: 7px;
            color: #40332c;
            font-size: 12px;
            font-weight: 700;
        }

        .officewise-page .form-control {
            width: 100%;
            min-width: 0;
            height: 41px;
            border: 1px solid #dfd4cd;
            border-radius: 8px;
            padding: 7px 11px;
            background-color: #fff;
            color: #352a24;
            font-size: 13px;
            box-shadow: none;
        }

        .officewise-page .form-control:focus {
            border-color: #a65b31;
            outline: 0;
            box-shadow: 0 0 0 .2rem rgba(118,43,0,.11);
        }

        .officewise-page .form-control:disabled {
            background: #f7f3f0;
            color: #62564f;
            opacity: 1;
        }

        .officewise-required {
            margin-left: 3px;
            color: #b42318;
            font-weight: 750;
        }

        .officewise-status-list {
            display: flex;
            min-height: 41px;
            align-items: center;
            flex-wrap: wrap;
            gap: 7px 14px;
            padding: 4px 0;
        }

        .officewise-status-list input {
            margin-right: 4px;
            accent-color: #762b00;
        }

        .officewise-status-list label {
            margin: 0;
            color: #51443d;
            font-size: 12px;
            font-weight: 500;
            cursor: pointer;
        }

        .officewise-filter-footer {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 14px;
            margin-top: 20px;
            padding-top: 17px;
            border-top: 1px solid #f0e8e2;
        }

        .officewise-filter-note {
            color: #786b62;
            font-size: 12px;
            line-height: 1.5;
        }

        .officewise-buttons {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 9px;
        }

        .officewise-page .btn-officewise-primary,
        .officewise-page .btn-officewise-secondary {
            min-height: 40px;
            border-radius: 8px;
            padding: 9px 17px;
            font-size: 12px;
            font-weight: 700;
            transition: background-color .15s ease, border-color .15s ease, box-shadow .15s ease;
        }

        .officewise-page .btn-officewise-primary {
            border: 1px solid #762b00;
            background: #762b00;
            color: #fff;
        }

        .officewise-page .btn-officewise-primary:hover,
        .officewise-page .btn-officewise-primary:focus {
            border-color: #531f00;
            background: #531f00;
            color: #fff;
            box-shadow: 0 0 0 .2rem rgba(118,43,0,.12);
        }

        .officewise-page .btn-officewise-secondary {
            border: 1px solid #d8c7ba;
            background: #fff;
            color: #65351b;
        }

        .officewise-page .btn-officewise-secondary:hover,
        .officewise-page .btn-officewise-secondary:focus {
            border-color: #a65b31;
            background: #fbf6f2;
            color: #531f00;
        }

        .officewise-page .btn-officewise-primary:disabled,
        .officewise-page .btn-officewise-secondary:disabled {
            border-color: #e7dfd9;
            background: #f5f2ef;
            color: #a39a94;
            cursor: not-allowed;
            opacity: 1;
        }

        .officewise-results-heading {
            align-items: flex-end;
            margin-bottom: 16px;
        }

        .officewise-results-hint {
            color: #8a817b;
            font-size: 11px;
        }

        .officewise-table-wrap {
            width: 100%;
            overflow-x: auto;
            border: 1px solid #eee4dd;
            border-radius: 9px;
            -webkit-overflow-scrolling: touch;
        }

        .officewise-grid {
            width: 100%;
            min-width: 1180px;
            margin: 0;
            border-collapse: separate;
            border-spacing: 0;
            color: #42362f;
            font-size: 12px;
        }

        .officewise-grid th {
            padding: 12px 11px;
            border: 0;
            border-bottom: 1px solid #612300;
            background: #762b00;
            color: #fff;
            font-size: 11px;
            font-weight: 700;
            text-align: left;
            white-space: nowrap;
        }

        .officewise-grid td {
            padding: 11px;
            border: 0;
            border-bottom: 1px solid #f0eae5;
            color: #42362f;
            vertical-align: top;
            white-space: nowrap;
        }

        .officewise-grid tr:nth-child(even) td {
            background: #fcf8f5;
        }

        .officewise-grid tr:hover td {
            background: #f8eee7;
        }

        .officewise-grid tr:last-child td {
            border-bottom: 0;
        }

        .officewise-grid td:nth-child(5) {
            min-width: 260px;
            max-width: 440px;
            white-space: normal;
            overflow-wrap: anywhere;
        }

        .officewise-grid a {
            color: #8a3608;
            font-weight: 700;
            text-decoration: none;
        }

        .officewise-grid a:hover {
            color: #531f00;
            text-decoration: underline;
        }

        .officewise-progress-overlay {
            position: fixed;
            z-index: 2000;
            inset: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 16px;
            background: rgba(45,31,23,.28);
        }

        .officewise-progress-card {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 16px 20px;
            border: 1px solid #eee4dd;
            border-radius: 12px;
            background: #fff;
            color: #531f00;
            box-shadow: 0 12px 36px rgba(40,24,14,.16);
            font-size: 13px;
            font-weight: 700;
        }

        .officewise-progress-card img {
            width: 34px;
            height: 34px;
        }

        @media (max-width: 1100px) {
            .officewise-field {
                grid-column: span 4;
            }
        }

        @media (max-width: 767px) {
            .officewise-page {
                padding: 15px 10px 25px;
            }

            .officewise-heading {
                margin-bottom: 16px;
            }

            .officewise-heading h1 {
                font-size: 20px;
            }

            .officewise-heading-mark {
                flex-basis: 42px;
                width: 42px;
                height: 42px;
                font-size: 21px;
            }

            .officewise-card {
                padding: 15px;
                border-radius: 10px;
            }

            .officewise-filter-grid {
                gap: 14px;
            }

            .officewise-field {
                grid-column: span 6;
            }

            .officewise-filter-footer {
                align-items: stretch;
            }

            .officewise-buttons {
                width: 100%;
            }

            .officewise-buttons input {
                flex: 1 1 145px;
            }
        }

        @media (max-width: 480px) {
            .officewise-field {
                grid-column: span 12;
            }

            .officewise-results-heading {
                align-items: flex-start;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" ScriptMode="Release" />

    <asp:UpdateProgress ID="updProgress" AssociatedUpdatePanelID="UpdatePanel1" runat="server">
        <ProgressTemplate>
            <div class="officewise-progress-overlay">
                <div class="officewise-progress-card">
                    <img alt="" src="../Imgs/waiting.gif" />
                    <span>Preparing office report...</span>
                </div>
            </div>
        </ProgressTemplate>
    </asp:UpdateProgress>

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <div class="container-fluid officewise-page">
                <asp:Panel ID="Panel1" runat="server">
                    <div class="officewise-heading">
                        <div class="officewise-heading-main">
                            <div class="officewise-heading-mark" aria-hidden="true">&#128202;</div>
                            <div>
                                <div class="officewise-eyebrow">Application monitoring</div>
                                <h1>Office-wise Report</h1>
                                <p>Review grievance applications for a selected department and office, with category, year and status filters.</p>
                            </div>
                        </div>
                    </div>

                    <section class="officewise-card officewise-filter-card" aria-labelledby="officewiseFilterHeading">
                        <div class="officewise-card-heading">
                            <div>
                                <h2 id="officewiseFilterHeading">Report filters</h2>
                                <p>State and district are taken from the authenticated login.</p>
                            </div>
                        </div>

                        <asp:HiddenField ID="hidCSRF" runat="server" />
                        <asp:Label ID="Label1" runat="server" CssClass="officewise-scope-note" />

                        <div class="officewise-filter-grid">
                            <div class="officewise-field">
                                <asp:Label ID="Label2" runat="server" CssClass="officewise-field-label" AssociatedControlID="DDL_State" Text="State / ರಾಜ್ಯ" />
                                <span class="officewise-required">*</span>
                                <asp:DropDownList ID="DDL_State" CssClass="form-control" runat="server" AutoPostBack="True"
                                    DataSourceID="SqlDataSource1" DataTextField="State_name_Eng" DataValueField="State_code"
                                    ValidationGroup="VGroup3" Enabled="False" />
                                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                    SelectCommand="State_Combo_Qry" SelectCommandType="StoredProcedure" />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="DDL_State"
                                    Display="None" ErrorMessage="Select State" ForeColor="Red" InitialValue="0"
                                    SetFocusOnError="True" ValidationGroup="VGroup3" />
                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator4_ValidatorCalloutExtender"
                                    runat="server" BehaviorID="RequiredFieldValidator4_ValidatorCalloutExtender"
                                    TargetControlID="RequiredFieldValidator4" />
                            </div>

                            <div class="officewise-field">
                                <asp:Label ID="Label3" runat="server" CssClass="officewise-field-label" AssociatedControlID="DDL_District" Text="District / ಜಿಲ್ಲೆ" />
                                <span class="officewise-required">*</span>
                                <asp:DropDownList ID="DDL_District" CssClass="form-control" runat="server" AutoPostBack="True"
                                    DataSourceID="SqlDataSource2" DataTextField="district_name_Eng" DataValueField="district_code"
                                    ValidationGroup="VGroup3" Enabled="False" />
                                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                    SelectCommand="District_Combo_Qry" SelectCommandType="StoredProcedure">
                                    <SelectParameters>
                                        <asp:ControlParameter ControlID="DDL_State" DefaultValue="0" Name="Scode"
                                            PropertyName="SelectedValue" Type="String" />
                                    </SelectParameters>
                                </asp:SqlDataSource>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="DDL_District"
                                    Display="None" ErrorMessage="Select District" ForeColor="Red" InitialValue="0"
                                    SetFocusOnError="True" ValidationGroup="VGroup3" />
                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator5_ValidatorCalloutExtender"
                                    runat="server" BehaviorID="RequiredFieldValidator5_ValidatorCalloutExtender"
                                    TargetControlID="RequiredFieldValidator5" />
                            </div>

                            <div class="officewise-field">
                                <asp:Label ID="Label16" runat="server" CssClass="officewise-field-label"
                                    AssociatedControlID="DDL_Department" Text="Department" />
                                <span class="officewise-required">*</span>
                                <asp:DropDownList ID="DDL_Department" CssClass="form-control" runat="server"
                                    DataSourceID="SqlDataSource5" DataTextField="Dept_name_eng" DataValueField="Dept_code" AutoPostBack="True" OnSelectedIndexChanged="DDL_Department_SelectedIndexChanged" />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server"
                                    ErrorMessage="Select Department" ControlToValidate="DDL_Department" Display="None"
                                    ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3" />
                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator6_ValidatorCalloutExtender"
                                    runat="server" BehaviorID="RequiredFieldValidator6_ValidatorCalloutExtender"
                                    TargetControlID="RequiredFieldValidator6" />
                            </div>


                            <div class="officewise-field">
                                <asp:Label ID="Label8" runat="server" CssClass="officewise-field-label" AssociatedControlID="DDL_Office" Text="Office" />
                                <span class="officewise-required">*</span>
                                <asp:DropDownList ID="DDL_Office" CssClass="form-control" runat="server" DataSourceID="SqlDataSource7"
                                    DataTextField="Office_name_eng" DataValueField="office_code" AutoPostBack="True"
                                    OnSelectedIndexChanged="DDL_Office_SelectedIndexChanged" />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Select Office"
                                    ControlToValidate="DDL_Office" Display="None" ForeColor="Red" InitialValue="0"
                                    SetFocusOnError="True" ValidationGroup="VGroup3" />
                                <ajaxToolkit:ValidatorCalloutExtender ID="ValidatorCalloutExtender1" runat="server"
                                    BehaviorID="RequiredFieldValidator1_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator1" />
                            </div>
                            <div class="officewise-field">
                                <asp:Label ID="Label4" runat="server" CssClass="officewise-field-label"
                                    AssociatedControlID="DDL_Category" Text="Category" />
                                <asp:DropDownList ID="DDL_Category" CssClass="form-control" runat="server"
                                    DataSourceID="SqlDataSource3" DataTextField="Category_name_eng"
                                    DataValueField="Category_code" />
                                <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                    SelectCommand="Category_Combo_Qry" SelectCommandType="StoredProcedure" />
                            </div>

                            <div class="officewise-field">
                                <asp:Label ID="Label5" runat="server" CssClass="officewise-field-label"
                                    AssociatedControlID="DDL_Year" Text="Year" />
                                <asp:DropDownList ID="DDL_Year" CssClass="form-control" runat="server"
                                    DataSourceID="SqlDataSource6" DataTextField="Year_name" DataValueField="year_code"
                                    AutoPostBack="True" OnSelectedIndexChanged="DDL_Year_SelectedIndexChanged" />
                                <asp:SqlDataSource ID="SqlDataSource6" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                    SelectCommand="Year_Combo_Qry" SelectCommandType="StoredProcedure" />
                            </div>

                            <div class="officewise-field">
                                <asp:Label ID="Label6" runat="server" CssClass="officewise-field-label"
                                    Text="Application status" />
                                <asp:RadioButtonList ID="rbl_status" runat="server" CssClass="officewise-status-list"
                                    RepeatDirection="Horizontal" RepeatLayout="Flow" ValidationGroup="VGroup3">
                                    <asp:ListItem Value="P" Selected="True">Pending</asp:ListItem>
                                    <asp:ListItem Value="C">Closed</asp:ListItem>
                                    <asp:ListItem Value="B">Both</asp:ListItem>
                                </asp:RadioButtonList>
                            </div>
                        </div>

                        <asp:SqlDataSource ID="SqlDataSource5" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                            SelectCommand="Dept_Combo_Qry" SelectCommandType="StoredProcedure" />

                        <asp:SqlDataSource ID="SqlDataSource7" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                            SelectCommand="dbo.Office_Combo_Qry" SelectCommandType="StoredProcedure" OnSelecting="SqlDataSource7_Selecting">
                            <SelectParameters>
                                <asp:Parameter Name="Scode" Type="String" />
                                <asp:Parameter Name="Dcode" Type="String" />
                                <asp:Parameter Name="Dept_Code" Type="Int16" />
                                <asp:Parameter Name="Talukcode" Type="String" />
                                <asp:Parameter Name="UserType" Type="Int32" />
                            </SelectParameters>
                        </asp:SqlDataSource>

                        <asp:HiddenField ID="Hyear" runat="server" />

                        <div class="officewise-filter-footer">
                            <div class="officewise-filter-note">
                                Select Category means all categories. Select Year means all years.
                            </div>
                            <div class="officewise-buttons">
                                <asp:Button ID="Cmd_Show" CssClass="btn-officewise-primary" runat="server"
                                    Text="Show report" ValidationGroup="VGroup3" OnClick="Cmd_Show_Click" />
                                <asp:Button ID="Cmd_Excel" CssClass="btn-officewise-secondary" runat="server"
                                    Text="Export to Excel" ValidationGroup="VGroup3" OnClick="Cmd_Excel_Click" />
                            </div>
                        </div>
                    </section>

                    <section class="officewise-card" aria-labelledby="officewiseResultsHeading">
                        <div class="officewise-results-heading">
                            <div>
                                <h2 id="officewiseResultsHeading">Office-wise application details</h2>
                                <p>Records matching the selected report filters.</p>
                            </div>
                            <div class="officewise-results-hint">Scroll horizontally to view all columns.</div>
                        </div>

                        <div class="officewise-table-wrap">
                            <asp:GridView ID="GridView1" runat="server" CellPadding="0"
                                GridLines="None" AutoGenerateColumns="False" DataKeyNames="PGC NO"
                                DataSourceID="SqlDataSource4" OnRowDataBound="GridView1_RowDataBound"
                                CssClass="officewise-grid" UseAccessibleHeader="True" ShowHeaderWhenEmpty="True"
                                EmptyDataText="Choose the office report filters and select Show report to display records.">
                                <RowStyle CssClass="officewise-grid-row" />
                                <FooterStyle CssClass="officewise-grid-footer" />
                                <PagerStyle CssClass="officewise-grid-pager" />
                                <HeaderStyle CssClass="officewise-grid-header" />
                                <AlternatingRowStyle CssClass="officewise-grid-alternate" />
                                <EmptyDataRowStyle CssClass="officewise-grid-empty" />
                                <Columns>
                                    <asp:BoundField DataField="State Name" HeaderText="State Name" SortExpression="State Name" />
                                    <asp:BoundField DataField="District Name" HeaderText="District Name" SortExpression="District Name" />
                                    <asp:BoundField DataField="Taluk Name" HeaderText="Taluk Name" SortExpression="Taluk Name" />
                                    <asp:HyperLinkField DataNavigateUrlFields="PGC no"
                                        DataNavigateUrlFormatString="~/ViewGrievance.aspx?pgc_no={0}"
                                        DataTextField="PGC NO" HeaderText="PGC No" Text="PGC No" Target="_blank" />
                                    <asp:BoundField DataField="PGC NO" HeaderText="PGC NO" ReadOnly="True" SortExpression="PGC NO" />
                                    <asp:BoundField DataField="PGC Name" HeaderText="Applicant Name" SortExpression="PGC Name" />
                                    <asp:BoundField DataField="PGC Date" HeaderText="Received Date" ReadOnly="True" SortExpression="PGC Date" />
                                    <asp:BoundField DataField="Subject" HeaderText="Subject" SortExpression="Subject" />
                                    <asp:BoundField DataField="Action Dept" HeaderText="Action Department" SortExpression="Action Dept" />
                                    <asp:BoundField DataField="Office Name" HeaderText="Office" SortExpression="Office Name" />
                                    <asp:BoundField DataField="Category" HeaderText="Category" SortExpression="Category" />
                                    <asp:BoundField DataField="Pendency Days" HeaderText="Pendency Days" ReadOnly="True" SortExpression="Pendency Days" />
                                    <asp:BoundField DataField="Status" HeaderText="Status" ReadOnly="True" SortExpression="Status" />
                                </Columns>
                            </asp:GridView>

                            <asp:SqlDataSource ID="SqlDataSource4" runat="server"
                                ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                SelectCommand="dbo.Office_Cat_Wise_Grid" SelectCommandType="StoredProcedure"
                                OnSelecting="SqlDataSource4_Selecting">
                                <SelectParameters>
                                    <asp:Parameter Name="Scode" Type="String" />
                                    <asp:Parameter Name="Dcode" Type="String" />
                                    <asp:Parameter Name="Deptcode" Type="Int16" />
                                    <asp:Parameter Name="cat" Type="Int16" />
                                    <asp:Parameter Name="OffCode" Type="Int16" />
                                    <asp:Parameter Name="yr" Type="String" />
                                    <asp:Parameter Name="pstatus" Type="String" />
                                    <asp:Parameter Name="Talukcode" Type="String" />
                                    <asp:Parameter Name="UserType" Type="Int32" />
                                </SelectParameters>
                            </asp:SqlDataSource>
                        </div>
                    </section>
                </asp:Panel>
            </div>
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="Cmd_Show" />
            <asp:PostBackTrigger ControlID="Cmd_Excel" />
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>
