<%@ Page Title="Overdue Grievance Details" Language="C#" MasterPageFile="~/PGCOfficers/OfficerSite.Master" AutoEventWireup="true" CodeBehind="Overdue_Rep.aspx.cs" Inherits="PGCAPP_New.PGCReports.Overdue_Rep" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .pdo-overdue-page { max-width: 1720px; margin: 0 auto; padding: 24px 18px 40px; color: #352a24; }
        .pdo-overdue-heading { display: flex; align-items: center; gap: 14px; margin-bottom: 22px; }
        .pdo-overdue-heading-mark { display: flex; flex: 0 0 48px; align-items: center; justify-content: center; width: 48px; height: 48px; border-radius: 12px; background: #f7eee8; color: #762b00; font-size: 24px; font-weight: 700; }
        .pdo-overdue-eyebrow { margin-bottom: 4px; color: #9a6546; font-size: 10px; font-weight: 750; letter-spacing: .12em; text-transform: uppercase; }
        .pdo-overdue-heading h1 { margin: 0; color: #531f00; font-size: 24px; font-weight: 750; line-height: 1.25; }
        .pdo-overdue-heading p { margin: 5px 0 0; color: #786b62; font-size: 13px; }
        .pdo-overdue-card { min-width: 0; padding: 22px; border: 1px solid #eee4dd; border-radius: 13px; background: #fff; box-shadow: 0 2px 9px rgba(61,35,20,.045); }
        .pdo-overdue-filter-card { margin-bottom: 22px; }
        .pdo-overdue-card-heading, .pdo-overdue-results-heading { display: flex; align-items: flex-start; justify-content: space-between; flex-wrap: wrap; gap: 10px; margin-bottom: 19px; }
        .pdo-overdue-card-heading h2, .pdo-overdue-results-heading h2 { margin: 0; color: #531f00; font-size: 17px; font-weight: 750; }
        .pdo-overdue-card-heading p, .pdo-overdue-results-heading p { margin: 5px 0 0; color: #81736a; font-size: 12px; }
        .pdo-overdue-scope-note { display: block; margin: 0 0 18px; padding: 10px 13px; border: 1px solid #eadbce; border-radius: 8px; background: #fcf8f5; color: #68432d; font-size: 12px; line-height: 1.5; }
        .pdo-overdue-filter-grid { display: grid; grid-template-columns: repeat(12, minmax(0, 1fr)); gap: 17px 15px; }
        .pdo-overdue-field { min-width: 0; grid-column: span 3; }
        .pdo-overdue-field-label { display: block; margin-bottom: 7px; color: #40332c; font-size: 12px; font-weight: 700; }
        .pdo-overdue-page .form-control { width: 100%; min-width: 0; height: 41px; border: 1px solid #dfd4cd; border-radius: 8px; padding: 7px 11px; background-color: #fff; color: #352a24; font-size: 13px; box-shadow: none; }
        .pdo-overdue-page .form-control:disabled, .pdo-overdue-page .form-control[readonly] { background: #f7f3f0; color: #62564f; opacity: 1; }
        .pdo-overdue-filter-footer { display: flex; align-items: center; justify-content: space-between; flex-wrap: wrap; gap: 14px; margin-top: 20px; padding-top: 17px; border-top: 1px solid #f0e8e2; }
        .pdo-overdue-filter-note { color: #786b62; font-size: 12px; line-height: 1.5; }
        .pdo-overdue-buttons { display: flex; align-items: center; flex-wrap: wrap; gap: 9px; }
        .pdo-overdue-page .btn-pdo-overdue-primary, .pdo-overdue-page .btn-pdo-overdue-secondary { min-height: 40px; border-radius: 8px; padding: 9px 17px; font-size: 12px; font-weight: 700; transition: background-color .15s ease, border-color .15s ease, box-shadow .15s ease; }
        .pdo-overdue-page .btn-pdo-overdue-primary { border: 1px solid #762b00; background: #762b00; color: #fff; }
        .pdo-overdue-page .btn-pdo-overdue-primary:hover, .pdo-overdue-page .btn-pdo-overdue-primary:focus { border-color: #531f00; background: #531f00; color: #fff; box-shadow: 0 0 0 .2rem rgba(118,43,0,.12); }
        .pdo-overdue-page .btn-pdo-overdue-secondary { border: 1px solid #d8c7ba; background: #fff; color: #65351b; }
        .pdo-overdue-page .btn-pdo-overdue-secondary:hover, .pdo-overdue-page .btn-pdo-overdue-secondary:focus { border-color: #a65b31; background: #fbf6f2; color: #531f00; }
        .pdo-overdue-page .btn-pdo-overdue-primary:disabled, .pdo-overdue-page .btn-pdo-overdue-secondary:disabled { border-color: #e7dfd9; background: #f5f2ef; color: #a39a94; cursor: not-allowed; opacity: 1; }
        .pdo-overdue-results-heading { align-items: flex-end; margin-bottom: 16px; }
        .pdo-overdue-results-hint { color: #8a817b; font-size: 11px; }
        .pdo-overdue-table-wrap { width: 100%; overflow-x: auto; border: 1px solid #eee4dd; border-radius: 9px; -webkit-overflow-scrolling: touch; }
        .pdo-overdue-grid { width: 100%; min-width: 1100px; margin: 0; border-collapse: separate; border-spacing: 0; color: #42362f; font-size: 12px; }
        .pdo-overdue-grid th { padding: 12px 11px; border: 0; border-bottom: 1px solid #612300; background: #762b00; color: #fff; font-size: 11px; font-weight: 700; text-align: left; white-space: nowrap; }
        .pdo-overdue-grid td { padding: 11px; border: 0; border-bottom: 1px solid #f0eae5; color: #42362f; vertical-align: top; white-space: nowrap; }
        .pdo-overdue-grid tr:nth-child(even) td { background: #fcf8f5; }
        .pdo-overdue-grid tr:hover td { background: #f8eee7; }
        .pdo-overdue-grid tr:last-child td { border-bottom: 0; }
        .pdo-overdue-grid td:nth-child(5), .pdo-overdue-grid td:nth-child(6) { min-width: 210px; max-width: 380px; white-space: normal; overflow-wrap: anywhere; }
        .pdo-overdue-progress-overlay { position: fixed; z-index: 2000; inset: 0; display: flex; align-items: center; justify-content: center; padding: 16px; background: rgba(45,31,23,.28); }
        .pdo-overdue-progress-card { display: flex; align-items: center; gap: 12px; padding: 16px 20px; border: 1px solid #eee4dd; border-radius: 12px; background: #fff; color: #531f00; box-shadow: 0 12px 36px rgba(40,24,14,.16); font-size: 13px; font-weight: 700; }
        .pdo-overdue-progress-card img { width: 34px; height: 34px; }
        @media (max-width: 991px) {
            .pdo-overdue-field { grid-column: span 6; }
        }
        @media (max-width: 767px) {
            .pdo-overdue-page { padding: 15px 10px 25px; }
            .pdo-overdue-heading { margin-bottom: 16px; }
            .pdo-overdue-heading h1 { font-size: 20px; }
            .pdo-overdue-heading-mark { flex-basis: 42px; width: 42px; height: 42px; font-size: 21px; }
            .pdo-overdue-card { padding: 15px; border-radius: 10px; }
            .pdo-overdue-filter-footer { align-items: stretch; }
            .pdo-overdue-buttons { width: 100%; }
            .pdo-overdue-buttons input { flex: 1 1 145px; }
        }
        @media (max-width: 480px) {
            .pdo-overdue-field { grid-column: span 12; }
            .pdo-overdue-results-heading { align-items: flex-start; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" ScriptMode="Release" />

    <asp:UpdateProgress ID="updProgress" AssociatedUpdatePanelID="UpdatePanel1" runat="server">
        <ProgressTemplate>
            <div class="pdo-overdue-progress-overlay">
                <div class="pdo-overdue-progress-card">
                    <img alt="" src="../Imgs/waiting.gif" />
                    <span>Preparing your office overdue report...</span>
                </div>
            </div>
        </ProgressTemplate>
    </asp:UpdateProgress>

    <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <div class="container-fluid pdo-overdue-page">
                <asp:Panel ID="Panel1" runat="server">
                    <div class="pdo-overdue-heading">
                        <div class="pdo-overdue-heading-mark" aria-hidden="true">&#9888;</div>
                        <div>
                            <div class="pdo-overdue-eyebrow">Department officer reports</div>
                            <h1>Overdue Grievance Details</h1>
                            <p>Review grievances that have crossed their prescribed time-bound period.</p>
                        </div>
                    </div>

                    <section class="pdo-overdue-card pdo-overdue-filter-card" aria-labelledby="pdoOverdueScopeHeading">
                        <div class="pdo-overdue-card-heading">
                            <div>
                                <h2 id="pdoOverdueScopeHeading">Your authorized office scope</h2>
                                <p>These values come from your authenticated login and cannot be changed here.</p>
                            </div>
                        </div>

                        <asp:HiddenField ID="hidCSRF" runat="server" />
                        <asp:Label ID="lblReportScope" runat="server" CssClass="pdo-overdue-scope-note" />

                        <div class="pdo-overdue-filter-grid">
                            <div class="pdo-overdue-field">
                                <asp:Label ID="Label2" runat="server" CssClass="pdo-overdue-field-label"
                                    AssociatedControlID="DDL_State" Text="State / ರಾಜ್ಯ" />
                                <asp:DropDownList ID="DDL_State" CssClass="form-control" runat="server"
                                    DataSourceID="SqlDataSource1" DataTextField="State_name_Eng"
                                    DataValueField="State_code" Enabled="False" />
                            </div>
                            <div class="pdo-overdue-field">
                                <asp:Label ID="Label3" runat="server" CssClass="pdo-overdue-field-label"
                                    AssociatedControlID="DDL_District" Text="District / ಜಿಲ್ಲೆ" />
                                <asp:DropDownList ID="DDL_District" CssClass="form-control" runat="server"
                                    DataSourceID="SqlDataSource2" DataTextField="district_name_Eng"
                                    DataValueField="district_code" Enabled="False" />
                            </div>
                            <div class="pdo-overdue-field">
                                <asp:Label ID="Label4" runat="server" CssClass="pdo-overdue-field-label"
                                    AssociatedControlID="txtDepartment" Text="Department" />
                                <asp:TextBox ID="txtDepartment" CssClass="form-control" runat="server"
                                    ReadOnly="True" />
                            </div>
                            <div class="pdo-overdue-field">
                                <asp:Label ID="Label5" runat="server" CssClass="pdo-overdue-field-label"
                                    AssociatedControlID="txtOffice" Text="Office" />
                                <asp:TextBox ID="txtOffice" CssClass="form-control" runat="server"
                                    ReadOnly="True" />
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

                        <div class="pdo-overdue-filter-footer">
                            <div class="pdo-overdue-filter-note">
                                Both the on-screen report and Excel export are restricted to this login's department and office.
                            </div>
                            <div class="pdo-overdue-buttons">
                                <asp:Button ID="Cmd_Show" CssClass="btn-pdo-overdue-primary" runat="server"
                                    Text="Show report" OnClick="Cmd_Show_Click" />
                                <asp:Button ID="Cmd_Excel" CssClass="btn-pdo-overdue-secondary" runat="server"
                                    Text="Export to Excel" OnClick="Cmd_Excel_Click" Enabled="False" />
                            </div>
                        </div>
                    </section>

                    <section class="pdo-overdue-card" aria-labelledby="pdoOverdueResultsHeading">
                        <div class="pdo-overdue-results-heading">
                            <div>
                                <h2 id="pdoOverdueResultsHeading">Overdue applications</h2>
                                <p>Only records assigned to your authenticated office are included.</p>
                            </div>
                            <div class="pdo-overdue-results-hint">Scroll horizontally to view all columns.</div>
                        </div>

                        <div class="pdo-overdue-table-wrap">
                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                                DataKeyNames="PGC NO" DataSourceID="SqlDataSource5"
                                CssClass="pdo-overdue-grid" GridLines="None" CellPadding="0"
                                UseAccessibleHeader="True" ShowHeaderWhenEmpty="True"
                                OnRowDataBound="GridView1_RowDataBound"
                                EmptyDataText="Select Show report to display overdue grievances.">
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
                                SelectCommand="dbo.OverDuePendency_Office_Qry" SelectCommandType="StoredProcedure"
                                OnSelecting="SqlDataSource5_Selecting">
                                <SelectParameters>
                                    <asp:Parameter Name="Scode" Type="String" />
                                    <asp:Parameter Name="Dcode" Type="String" />
                                    <asp:Parameter Name="Deptcode" Type="Int16" />
                                    <asp:Parameter Name="OffCode" Type="Int16" />
                                    <asp:Parameter Name="Talukcode" Type="String" />
                                </SelectParameters>
                            </asp:SqlDataSource>
                        </div>
                    </section>
                </asp:Panel>
            </div>
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="Cmd_Excel" />
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>