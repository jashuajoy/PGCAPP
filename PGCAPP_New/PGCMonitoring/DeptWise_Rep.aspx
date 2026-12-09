<%@ Page Title="" Language="C#" MasterPageFile="~/PGCMonitoring/MonitoringSite.Master" AutoEventWireup="true" CodeBehind="DeptWise_Rep.aspx.cs" Inherits="PGCAPP_New.PGCMonitoring.DeptWise_Rep" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .deptwise-page {
            max-width: 1720px;
            margin: 0 auto;
            padding: 24px 18px 40px;
            color: #352a24;
        }

        .deptwise-heading {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 16px;
            margin-bottom: 22px;
        }

        .deptwise-heading-main {
            display: flex;
            align-items: center;
            gap: 14px;
            min-width: 0;
        }

        .deptwise-heading-mark {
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

        .deptwise-eyebrow {
            margin-bottom: 4px;
            color: #9a6546;
            font-size: 10px;
            font-weight: 750;
            letter-spacing: .12em;
            text-transform: uppercase;
        }

        .deptwise-heading h1 {
            margin: 0;
            color: #531f00;
            font-size: 24px;
            font-weight: 750;
            line-height: 1.25;
        }

        .deptwise-heading p {
            margin: 5px 0 0;
            color: #786b62;
            font-size: 13px;
        }

        .deptwise-card {
            min-width: 0;
            padding: 22px;
            border: 1px solid #eee4dd;
            border-radius: 13px;
            background: #fff;
            box-shadow: 0 2px 9px rgba(61,35,20,.045);
        }

        .deptwise-filter-card {
            margin-bottom: 22px;
        }

        .deptwise-card-heading,
        .deptwise-results-heading {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 10px;
            margin-bottom: 19px;
        }

        .deptwise-card-heading h2,
        .deptwise-results-heading h2 {
            margin: 0;
            color: #531f00;
            font-size: 17px;
            font-weight: 750;
        }

        .deptwise-card-heading p,
        .deptwise-results-heading p {
            margin: 5px 0 0;
            color: #81736a;
            font-size: 12px;
        }

        .deptwise-scope-note {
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

        .deptwise-filter-grid {
            display: grid;
            grid-template-columns: repeat(12, minmax(0, 1fr));
            gap: 17px 15px;
        }

        .deptwise-field {
            min-width: 0;
            grid-column: span 3;
        }

        .deptwise-field-label {
            display: block;
            margin-bottom: 7px;
            color: #40332c;
            font-size: 12px;
            font-weight: 700;
        }

        .deptwise-page .form-control {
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

        .deptwise-page .form-control:focus {
            border-color: #a65b31;
            outline: 0;
            box-shadow: 0 0 0 .2rem rgba(118,43,0,.11);
        }

        .deptwise-page .form-control:disabled {
            background: #f7f3f0;
            color: #62564f;
            opacity: 1;
        }

        .deptwise-required {
            margin-left: 3px;
            color: #b42318;
            font-weight: 750;
        }

        .deptwise-status-list {
            display: flex;
            min-height: 41px;
            align-items: center;
            flex-wrap: wrap;
            gap: 7px 14px;
            padding: 4px 0;
        }

        .deptwise-status-list input {
            margin-right: 4px;
            accent-color: #762b00;
        }

        .deptwise-status-list label {
            margin: 0;
            color: #51443d;
            font-size: 12px;
            font-weight: 500;
            cursor: pointer;
        }

        .deptwise-filter-footer {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 14px;
            margin-top: 20px;
            padding-top: 17px;
            border-top: 1px solid #f0e8e2;
        }

        .deptwise-filter-note {
            color: #786b62;
            font-size: 12px;
            line-height: 1.5;
        }

        .deptwise-buttons {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 9px;
        }

        .deptwise-page .btn-deptwise-primary,
        .deptwise-page .btn-deptwise-secondary {
            min-height: 40px;
            border-radius: 8px;
            padding: 9px 17px;
            font-size: 12px;
            font-weight: 700;
            transition: background-color .15s ease, border-color .15s ease, box-shadow .15s ease;
        }

        .deptwise-page .btn-deptwise-primary {
            border: 1px solid #762b00;
            background: #762b00;
            color: #fff;
        }

        .deptwise-page .btn-deptwise-primary:hover,
        .deptwise-page .btn-deptwise-primary:focus {
            border-color: #531f00;
            background: #531f00;
            color: #fff;
            box-shadow: 0 0 0 .2rem rgba(118,43,0,.12);
        }

        .deptwise-page .btn-deptwise-secondary {
            border: 1px solid #d8c7ba;
            background: #fff;
            color: #65351b;
        }

        .deptwise-page .btn-deptwise-secondary:hover,
        .deptwise-page .btn-deptwise-secondary:focus {
            border-color: #a65b31;
            background: #fbf6f2;
            color: #531f00;
        }

        .deptwise-page .btn-deptwise-primary:disabled,
        .deptwise-page .btn-deptwise-secondary:disabled {
            border-color: #e7dfd9;
            background: #f5f2ef;
            color: #a39a94;
            cursor: not-allowed;
            opacity: 1;
        }

        .deptwise-results-heading {
            align-items: flex-end;
            margin-bottom: 16px;
        }

        .deptwise-results-hint {
            color: #8a817b;
            font-size: 11px;
        }

        .deptwise-table-wrap {
            width: 100%;
            overflow-x: auto;
            border: 1px solid #eee4dd;
            border-radius: 9px;
            -webkit-overflow-scrolling: touch;
        }

        .deptwise-grid {
            width: 100%;
            min-width: 1180px;
            margin: 0;
            border-collapse: separate;
            border-spacing: 0;
            color: #42362f;
            font-size: 12px;
        }

        .deptwise-grid th {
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

        .deptwise-grid td {
            padding: 11px;
            border: 0;
            border-bottom: 1px solid #f0eae5;
            color: #42362f;
            vertical-align: top;
            white-space: nowrap;
        }

        .deptwise-grid tr:nth-child(even) td {
            background: #fcf8f5;
        }

        .deptwise-grid tr:hover td {
            background: #f8eee7;
        }

        .deptwise-grid tr:last-child td {
            border-bottom: 0;
        }

        .deptwise-grid td:nth-child(5) {
            min-width: 260px;
            max-width: 440px;
            white-space: normal;
            overflow-wrap: anywhere;
        }

        .deptwise-grid a {
            color: #8a3608;
            font-weight: 700;
            text-decoration: none;
        }

        .deptwise-grid a:hover {
            color: #531f00;
            text-decoration: underline;
        }

        .deptwise-progress-overlay {
            position: fixed;
            z-index: 2000;
            inset: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 16px;
            background: rgba(45,31,23,.28);
        }

        .deptwise-progress-card {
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

        .deptwise-progress-card img {
            width: 34px;
            height: 34px;
        }

        @media (max-width: 1100px) {
            .deptwise-field {
                grid-column: span 4;
            }
        }

        @media (max-width: 767px) {
            .deptwise-page {
                padding: 15px 10px 25px;
            }

            .deptwise-heading {
                margin-bottom: 16px;
            }

            .deptwise-heading h1 {
                font-size: 20px;
            }

            .deptwise-heading-mark {
                flex-basis: 42px;
                width: 42px;
                height: 42px;
                font-size: 21px;
            }

            .deptwise-card {
                padding: 15px;
                border-radius: 10px;
            }

            .deptwise-filter-grid {
                gap: 14px;
            }

            .deptwise-field {
                grid-column: span 6;
            }

            .deptwise-filter-footer {
                align-items: stretch;
            }

            .deptwise-buttons {
                width: 100%;
            }

            .deptwise-buttons input {
                flex: 1 1 145px;
            }
        }

        @media (max-width: 480px) {
            .deptwise-field {
                grid-column: span 12;
            }

            .deptwise-results-heading {
                align-items: flex-start;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" ScriptMode="Release" />

    <asp:UpdateProgress ID="updProgress" AssociatedUpdatePanelID="UpdatePanel1" runat="server">
        <ProgressTemplate>
            <div class="deptwise-progress-overlay">
                <div class="deptwise-progress-card">
                    <img alt="" src="../Imgs/waiting.gif" />
                    <span>Preparing department report...</span>
                </div>
            </div>
        </ProgressTemplate>
    </asp:UpdateProgress>

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <div class="container-fluid deptwise-page">
                <asp:Panel ID="Panel1" runat="server">
                    <div class="deptwise-heading">
                        <div class="deptwise-heading-main">
                            <div class="deptwise-heading-mark" aria-hidden="true">&#128202;</div>
                            <div>
                                <div class="deptwise-eyebrow">Application monitoring</div>
                                <h1>Department-wise Report</h1>
                                <p>Review grievance applications by department, category, year and status.</p>
                            </div>
                        </div>
                    </div>

                    <section class="deptwise-card deptwise-filter-card" aria-labelledby="deptwiseFilterHeading">
                        <div class="deptwise-card-heading">
                            <div>
                                <h2 id="deptwiseFilterHeading">Report filters</h2>
                                <p>State and district are taken from the authenticated login.</p>
                            </div>
                        </div>

                        <asp:HiddenField ID="hidCSRF" runat="server" />
                        <asp:Label ID="lblReportScope" runat="server" CssClass="deptwise-scope-note" />

                        <div class="deptwise-filter-grid">
                            <div class="deptwise-field">
                                <asp:Label ID="Label2" runat="server" CssClass="deptwise-field-label" AssociatedControlID="DDL_State" Text="State / ರಾಜ್ಯ" />
                                <span class="deptwise-required">*</span>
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

                            <div class="deptwise-field">
                                <asp:Label ID="Label3" runat="server" CssClass="deptwise-field-label" AssociatedControlID="DDL_District" Text="District / ಜಿಲ್ಲೆ" />
                                <span class="deptwise-required">*</span>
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

                            <asp:Panel ID="pnlDepartment" runat="server" CssClass="deptwise-field">
                                <asp:Label ID="Label16" runat="server" CssClass="deptwise-field-label"
                                    AssociatedControlID="DDL_Department" Text="Department" />
                                <span class="deptwise-required">*</span>
                                <asp:DropDownList ID="DDL_Department" CssClass="form-control" runat="server"
                                    DataSourceID="SqlDataSource5" DataTextField="Dept_name_eng" DataValueField="Dept_code" />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server"
                                    ErrorMessage="Select Department" ControlToValidate="DDL_Department" Display="None"
                                    ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3" />
                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator6_ValidatorCalloutExtender"
                                    runat="server" BehaviorID="RequiredFieldValidator6_ValidatorCalloutExtender"
                                    TargetControlID="RequiredFieldValidator6" />
                            </asp:Panel>

                            <div class="deptwise-field">
                                <asp:Label ID="Label4" runat="server" CssClass="deptwise-field-label"
                                    AssociatedControlID="DDL_Category" Text="Category" />
                                <asp:DropDownList ID="DDL_Category" CssClass="form-control" runat="server"
                                    DataSourceID="SqlDataSource3" DataTextField="Category_name_eng"
                                    DataValueField="Category_code" />
                                <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                    SelectCommand="Category_Combo_Qry" SelectCommandType="StoredProcedure" />
                            </div>

                            <div class="deptwise-field">
                                <asp:Label ID="Label5" runat="server" CssClass="deptwise-field-label"
                                    AssociatedControlID="DDL_Year" Text="Year" />
                                <asp:DropDownList ID="DDL_Year" CssClass="form-control" runat="server"
                                    DataSourceID="SqlDataSource6" DataTextField="Year_name" DataValueField="year_code"
                                    AutoPostBack="True" OnSelectedIndexChanged="DDL_Year_SelectedIndexChanged" />
                                <asp:SqlDataSource ID="SqlDataSource6" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                    SelectCommand="Year_Combo_Qry" SelectCommandType="StoredProcedure" />
                            </div>

                            <div class="deptwise-field">
                                <asp:Label ID="Label6" runat="server" CssClass="deptwise-field-label"
                                    Text="Application status" />
                                <asp:RadioButtonList ID="rbl_status" runat="server" CssClass="deptwise-status-list"
                                    RepeatDirection="Horizontal" RepeatLayout="Flow" ValidationGroup="VGroup3">
                                    <asp:ListItem Value="P" Selected="True">Pending</asp:ListItem>
                                    <asp:ListItem Value="C">Closed</asp:ListItem>
                                    <asp:ListItem Value="B">Both</asp:ListItem>
                                </asp:RadioButtonList>
                            </div>
                        </div>

                        <asp:SqlDataSource ID="SqlDataSource5" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                            SelectCommand="Dept_Combo_Qry" SelectCommandType="StoredProcedure" />

                        <asp:HiddenField ID="Hyear" runat="server" />

                        <div class="deptwise-filter-footer">
                            <div class="deptwise-filter-note">
                                Select Category means all categories. Select Year means all years.
                            </div>
                            <div class="deptwise-buttons">
                                <asp:Button ID="Cmd_Show" CssClass="btn-deptwise-primary" runat="server"
                                    Text="Show report" ValidationGroup="VGroup3" OnClick="Cmd_Show_Click" />
                                <asp:Button ID="Cmd_Excel" CssClass="btn-deptwise-secondary" runat="server"
                                    Text="Export to Excel" ValidationGroup="VGroup3" OnClick="Cmd_Excel_Click" />
                            </div>
                        </div>
                    </section>

                    <section class="deptwise-card" aria-labelledby="deptwiseResultsHeading">
                        <div class="deptwise-results-heading">
                            <div>
                                <h2 id="deptwiseResultsHeading">Application details</h2>
                                <p>Records matching the selected report filters.</p>
                            </div>
                            <div class="deptwise-results-hint">Scroll horizontally to view all columns.</div>
                        </div>

                        <div class="deptwise-table-wrap">
                            <asp:GridView ID="GridView1" runat="server" CellPadding="0"
                                GridLines="None" AutoGenerateColumns="False" DataKeyNames="PGC NO"
                                DataSourceID="SqlDataSource4" OnRowDataBound="GridView1_RowDataBound"
                                CssClass="deptwise-grid" UseAccessibleHeader="True" ShowHeaderWhenEmpty="True"
                                EmptyDataText="Choose the report filters and select Show report to display records.">
                                <RowStyle CssClass="deptwise-grid-row" />
                                <FooterStyle CssClass="deptwise-grid-footer" />
                                <PagerStyle CssClass="deptwise-grid-pager" />
                                <HeaderStyle CssClass="deptwise-grid-header" />
                                <AlternatingRowStyle CssClass="deptwise-grid-alternate" />
                                <EmptyDataRowStyle CssClass="deptwise-grid-empty" />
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
                                SelectCommand="dbo.Dept_Cat_Wise_Grid" SelectCommandType="StoredProcedure"
                                OnSelecting="SqlDataSource4_Selecting">
                                <SelectParameters>
                                    <asp:SessionParameter Name="Scode" SessionField="Statecode" Type="String" />
                                    <asp:SessionParameter Name="Dcode" SessionField="Distcode" Type="String" />
                                    <asp:ControlParameter ControlID="DDL_Department" Name="Deptcode"
                                        PropertyName="SelectedValue" Type="Int16" DefaultValue="0" />
                                    <asp:ControlParameter ControlID="DDL_Category" DefaultValue="0" Name="cat"
                                        PropertyName="SelectedValue" Type="Int16" />
                                    <asp:ControlParameter ControlID="Hyear" DefaultValue="0" Name="yr"
                                        PropertyName="Value" Type="String" />
                                    <asp:ControlParameter ControlID="rbl_status" DefaultValue="P" Name="pstatus"
                                        PropertyName="SelectedValue" Type="String" />
                                    <asp:SessionParameter Name="Talukcode" SessionField="Talukcode"
                                        Type="String" DefaultValue="0" />
                                    <asp:SessionParameter Name="OfficeLevel" SessionField="DeptWiseReportLevel"
                                        Type="String" />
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
