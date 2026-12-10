<%@ Page Title="PGC Cell Abstract Report" Language="C#" MasterPageFile="~/PGC/PGCSite.Master" AutoEventWireup="true" CodePage="65001" CodeBehind="AbsReport.aspx.cs" Inherits="PGCAPP_New.PGCCellReports.AbsReport" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <meta charset="utf-8" />
    <style>
        .abstract-report-page {
            max-width: 1700px;
            margin: 0 auto;
            padding: 20px 1rem 2.5rem;
        }

        .dashboard-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            margin-bottom: 22px;
        }

        .dashboard-heading h2 {
            font-size: 23px;
            font-weight: 700;
            margin: 0;
            color: #531f00;
        }

        .dashboard-subtitle {
            color: #786b62;
            font-size: 13px;
            margin-top: 5px;
        }

        .dashboard-meta {
            color: #8a929c;
            font-size: 11px;
        }

        .dashboard-card {
            background: #fff;
            border: 1px solid #eee4dd;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 2px 8px rgba(61,35,20,.045);
            min-width: 0;
        }

        .dashboard-card .card-label {
            font-size: 13px;
            color: #786b62;
            margin-bottom: 10px;
        }

        .dashboard-card .card-value {
            font-size: 30px;
            font-weight: 700;
            line-height: 1.2;
            color: #352a24;
        }

        .dashboard-card .card-description {
            font-size: 12px;
            color: #8a817b;
            margin-top: 8px;
        }

        .card-total { border-left: 4px solid #762b00; }
        .card-disposed { border-left: 4px solid #198754; }
        .card-pending { border-left: 4px solid #d28a16; }
        .card-taluks { border-left: 4px solid #64748b; }

        .summary-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 16px;
            width: 100%;
        }

        @media (min-width: 992px) {
            .summary-grid {
                grid-template-columns: repeat(4, minmax(0, 1fr));
            }
        }

        .dashboard-section {
            background: #fff;
            border: 1px solid #eee4dd;
            border-radius: 12px;
            margin-top: 22px;
            padding: 20px;
            box-shadow: 0 2px 8px rgba(61,35,20,.045);
        }

        .section-heading {
            font-size: 17px;
            font-weight: 700;
            color: #531f00;
            margin-bottom: 5px;
        }

        .section-description {
            color: #81736a;
            font-size: 12px;
            margin-bottom: 18px;
        }

        .dashboard-grid {
            width: 100%;
            border-collapse: collapse;
            font-size: 13px;
            color: #42362f;
        }

        .dashboard-grid th {
            background: #fcf8f5;
            color: #5b3928;
            font-weight: 650;
            padding: 11px 10px;
            border: 1px solid #eee4dd;
            white-space: nowrap;
            text-align: left;
        }

        .dashboard-grid td {
            padding: 10px;
            border: 1px solid #f0eae5;
            vertical-align: middle;
            white-space: nowrap;
        }

        .dashboard-grid tr:last-child td {
            border-bottom: none;
        }

        .dashboard-grid tr:hover td {
            background: #fdfaf8;
        }

        .dashboard-grid tfoot td,
        .dashboard-grid tr.footer-row td {
            background: #f8eee7;
            color: #531f00;
            font-weight: 700;
            border-top: 2px solid #dec4b4;
        }

        .group-header-row th {
            background: #762b00 !important;
            color: #ffffff !important;
            text-align: center !important;
            border-color: #762b00 !important;
        }

        .table-responsive {
            width: 100%;
            overflow-x: auto;
        }

        .taluk-detail-table {
            min-width: 2200px;
        }

        .report-filter-card {
            background: #fff;
            border: 1px solid #eee4dd;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 2px 8px rgba(61,35,20,.045);
        }

        .report-filter-heading {
            font-size: 16px;
            font-weight: 700;
            color: #531f00;
            margin-bottom: 4px;
        }

        .report-filter-description {
            color: #81736a;
            font-size: 12px;
            margin-bottom: 18px;
        }

        .abstract-report-page .form-label {
            display: block;
            margin-bottom: 6px;
            color: #40332c;
            font-size: 13px;
            font-weight: 650;
        }

        .abstract-report-page .form-select {
            min-width: 0;
            width: 100%;
            height: 40px;
            border: 1px solid #dfd4cd;
            border-radius: 8px;
            padding: 6px 10px;
            color: #352a24;
            font-size: 13px;
        }

        .abstract-report-page .form-select:focus {
            border-color: #a65b31;
            box-shadow: 0 0 0 .2rem rgba(118,43,0,.12);
        }

        .abstract-report-page .form-select:disabled {
            color: #62564f;
            background: #f7f3f0;
            opacity: 1;
        }

        .report-period-options {
            display: flex;
            min-height: 40px;
            align-items: center;
            flex-wrap: wrap;
            gap: 6px 14px;
            padding: 4px 0;
        }

        .report-period-options input {
            margin-right: 4px;
            accent-color: #762b00;
        }

        .report-period-options label {
            margin: 0 5px 0 0;
            color: #40332c;
            font-size: 13px;
            font-weight: 500;
        }

        .btn-generate-report {
            width: 100%;
            min-height: 40px;
            border: 1px solid #762b00;
            border-radius: 8px;
            background: #762b00;
            color: #fff;
            font-size: 13px;
            font-weight: 650;
        }

        .btn-generate-report:hover,
        .btn-generate-report:focus {
            border-color: #531f00;
            background: #531f00;
            color: #fff;
        }

        .report-required-mark {
            margin-left: 3px;
            color: #b42318;
            font-weight: 700;
        }

        .abstract-report-note {
            margin-top: 15px;
            color: #786b62;
            font-size: 12px;
        }

        .abstract-report-note strong {
            color: #531f00;
        }

        .dashboard-error {
            background: #fff1f0;
            border: 1px solid #f5c2c7;
            color: #842029;
            border-radius: 7px;
            padding: 12px 15px;
            margin-bottom: 18px;
            font-size: 13px;
        }

        .dashboard-empty {
            padding: 24px;
            color: #786b62;
            text-align: center;
            background: #fcf8f5;
            border: 1px dashed #decfc4;
            border-radius: 9px;
        }

        .report-progress-overlay {
            position: fixed;
            z-index: 2000;
            inset: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 1rem;
            background: rgba(45,31,23,.28);
        }

        .report-progress-card {
            display: flex;
            align-items: center;
            gap: .8rem;
            padding: 1rem 1.25rem;
            border: 1px solid #eee4dd;
            border-radius: 12px;
            color: #531f00;
            background: #ffffff;
            box-shadow: 0 12px 36px rgba(40,24,14,.16);
            font-weight: 600;
        }

        .report-progress-card img {
            width: 34px;
            height: 34px;
        }

        @media (max-width: 767px) {
            .abstract-report-page {
                padding: 12px .65rem 1.5rem;
            }

            .dashboard-card {
                padding: 15px;
            }

            .dashboard-card .card-value {
                font-size: 25px;
            }

            .dashboard-section,
            .report-filter-card {
                padding: 14px;
            }

            .dashboard-heading h2 {
                font-size: 20px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" ScriptMode="Release">
    </asp:ScriptManager>

    <asp:UpdateProgress ID="updProgress" AssociatedUpdatePanelID="UpdatePanel1" runat="server">
        <ProgressTemplate>
            <div class="report-progress-overlay">
                <div class="report-progress-card">
                    <img alt="" src="../Imgs/waiting.gif" />
                    <span>Preparing abstract dashboard...</span>
                </div>
            </div>
        </ProgressTemplate>
    </asp:UpdateProgress>

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <div class="container-fluid abstract-report-page">
                <asp:Panel ID="Panel1" runat="server">
                    <div class="dashboard-heading">
                        <div>
                            <h2>Pendency Abstract Dashboard</h2>
                            <div class="dashboard-subtitle">
                                District-wide grievance summary for the PGC Cell. Use the optional Taluk filter to narrow the report.
                            </div>
                        </div>
                        <div class="dashboard-meta">
                            <asp:Label ID="lblReportPeriod" runat="server" />
                        </div>
                    </div>

                    <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="dashboard-error">
                        <asp:Label ID="lblError" runat="server" />
                    </asp:Panel>

                    <div class="report-filter-card">
                        <div class="report-filter-heading">Report filters</div>
                        <div class="report-filter-description">
                            State and district are fixed to your login. Choose a Taluk or keep All Taluks to view the whole district.
                        </div>
                        <asp:HiddenField ID="hidCSRF" runat="server" />

                        <div class="row g-3 align-items-end">
                            <div class="col-12 col-md-6 col-xl-2">
                                <asp:Label ID="Label2" runat="server" CssClass="form-label" AssociatedControlID="DDL_State" Text="State / &#xCB0;&#xCBE;&#xC9C;&#xCCD;&#xCAF;" />
                                <span class="report-required-mark">*</span>
                                <asp:DropDownList ID="DDL_State" CssClass="form-select" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="State_name_Eng" DataValueField="State_code" ValidationGroup="VGroup3" Enabled="False" />
                                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="State_Combo_Qry" SelectCommandType="StoredProcedure" />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="DDL_State" Display="None" ErrorMessage="Select State" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3" />
                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator4_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator4_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator4" />
                            </div>

                            <div class="col-12 col-md-6 col-xl-2">
                                <asp:Label ID="Label3" runat="server" CssClass="form-label" AssociatedControlID="DDL_District" Text="District / &#xC9C;&#xCBF;&#xCB2;&#xCCD;&#xCB2;&#xCC6;" />
                                <span class="report-required-mark">*</span>
                                <asp:DropDownList ID="DDL_District" CssClass="form-select" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource2" DataTextField="district_name_Eng" DataValueField="district_code" ValidationGroup="VGroup3" Enabled="False" />
                                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="District_Combo_Qry" SelectCommandType="StoredProcedure">
                                    <SelectParameters>
                                        <asp:ControlParameter ControlID="DDL_State" DefaultValue="0" Name="Scode" PropertyName="SelectedValue" Type="String" />
                                    </SelectParameters>
                                </asp:SqlDataSource>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="DDL_District" Display="None" ErrorMessage="Select District" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3" />
                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator5_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator5_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator5" />
                            </div>

                            <div class="col-12 col-md-6 col-xl-2">
                                <asp:Label ID="Label17" runat="server" CssClass="form-label" AssociatedControlID="DDL_Taluk" Text="Taluk / &#xCA4;&#xCBE;&#xCB2;&#xCCD;&#xCB2;&#xCC2;&#xC95;&#xCC1;" />
                                <asp:DropDownList ID="DDL_Taluk" CssClass="form-select" runat="server"
                                    DataSourceID="SqlDataSource4" DataTextField="taluk_name_eng" DataValueField="taluk_code"
                                    OnDataBound="DDL_Taluk_DataBound">
                                </asp:DropDownList>
                                <asp:SqlDataSource ID="SqlDataSource4" runat="server"
                                    ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                    SelectCommand="Taluk_Combo_Qry" SelectCommandType="StoredProcedure">
                                    <SelectParameters>
                                        <asp:ControlParameter ControlID="DDL_State" DefaultValue="0" Name="Scode" PropertyName="SelectedValue" Type="String" />
                                        <asp:ControlParameter ControlID="DDL_District" DefaultValue="0" Name="dcode" PropertyName="SelectedValue" Type="String" />
                                    </SelectParameters>
                                </asp:SqlDataSource>
                            </div>

                            <div class="col-12 col-md-6 col-xl-2">
                                <asp:Label ID="Label16" runat="server" CssClass="form-label" AssociatedControlID="RBL_All" Text="Report period" />
                                <asp:RadioButtonList ID="RBL_All" runat="server" CssClass="report-period-options" AutoPostBack="True" OnSelectedIndexChanged="RBL_All_SelectedIndexChanged" RepeatDirection="Horizontal" RepeatLayout="Flow" ValidationGroup="VGroup3">
                                    <asp:ListItem Value="Y">All years</asp:ListItem>
                                    <asp:ListItem Value="N">Selected year</asp:ListItem>
                                </asp:RadioButtonList>
                            </div>

                            <div class="col-12 col-md-6 col-xl-2">
                                <asp:Label ID="Label4" runat="server" CssClass="form-label" AssociatedControlID="DDL_Year" Text="Year" />
                                <asp:DropDownList ID="DDL_Year" CssClass="form-select" runat="server" DataSourceID="SqlDataSource3" DataTextField="Year_name" DataValueField="year_code" />
                                <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Year_Combo_Qry" SelectCommandType="StoredProcedure" />
                            </div>

                            <div class="col-12 col-md-6 col-xl-2">
                                <asp:Button ID="Cmd_Show" CssClass="btn-generate-report" runat="server" Text="Generate Report" ValidationGroup="VGroup3" OnClick="Cmd_Show_Click" />
                            </div>
                        </div>
                    </div>

                    <asp:Panel ID="pnlDashboard" runat="server" Visible="false">
                        <div class="summary-grid mt-4">
                            <div class="dashboard-card card-total">
                                <div class="card-label">Total Applications</div>
                                <div class="card-value"><asp:Literal ID="litTotalReceived" runat="server" /></div>
                                <div class="card-description">Received across all grievance sources</div>
                            </div>
                            <div class="dashboard-card card-disposed">
                                <div class="card-label">Disposed</div>
                                <div class="card-value"><asp:Literal ID="litTotalDisposed" runat="server" /></div>
                                <div class="card-description">Disposal rate: <asp:Literal ID="litDisposalRate" runat="server" /></div>
                            </div>
                            <div class="dashboard-card card-pending">
                                <div class="card-label">Pending</div>
                                <div class="card-value"><asp:Literal ID="litTotalPending" runat="server" /></div>
                                <div class="card-description">Awaiting disposal</div>
                            </div>
                            <div class="dashboard-card card-taluks">
                                <div class="card-label">Taluks Covered</div>
                                <div class="card-value"><asp:Literal ID="litTalukCount" runat="server" /></div>
                                <div class="card-description">Taluks included in this abstract</div>
                            </div>
                        </div>

                        <div class="dashboard-section">
                            <div class="section-heading">Source-wise Summary</div>
                            <div class="section-description">
                                Consolidated received, disposed and pending applications across the eight grievance sources.
                            </div>
                            <div class="table-responsive">
                                <asp:GridView ID="gvSourceSummary" runat="server" AutoGenerateColumns="false" CssClass="dashboard-grid" GridLines="None" ShowFooter="true" UseAccessibleHeader="true">
                                    <Columns>
                                        <asp:BoundField DataField="SourceName" HeaderText="Grievance Source" />
                                        <asp:BoundField DataField="Received" HeaderText="Received" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />
                                        <asp:BoundField DataField="Disposed" HeaderText="Disposed" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />
                                        <asp:BoundField DataField="Pending" HeaderText="Pending" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />
                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>

                        <div class="dashboard-section">
                            <div class="section-heading">Taluk-wise Detailed Summary</div>
                            <div class="section-description">
                                Received (R), Disposed (D) and Pending (P) counts are shown for every source, with overall totals for each taluk.
                            </div>
                            <div class="table-responsive">
                                <asp:GridView ID="gvTalukDetails" runat="server" AutoGenerateColumns="false" CssClass="dashboard-grid taluk-detail-table" GridLines="None" ShowFooter="true" UseAccessibleHeader="true" OnRowCreated="gvTalukDetails_RowCreated">
                                    <Columns>
                                        <asp:BoundField DataField="SlNo" HeaderText="Sl. No." />
                                        <asp:BoundField DataField="talukName" HeaderText="Taluk" />
                                        
                                        <asp:BoundField DataField="GovernmentTotal" HeaderText="Received" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />
                                        <asp:BoundField DataField="GovernmentSolved" HeaderText="Disposed" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />
                                        <asp:BoundField DataField="GovernmentPendency" HeaderText="Pending" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />

                                        <asp:BoundField DataField="DCOfficeTotal" HeaderText="Received" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />
                                        <asp:BoundField DataField="DCOfficeSolved" HeaderText="Disposed" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />
                                        <asp:BoundField DataField="DCOfficePendency" HeaderText="Pending" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />

                                        <asp:BoundField DataField="WatsAppTotal" HeaderText="Received" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />
                                        <asp:BoundField DataField="WatsAppSolved" HeaderText="Disposed" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />
                                        <asp:BoundField DataField="WatsAppPendency" HeaderText="Pending" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />

                                        <asp:BoundField DataField="JanaspandanaTotal" HeaderText="Received" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />
                                        <asp:BoundField DataField="JanaspandanaSolved" HeaderText="Disposed" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />
                                        <asp:BoundField DataField="JanaspandanaPendency" HeaderText="Pending" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />

                                        <asp:BoundField DataField="PGCTotal" HeaderText="Received" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />
                                        <asp:BoundField DataField="PGCSolved" HeaderText="Disposed" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />
                                        <asp:BoundField DataField="PGCPendency" HeaderText="Pending" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />

                                        <asp:BoundField DataField="PhoneinProgrammeTotal" HeaderText="Received" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />
                                        <asp:BoundField DataField="PhoneinProgrammeSolved" HeaderText="Disposed" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />
                                        <asp:BoundField DataField="PhoneinProgrammePendency" HeaderText="Pending" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />

                                        <asp:BoundField DataField="NewsPaperTotal" HeaderText="Received" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />
                                        <asp:BoundField DataField="NewsPaperSolved" HeaderText="Disposed" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />
                                        <asp:BoundField DataField="NewsPaperPendency" HeaderText="Pending" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />

                                        <asp:BoundField DataField="ByPublicTotal" HeaderText="Received" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />
                                        <asp:BoundField DataField="ByPublicSolved" HeaderText="Disposed" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />
                                        <asp:BoundField DataField="ByPublicPendency" HeaderText="Pending" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />

                                        <asp:BoundField DataField="OverallReceived" HeaderText="Received" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />
                                        <asp:BoundField DataField="OverallDisposed" HeaderText="Disposed" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />
                                        <asp:BoundField DataField="OverallPending" HeaderText="Pending" DataFormatString="{0:N0}" ItemStyle-HorizontalAlign="Right" />
                                    </Columns>
                                </asp:GridView>
                            </div>
                        </div>
                    </asp:Panel>

                    <div class="abstract-report-note">
                        Source categories and totals follow the existing abstract-report structure; this PGC Cell report groups them by Taluk. The detailed taluk table can be scrolled horizontally on smaller screens.
                    </div>
                </asp:Panel>
            </div>
        </ContentTemplate>
    </asp:UpdatePanel>
</asp:Content>
