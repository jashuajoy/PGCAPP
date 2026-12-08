
<%@ Page Title="ZP Monitoring Dashboard"
    Language="C#"
    MasterPageFile="~/PGCMonitoring/MonitoringSite.Master"
    AutoEventWireup="true"
    CodeBehind="ZPMainPage.aspx.cs"
    Inherits="PGCAPP_New.PGCZP.ZPMainPage" %>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="PageTitle" runat="server">
    ZP Monitoring Dashboard
</asp:Content>

<asp:Content ID="ContentHead" ContentPlaceHolderID="head" runat="server">
    <style>
        .zp-dashboard { padding: 20px 0; }

        .dashboard-heading {
            display:flex; justify-content:space-between;
            align-items:center; flex-wrap:wrap;
            gap:12px; margin-bottom:22px;
        }

        .dashboard-heading h2 {
            font-size:23px; font-weight:700;
            margin:0; color:#263445;
        }

        .dashboard-subtitle {
            color:#6c757d; font-size:13px; margin-top:5px;
        }

        .summary-grid {
            display:grid;
            grid-template-columns:repeat(2,minmax(0,1fr));
            gap:16px; width:100%;
        }

        .dashboard-card {
            background:#fff; border:1px solid #e5e9ef;
            border-radius:10px; padding:20px;
            box-shadow:0 2px 8px rgba(0,0,0,.035);
            min-width:0;
        }

        .card-label { font-size:13px; color:#6c757d; margin-bottom:10px; }
        .card-value { font-size:30px; font-weight:700; color:#263445; }
        .card-description { font-size:12px; color:#8a929c; margin-top:8px; }

        .card-total { border-left:4px solid #4263eb; }
        .card-pending { border-left:4px solid #e09b24; }
        .card-overdue { border-left:4px solid #dc3545; }
        .card-closed { border-left:4px solid #198754; }

        .dashboard-section {
            background:#fff; border:1px solid #e5e9ef;
            border-radius:10px; margin-top:22px;
            padding:20px; box-shadow:0 2px 8px rgba(0,0,0,.035);
        }

        .section-heading {
            font-size:17px; font-weight:700;
            color:#263445; margin-bottom:5px;
        }

        .section-description {
            color:#7a838d; font-size:12px; margin-bottom:18px;
        }

        .dashboard-grid {
            width:100%; border-collapse:collapse; font-size:13px;
        }

        .dashboard-grid th {
            background:#f5f7fa; color:#4b5563;
            font-weight:600; padding:12px 10px;
            border-bottom:1px solid #e5e9ef;
            white-space:nowrap;
        }

        .dashboard-grid td {
            padding:11px 10px;
            border-bottom:1px solid #edf0f3;
            vertical-align:middle;
        }

        .filter-row {
            display:flex; flex-wrap:wrap;
            gap:10px; align-items:center; margin-bottom:16px;
        }

        .filter-search { flex:1; min-width:220px; }

        .filter-control {
            min-width:150px; height:38px;
            border:1px solid #dce1e7; border-radius:6px;
            padding:6px 10px; font-size:13px; width:100%;
        }

        .btn-dashboard {
            border:none; border-radius:6px;
            padding:9px 16px; font-size:13px;
            font-weight:600; cursor:pointer;
        }

        .btn-search { background:#3157c8; color:#fff; }
        .btn-reset { background:#edf0f4; color:#374151; }

        .btn-view {
            display:inline-block; background:#edf3ff;
            color:#3157c8; padding:5px 11px;
            border-radius:5px; text-decoration:none;
            font-size:12px; font-weight:600;
        }

        .status-pending { color:#a86c00; font-weight:600; }
        .status-closed { color:#198754; font-weight:600; }
        .status-other { color:#6c757d; font-weight:600; }

        .dashboard-error {
            background:#fff1f0; border:1px solid #f5c2c7;
            color:#842029; border-radius:7px;
            padding:12px 15px; margin-bottom:18px;
        }

        .dashboard-meta { color:#8a929c; font-size:11px; }
        .table-responsive { width:100%; overflow-x:auto; }

        @media (min-width:992px) {
            .summary-grid {
                grid-template-columns:repeat(4,minmax(0,1fr));
            }
        }

        @media (max-width:767px) {
            .dashboard-card { padding:15px; }
            .card-value { font-size:25px; }
            .dashboard-section { padding:14px; }
            .dashboard-heading h2 { font-size:20px; }
        }
    </style>
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="MainContent" runat="server">

<div class="container-fluid zp-dashboard">

    <div class="dashboard-heading">
        <div>
            <h2>Zilla Panchayat Monitoring Dashboard</h2>
            <div class="dashboard-subtitle">
                District-wide grievance monitoring — Bagalkot
            </div>
        </div>
        <div class="dashboard-meta">
            Last refreshed:
            <asp:Label ID="lblLastRefreshed" runat="server" />
        </div>
    </div>

    <asp:Panel ID="pnlError" runat="server"
        Visible="false" CssClass="dashboard-error">
        <asp:Label ID="lblError" runat="server" />
    </asp:Panel>

    <!-- Summary cards -->
    <div class="summary-grid">

        <div class="dashboard-card card-total">
            <div class="card-label">Total Grievances</div>
            <div class="card-value">
                <asp:Literal ID="litTotalGrievances" runat="server" />
            </div>
            <div class="card-description">Across all operational talukas</div>
        </div>

        <div class="dashboard-card card-pending">
            <div class="card-label">Pending</div>
            <div class="card-value">
                <asp:Literal ID="litPendingGrievances" runat="server" />
            </div>
            <div class="card-description">Awaiting resolution</div>
        </div>

        <div class="dashboard-card card-overdue">
            <div class="card-label">Overdue</div>
            <div class="card-value">
                <asp:Literal ID="litOverdueGrievances" runat="server" />
            </div>
            <div class="card-description">Pending beyond due date</div>
        </div>

        <div class="dashboard-card card-closed">
            <div class="card-label">Closed</div>
            <div class="card-value">
                <asp:Literal ID="litClosedGrievances" runat="server" />
            </div>
            <div class="card-description">Resolved and closed</div>
        </div>

    </div>

    <!-- Dashboard tabs -->
    <ul class="nav nav-tabs mt-4" role="tablist">
        <li class="nav-item" role="presentation">
            <asp:LinkButton ID="lnkTalukSummary" runat="server"
                CssClass="nav-link active" CausesValidation="false"
                OnClick="lnkTalukSummary_Click">Taluka Summary</asp:LinkButton>
        </li>
        <li class="nav-item" role="presentation">
            <asp:LinkButton ID="lnkGpPendency" runat="server"
                CssClass="nav-link" CausesValidation="false"
                OnClick="lnkGpPendency_Click">GP Pendency</asp:LinkButton>
        </li>
        <li class="nav-item" role="presentation">
            <asp:LinkButton ID="lnkGrievanceRegister" runat="server"
                CssClass="nav-link" CausesValidation="false"
                OnClick="lnkGrievanceRegister_Click">Grievance Register</asp:LinkButton>
        </li>
    </ul>

    <div class="tab-content pt-4">

        <asp:Panel ID="pnlTalukSummary" runat="server"
            CssClass="tab-pane fade show active">
            <div class="dashboard-section">
                <div class="section-heading">Taluka-wise Grievance Summary</div>
                <div class="section-description">
                    All nine operational talukas, including those with zero grievances.
                </div>
                <div class="table-responsive">
                    <asp:GridView ID="gvTalukSummary" runat="server"
                        AutoGenerateColumns="false" CssClass="dashboard-grid"
                        GridLines="None" EmptyDataText="No taluka records found.">
                        <Columns>
                            <asp:BoundField DataField="Taluk_name_eng" HeaderText="Taluka" />
                            <asp:BoundField DataField="TotalGrievances" HeaderText="Total" />
                            <asp:BoundField DataField="PendingGrievances" HeaderText="Pending" />
                            <asp:BoundField DataField="OverdueGrievances" HeaderText="Overdue" />
                            <asp:BoundField DataField="ClosedGrievances" HeaderText="Closed" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </asp:Panel>

        <asp:Panel ID="pnlGpPendency" runat="server"
            CssClass="tab-pane fade">
            <div class="dashboard-section">
                <div class="section-heading">Gram Panchayat-wise Pendency</div>
                <div class="section-description">
                    District-wide GP pendency, including GPs with zero grievances.
                </div>

                <div class="filter-row">
                    <div>
                        <asp:DropDownList ID="ddlGpTaluk" runat="server"
                            CssClass="filter-control"
                            AutoPostBack="true"
                            OnSelectedIndexChanged="GpTalukFilterChanged" />
                    </div>
                </div>

                <div class="table-responsive">
                    <asp:GridView ID="gvGpPendency" runat="server"
                        AutoGenerateColumns="false" CssClass="dashboard-grid"
                        GridLines="None" EmptyDataText="No Gram Panchayat records found.">
                        <Columns>
                            <asp:BoundField DataField="Taluk_Name_eng" HeaderText="Taluka" />
                            <asp:BoundField DataField="Panchayat_Name_eng" HeaderText="Gram Panchayat" />
                            <asp:BoundField DataField="TotalGrievances" HeaderText="Total" />
                            <asp:BoundField DataField="PendingGrievances" HeaderText="Pending" />
                            <asp:BoundField DataField="OverdueGrievances" HeaderText="Overdue" />
                            <asp:BoundField DataField="ClosedGrievances" HeaderText="Closed" />
                            <asp:BoundField DataField="OldestPendingDate"
                                HeaderText="Oldest Pending Date"
                                DataFormatString="{0:dd-MMM-yyyy}" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </asp:Panel>

        <asp:Panel ID="pnlGrievanceRegister" runat="server"
            CssClass="tab-pane fade">
            <div class="dashboard-section">
                <div class="section-heading">District Grievance Register</div>
                <div class="section-description">
                    Search and view grievances across Bagalkot district.
                    Details are available in read-only mode.
                </div>

                <div class="filter-row">
                    <div class="filter-search">
                        <asp:TextBox ID="txtSearch" runat="server"
                            CssClass="filter-control"
                            placeholder="Search grievance number, applicant or subject" />
                    </div>
                    <div>
                        <asp:DropDownList ID="ddlTaluk" runat="server"
                            CssClass="filter-control" AutoPostBack="true"
                            OnSelectedIndexChanged="FilterChanged" />
                    </div>
                    <div>
                        <asp:DropDownList ID="ddlScheme" runat="server"
                            CssClass="filter-control" AutoPostBack="true"
                            OnSelectedIndexChanged="FilterChanged" />
                    </div>
                    <div>
                        <asp:DropDownList ID="ddlStatus" runat="server"
                            CssClass="filter-control" AutoPostBack="true"
                            OnSelectedIndexChanged="FilterChanged">
                            <asp:ListItem Text="All Statuses" Value="ALL" />
                            <asp:ListItem Text="Pending" Value="P" />
                            <asp:ListItem Text="Closed" Value="C" />
                        </asp:DropDownList>
                    </div>
                    <asp:Button ID="btnSearch" runat="server"
                        Text="Search" CssClass="btn-dashboard btn-search"
                        OnClick="btnSearch_Click" />
                    <asp:Button ID="btnReset" runat="server"
                        Text="Reset" CssClass="btn-dashboard btn-reset"
                        OnClick="btnReset_Click" CausesValidation="false" />
                </div>

                <div class="table-responsive">
                    <asp:GridView ID="gvGrievances" runat="server"
                        AutoGenerateColumns="false" CssClass="dashboard-grid"
                        GridLines="None" AllowPaging="true" PageSize="10"
                        EmptyDataText="No grievances found."
                        OnPageIndexChanging="gvGrievances_PageIndexChanging"
                        OnRowCommand="gvGrievances_RowCommand"
                        OnRowDataBound="gvGrievances_RowDataBound">
                        <Columns>
                            <asp:BoundField DataField="PGC_No" HeaderText="Grievance No." />
                            <asp:BoundField DataField="PGC_Date" HeaderText="Date"
                                DataFormatString="{0:dd-MMM-yyyy}" />
                            <asp:BoundField DataField="PGC_Name" HeaderText="Applicant" />
                            <asp:BoundField DataField="Taluk_name_eng" HeaderText="Taluka" />
                            <asp:BoundField DataField="Panchayat_Name_eng" HeaderText="Gram Panchayat" />
                            <asp:BoundField DataField="Village_Name_eng" HeaderText="Village" />
                            <asp:BoundField DataField="Scheme_Name" HeaderText="Scheme" />
                            <asp:BoundField DataField="Issue_Name" HeaderText="Issue" />
                            <asp:BoundField DataField="Priority_Name" HeaderText="Priority" />
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <asp:Label ID="lblStatus" runat="server"
                                        Text='<%# Eval("PGC_status") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                    <asp:LinkButton ID="lnkView" runat="server"
                                        Text="View" CssClass="btn-view"
                                        CommandName="ViewGrievance"
                                        CommandArgument='<%# Eval("PGC_No") %>'
                                        CausesValidation="false" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </asp:Panel>

    </div>
</div>

</asp:Content>
