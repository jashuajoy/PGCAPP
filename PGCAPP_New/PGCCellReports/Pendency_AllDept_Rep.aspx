<%@ Page Title="PGC Cell All Department Pendency Report" Language="C#" MasterPageFile="~/PGC/PGCSite.Master" AutoEventWireup="true" CodePage="65001" CodeBehind="Pendency_AllDept_Rep.aspx.cs" Inherits="PGCAPP_New.PGCCellReports.Pendency_AllDept_Rep" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <meta charset="utf-8" />
    <style>
        .pendency-report-page {
            max-width: 1700px;
            margin: 0 auto;
            padding: 22px 18px 40px;
            color: #352a24;
        }

        .pendency-heading {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 14px;
            margin-bottom: 20px;
        }

        .pendency-heading-main {
            display: flex;
            align-items: center;
            gap: 13px;
        }

        .pendency-heading-mark {
            display: flex;
            width: 46px;
            height: 46px;
            flex: 0 0 46px;
            align-items: center;
            justify-content: center;
            border-radius: 11px;
            background: #f7eee8;
            color: #762b00;
            font-size: 23px;
            font-weight: 750;
        }

        .pendency-eyebrow {
            margin-bottom: 4px;
            color: #9a6546;
            font-size: 10px;
            font-weight: 750;
            letter-spacing: .12em;
            text-transform: uppercase;
        }

        .pendency-heading h1 {
            margin: 0;
            color: #531f00;
            font-size: 24px;
            font-weight: 750;
            line-height: 1.25;
        }

        .pendency-heading p {
            margin: 5px 0 0;
            color: #786b62;
            font-size: 13px;
        }

        .pendency-card {
            min-width: 0;
            padding: 21px;
            border: 1px solid #eee4dd;
            border-radius: 12px;
            background: #fff;
            box-shadow: 0 2px 9px rgba(61,35,20,.045);
        }

        .pendency-filter-card {
            margin-bottom: 20px;
        }

        .pendency-card-heading {
            margin-bottom: 17px;
        }

        .pendency-card-heading h2 {
            margin: 0;
            color: #531f00;
            font-size: 17px;
            font-weight: 750;
        }

        .pendency-card-heading p {
            margin: 5px 0 0;
            color: #81736a;
            font-size: 12px;
        }

        .pendency-filter-grid {
            display: grid;
            grid-template-columns: repeat(12, minmax(0, 1fr));
            gap: 16px 14px;
        }

        .pendency-field {
            min-width: 0;
            grid-column: span 3;
        }

        .pendency-field-label {
            display: block;
            margin-bottom: 7px;
            color: #40332c;
            font-size: 12px;
            font-weight: 700;
        }

        .pendency-report-page .form-control {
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

        .pendency-report-page .form-control:focus {
            border-color: #a65b31;
            outline: 0;
            box-shadow: 0 0 0 .2rem rgba(118,43,0,.11);
        }

        .pendency-report-page .form-control:disabled {
            background: #f7f3f0;
            color: #62564f;
            opacity: 1;
        }

        .pendency-filter-footer {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 12px;
            margin-top: 19px;
            padding-top: 16px;
            border-top: 1px solid #f0e8e2;
        }

        .pendency-filter-note {
            color: #786b62;
            font-size: 12px;
        }

        .pendency-filter-note strong {
            color: #762b00;
        }

        .pendency-filter-buttons {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 9px;
        }

        .pendency-report-page .btn-report-primary,
        .pendency-report-page .btn-report-secondary {
            min-height: 40px;
            border-radius: 8px;
            padding: 9px 17px;
            font-size: 12px;
            font-weight: 700;
        }

        .pendency-report-page .btn-report-primary {
            border: 1px solid #762b00;
            background: #762b00;
            color: #fff;
        }

        .pendency-report-page .btn-report-primary:hover,
        .pendency-report-page .btn-report-primary:focus {
            border-color: #531f00;
            background: #531f00;
            color: #fff;
        }

        .pendency-report-page .btn-report-secondary {
            border: 1px solid #d8c7ba;
            background: #fff;
            color: #65351b;
        }

        .pendency-report-page .btn-report-secondary:hover,
        .pendency-report-page .btn-report-secondary:focus {
            border-color: #a65b31;
            background: #fbf6f2;
            color: #531f00;
        }

        .pendency-report-page .btn-report-secondary:disabled {
            border-color: #e7dfd9;
            background: #f5f2ef;
            color: #a39a94;
            cursor: not-allowed;
            opacity: 1;
        }

        .pendency-table-wrap {
            width: 100%;
            overflow-x: auto;
            border: 1px solid #eee4dd;
            border-radius: 9px;
            -webkit-overflow-scrolling: touch;
        }

        .pendency-grid {
            width: 100%;
            min-width: 1050px;
            margin: 0;
            border-collapse: separate;
            border-spacing: 0;
            color: #42362f;
            font-size: 12px;
        }

        .pendency-grid th {
            padding: 12px 11px;
            border-bottom: 1px solid #e9dcd2;
            background: #fcf8f5;
            color: #5b3928;
            font-weight: 700;
            text-align: left;
            white-space: nowrap;
        }

        .pendency-grid td {
            padding: 10px 11px;
            border-bottom: 1px solid #f0eae5;
            vertical-align: middle;
            white-space: nowrap;
        }

        .pendency-grid tr:last-child td {
            border-bottom: 0;
        }

        .pendency-grid tr:hover td {
            background: #fdfaf8;
        }

        .pendency-grid a {
            color: #762b00;
            font-weight: 750;
            text-decoration: none;
        }

        .pendency-grid a:hover {
            color: #531f00;
            text-decoration: underline;
        }

        .pendency-empty {
            padding: 24px !important;
            color: #786b62;
            text-align: center;
            background: #fcf8f5;
        }

        .pendency-progress-overlay {
            position: fixed;
            z-index: 2000;
            inset: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 1rem;
            background: rgba(45,31,23,.28);
        }

        .pendency-progress-card {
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

        .pendency-progress-card img {
            width: 34px;
            height: 34px;
        }

        @media (max-width: 900px) {
            .pendency-field { grid-column: span 6; }
        }

        @media (max-width: 600px) {
            .pendency-report-page { padding: 12px 10px 24px; }
            .pendency-card { padding: 15px; }
            .pendency-heading h1 { font-size: 20px; }
            .pendency-field { grid-column: span 12; }
            .pendency-filter-footer { align-items: stretch; }
            .pendency-filter-buttons { width: 100%; }
            .pendency-filter-buttons .btn { flex: 1 1 auto; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" ScriptMode="Release" />

    <asp:UpdateProgress ID="updProgress" AssociatedUpdatePanelID="UpdatePanel1" runat="server">
        <ProgressTemplate>
            <div class="pendency-progress-overlay">
                <div class="pendency-progress-card">
                    <img alt="" src="../Imgs/waiting.gif" />
                    <span>Loading report...</span>
                </div>
            </div>
        </ProgressTemplate>
    </asp:UpdateProgress>

    <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <div class="pendency-report-page">
                <div class="pendency-heading">
                    <div class="pendency-heading-main">
                        <div class="pendency-heading-mark" aria-hidden="true">&#9776;</div>
                        <div>
                            <div class="pendency-eyebrow">PGC Cell Reports</div>
                            <h1>All Department Pendency</h1>
                            <p>Department-wise pending applications with category-level drill-down.</p>
                        </div>
                    </div>
                </div>

                <asp:Panel ID="Panel1" runat="server">
                    <asp:HiddenField ID="hidCSRF" runat="server" />

                    <section class="pendency-card pendency-filter-card">
                        <div class="pendency-card-heading">
                            <h2>Report filters</h2>
                            <p>Choose a year and optionally narrow the report to a taluk.</p>
                        </div>

                        <div class="pendency-filter-grid">
                            <div class="pendency-field">
                                <asp:Label ID="Label2" runat="server" AssociatedControlID="DDL_State" CssClass="pendency-field-label" Text="State" />
                                <asp:DropDownList ID="DDL_State" runat="server" CssClass="form-control" AutoPostBack="True"
                                    DataSourceID="SqlDataSource1" DataTextField="State_name_Eng" DataValueField="State_code" Enabled="False" />
                            </div>

                            <div class="pendency-field">
                                <asp:Label ID="Label3" runat="server" AssociatedControlID="DDL_District" CssClass="pendency-field-label" Text="District" />
                                <asp:DropDownList ID="DDL_District" runat="server" CssClass="form-control" AutoPostBack="True"
                                    DataSourceID="SqlDataSource2" DataTextField="district_name_Eng" DataValueField="district_code" Enabled="False" />
                            </div>

                            <div class="pendency-field">
                                <asp:Label ID="Label17" runat="server" AssociatedControlID="DDL_Taluk" CssClass="pendency-field-label" Text="Taluk" />
                                <asp:DropDownList ID="DDL_Taluk" runat="server" CssClass="form-control"
                                    DataSourceID="SqlDataSource5" DataTextField="taluk_name_eng" DataValueField="taluk_code"
                                    OnDataBound="DDL_Taluk_DataBound" />
                            </div>

                            <div class="pendency-field">
                                <asp:Label ID="Label5" runat="server" AssociatedControlID="DDL_Year" CssClass="pendency-field-label" Text="Year" />
                                <asp:DropDownList ID="DDL_Year" runat="server" CssClass="form-control"
                                    DataSourceID="SqlDataSource6" DataTextField="Year_name" DataValueField="Year_name" />
                            </div>
                        </div>

                        <div class="pendency-filter-footer">
                            <div class="pendency-filter-note">
                                <strong>Tip:</strong> Select <strong>All Taluks</strong> to include district-level data.
                            </div>
                            <div class="pendency-filter-buttons">
                                <asp:Button ID="Cmd_Show" runat="server" Text="Show report" CssClass="btn btn-report-primary"
                                    OnClick="Cmd_Show_Click" />
                                <asp:Button ID="Cmd_Excel" runat="server" Text="Export to Excel" CssClass="btn btn-report-secondary"
                                    OnClick="Cmd_Excel_Click" Enabled="False" />
                            </div>
                        </div>
                    </section>

                    <section class="pendency-card">
                        <div class="pendency-card-heading">
                            <h2>Department-wise results</h2>
                            <p>Select a category count to open the corresponding pending applications.</p>
                        </div>
                        <div class="pendency-table-wrap">
                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                                CssClass="pendency-grid" GridLines="None" CellPadding="0"
                                EmptyDataText="Run the report to view results."
                                UseAccessibleHeader="True">
                                <EmptyDataRowStyle CssClass="pendency-empty" />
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
                </asp:Panel>
            </div>
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="Cmd_Show" />
            <asp:PostBackTrigger ControlID="Cmd_Excel" />
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>