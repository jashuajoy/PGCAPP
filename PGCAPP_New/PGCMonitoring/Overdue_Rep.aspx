<%@ Page Title="" Language="C#" MasterPageFile="~/PGCMonitoring/MonitoringSite.Master" AutoEventWireup="true" CodeBehind="Overdue_Rep.aspx.cs" Inherits="PGCAPP_New.PGCMonitoring.Overdue_Rep" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .overdue-page { max-width: 1720px; margin: 0 auto; padding: 24px 18px 40px; color: #352a24; }
        .overdue-heading { display: flex; align-items: center; gap: 14px; margin-bottom: 22px; }
        .overdue-heading-mark { display: flex; flex: 0 0 48px; align-items: center; justify-content: center; width: 48px; height: 48px; border-radius: 12px; background: #f7eee8; color: #762b00; font-size: 24px; font-weight: 700; }
        .overdue-eyebrow { margin-bottom: 4px; color: #9a6546; font-size: 10px; font-weight: 750; letter-spacing: .12em; text-transform: uppercase; }
        .overdue-heading h1 { margin: 0; color: #531f00; font-size: 24px; font-weight: 750; line-height: 1.25; }
        .overdue-heading p { margin: 5px 0 0; color: #786b62; font-size: 13px; }
        .overdue-card { min-width: 0; padding: 22px; border: 1px solid #eee4dd; border-radius: 13px; background: #fff; box-shadow: 0 2px 9px rgba(61,35,20,.045); }
        .overdue-filter-card { margin-bottom: 22px; }
        .overdue-card-heading, .overdue-results-heading { display: flex; align-items: flex-start; justify-content: space-between; flex-wrap: wrap; gap: 10px; margin-bottom: 19px; }
        .overdue-card-heading h2, .overdue-results-heading h2 { margin: 0; color: #531f00; font-size: 17px; font-weight: 750; }
        .overdue-card-heading p, .overdue-results-heading p { margin: 5px 0 0; color: #81736a; font-size: 12px; }
        .overdue-scope-note { display: block; margin: 0 0 18px; padding: 10px 13px; border: 1px solid #eadbce; border-radius: 8px; background: #fcf8f5; color: #68432d; font-size: 12px; line-height: 1.5; }
        .overdue-filter-grid { display: grid; grid-template-columns: repeat(12, minmax(0, 1fr)); gap: 17px 15px; }
        .overdue-field { min-width: 0; grid-column: span 4; }
        .overdue-field-label { display: block; margin-bottom: 7px; color: #40332c; font-size: 12px; font-weight: 700; }
        .overdue-page .form-control { width: 100%; min-width: 0; height: 41px; border: 1px solid #dfd4cd; border-radius: 8px; padding: 7px 11px; background-color: #fff; color: #352a24; font-size: 13px; box-shadow: none; }
        .overdue-page .form-control:disabled { background: #f7f3f0; color: #62564f; opacity: 1; }
        .overdue-scope-note + .overdue-filter-grid { margin-top: 2px; }
        .overdue-filter-footer { display: flex; align-items: center; justify-content: space-between; flex-wrap: wrap; gap: 14px; margin-top: 20px; padding-top: 17px; border-top: 1px solid #f0e8e2; }
        .overdue-filter-note { color: #786b62; font-size: 12px; line-height: 1.5; }
        .overdue-buttons { display: flex; align-items: center; flex-wrap: wrap; gap: 9px; }
        .overdue-page .btn-overdue-primary, .overdue-page .btn-overdue-secondary { min-height: 40px; border-radius: 8px; padding: 9px 17px; font-size: 12px; font-weight: 700; transition: background-color .15s ease, border-color .15s ease, box-shadow .15s ease; }
        .overdue-page .btn-overdue-primary { border: 1px solid #762b00; background: #762b00; color: #fff; }
        .overdue-page .btn-overdue-primary:hover, .overdue-page .btn-overdue-primary:focus { border-color: #531f00; background: #531f00; color: #fff; box-shadow: 0 0 0 .2rem rgba(118,43,0,.12); }
        .overdue-page .btn-overdue-secondary { border: 1px solid #d8c7ba; background: #fff; color: #65351b; }
        .overdue-page .btn-overdue-secondary:hover, .overdue-page .btn-overdue-secondary:focus { border-color: #a65b31; background: #fbf6f2; color: #531f00; }
        .overdue-page .btn-overdue-primary:disabled, .overdue-page .btn-overdue-secondary:disabled { border-color: #e7dfd9; background: #f5f2ef; color: #a39a94; cursor: not-allowed; opacity: 1; }
        .overdue-results-heading { align-items: flex-end; margin-bottom: 16px; }
        .overdue-results-hint { color: #8a817b; font-size: 11px; }
        .overdue-table-wrap { width: 100%; overflow-x: auto; border: 1px solid #eee4dd; border-radius: 9px; -webkit-overflow-scrolling: touch; }
        .overdue-grid { width: 100%; min-width: 1100px; margin: 0; border-collapse: separate; border-spacing: 0; color: #42362f; font-size: 12px; }
        .overdue-grid th { padding: 12px 11px; border: 0; border-bottom: 1px solid #612300; background: #762b00; color: #fff; font-size: 11px; font-weight: 700; text-align: left; white-space: nowrap; }
        .overdue-grid td { padding: 11px; border: 0; border-bottom: 1px solid #f0eae5; color: #42362f; vertical-align: top; white-space: nowrap; }
        .overdue-grid tr:nth-child(even) td { background: #fcf8f5; }
        .overdue-grid tr:hover td { background: #f8eee7; }
        .overdue-grid tr:last-child td { border-bottom: 0; }
        .overdue-grid td:nth-child(5), .overdue-grid td:nth-child(6) { min-width: 210px; max-width: 380px; white-space: normal; overflow-wrap: anywhere; }
        .overdue-progress-overlay { position: fixed; z-index: 2000; inset: 0; display: flex; align-items: center; justify-content: center; padding: 16px; background: rgba(45,31,23,.28); }
        .overdue-progress-card { display: flex; align-items: center; gap: 12px; padding: 16px 20px; border: 1px solid #eee4dd; border-radius: 12px; background: #fff; color: #531f00; box-shadow: 0 12px 36px rgba(40,24,14,.16); font-size: 13px; font-weight: 700; }
        .overdue-progress-card img { width: 34px; height: 34px; }
        @media (max-width: 767px) {
            .overdue-page { padding: 15px 10px 25px; }
            .overdue-heading { margin-bottom: 16px; }
            .overdue-heading h1 { font-size: 20px; }
            .overdue-heading-mark { flex-basis: 42px; width: 42px; height: 42px; font-size: 21px; }
            .overdue-card { padding: 15px; border-radius: 10px; }
            .overdue-field { grid-column: span 6; }
            .overdue-filter-footer { align-items: stretch; }
            .overdue-buttons { width: 100%; }
            .overdue-buttons input { flex: 1 1 145px; }
        }
        @media (max-width: 480px) {
            .overdue-field { grid-column: span 12; }
            .overdue-results-heading { align-items: flex-start; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" ScriptMode="Release" />

    <asp:UpdateProgress ID="updProgress" AssociatedUpdatePanelID="UpdatePanel1" runat="server">
        <ProgressTemplate>
            <div class="overdue-progress-overlay">
                <div class="overdue-progress-card">
                    <img alt="" src="../Imgs/waiting.gif" />
                    <span>Preparing overdue grievance details...</span>
                </div>
            </div>
        </ProgressTemplate>
    </asp:UpdateProgress>

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <div class="container-fluid overdue-page">
                <asp:Panel ID="Panel1" runat="server">
                    <div class="overdue-heading">
                        <div class="overdue-heading-mark" aria-hidden="true">&#9888;</div>
                        <div>
                            <div class="overdue-eyebrow">Application monitoring</div>
                            <h1>Overdue Grievance Details</h1>
                            <p>Review applications that have passed their prescribed time-bound period.</p>
                        </div>
                    </div>

                    <section class="overdue-card overdue-filter-card" aria-labelledby="overdueFilterHeading">
                        <div class="overdue-card-heading">
                            <div>
                                <h2 id="overdueFilterHeading">Authorized report scope</h2>
                                <p>State and district are taken from your authenticated monitoring login.</p>
                            </div>
                        </div>

                        <asp:HiddenField ID="hidCSRF" runat="server" />
                        <asp:Label ID="lblReportScope" runat="server" CssClass="overdue-scope-note" />

                        <div class="overdue-filter-grid">
                            <div class="overdue-field">
                                <asp:Label ID="Label2" runat="server" CssClass="overdue-field-label"
                                    AssociatedControlID="DDL_State" Text="State / ರಾಜ್ಯ" />
                                <asp:DropDownList ID="DDL_State" CssClass="form-control" runat="server"
                                    DataSourceID="SqlDataSource1" DataTextField="State_name_Eng"
                                    DataValueField="State_code" Enabled="False" />
                            </div>
                            <div class="overdue-field">
                                <asp:Label ID="Label3" runat="server" CssClass="overdue-field-label"
                                    AssociatedControlID="DDL_District" Text="District / ಜಿಲ್ಲೆ" />
                                <asp:DropDownList ID="DDL_District" CssClass="form-control" runat="server"
                                    DataSourceID="SqlDataSource2" DataTextField="district_name_Eng"
                                    DataValueField="district_code" Enabled="False" />
                            </div>
                        </div>

                        <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                            ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                            SelectCommand="State_Combo_Qry" SelectCommandType="StoredProcedure" />
                        <asp:SqlDataSource ID="SqlDataSource2" runat="server"
                            ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                            SelectCommand="District_Combo_Qry" SelectCommandType="StoredProcedure">
                            <SelectParameters>
                                <asp:SessionParameter Name="Scode" SessionField="Statecode" Type="String" />
                            </SelectParameters>
                        </asp:SqlDataSource>

                        <div class="overdue-filter-footer">
                            <div class="overdue-filter-note">
                                The monitoring role determines the geographic scope: TP is taluk-specific and ZP is district-wide.
                            </div>
                            <div class="overdue-buttons">
                                <asp:Button ID="Cmd_Show" CssClass="btn-overdue-primary" runat="server"
                                    Text="Show report" OnClick="Cmd_Show_Click" />
                                <asp:Button ID="Cmd_Excel" CssClass="btn-overdue-secondary" runat="server"
                                    Text="Export to Excel" OnClick="Cmd_Excel_Click" />
                            </div>
                        </div>
                    </section>

                    <section class="overdue-card" aria-labelledby="overdueResultsHeading">
                        <div class="overdue-results-heading">
                            <div>
                                <h2 id="overdueResultsHeading">Overdue applications</h2>
                                <p>Records beyond their time-bound limit in your authorized geographic scope.</p>
                            </div>
                            <div class="overdue-results-hint">Scroll horizontally to view all columns.</div>
                        </div>

                        <div class="overdue-table-wrap">
                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                                DataKeyNames="PGC NO" DataSourceID="SqlDataSource5"
                                CssClass="overdue-grid" GridLines="None" CellPadding="0"
                                UseAccessibleHeader="True" ShowHeaderWhenEmpty="True"
                                OnRowDataBound="GridView1_RowDataBound"
                                EmptyDataText="Select Show report to display overdue applications.">
                                <Columns>
                                    <asp:BoundField DataField="PGC NO" HeaderText="PGC No" ReadOnly="True" />
                                    <asp:BoundField DataField="PGC Name" HeaderText="Applicant Name" />
                                    <asp:BoundField DataField="PGC Date" HeaderText="Received Date" ReadOnly="True" />
                                    <asp:BoundField DataField="Time Bound" HeaderText="Time Bound (Days)" />
                                    <asp:BoundField DataField="Subject" HeaderText="Subject" />
                                    <asp:BoundField DataField="Dept Office Name" HeaderText="Department / Office" ReadOnly="True" />
                                    <asp:BoundField DataField="Category" HeaderText="Category" />
                                    <asp:BoundField DataField="OverDue Days" HeaderText="Overdue Days" ReadOnly="True" />
                                </Columns>
                            </asp:GridView>

                            <asp:SqlDataSource ID="SqlDataSource5" runat="server"
                                ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                SelectCommand="dbo.OverDuePendency_Monitoring_Qry" SelectCommandType="StoredProcedure"
                                OnSelecting="SqlDataSource5_Selecting">
                                <SelectParameters>
                                    <asp:Parameter Name="Scode" Type="String" />
                                    <asp:Parameter Name="Dcode" Type="String" />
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
