
<%@ Page Title="Grievance Details"
    Language="C#"
    MasterPageFile="~/PGCMonitoring/MonitoringSite.Master"
    AutoEventWireup="true"
    CodeBehind="GrievanceDetails.aspx.cs"
    Inherits="PGCAPP_New.PGCMonitoring.GrievanceDetails" %>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="PageTitle" runat="server">
    Grievance Details
</asp:Content>

<asp:Content ID="ContentHead" ContentPlaceHolderID="head" runat="server">
    <style>
        .detail-card {
            background: #fff;
            border: 1px solid #e5e7eb;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
        }

        .detail-heading {
            font-size: 1.05rem;
            font-weight: 600;
            margin-bottom: 18px;
            color: #1f2937;
        }

        .detail-label {
            color: #6b7280;
            font-size: .82rem;
            margin-bottom: 4px;
        }

        .detail-value {
            color: #111827;
            font-weight: 500;
            overflow-wrap: anywhere;
        }

        .detail-field {
            margin-bottom: 18px;
        }

        .subject-box {
            white-space: pre-wrap;
            overflow-wrap: anywhere;
            background: #f9fafb;
            border: 1px solid #e5e7eb;
            border-radius: 7px;
            padding: 14px;
        }

        .action-item {
            border-left: 3px solid #64748b;
            padding: 4px 0 18px 16px;
            margin-left: 5px;
        }

        .action-item:last-child {
            padding-bottom: 0;
        }

        .action-date {
            font-size: .82rem;
            color: #64748b;
            margin-bottom: 6px;
        }

        .action-text {
            white-space: pre-wrap;
            overflow-wrap: anywhere;
            color: #1f2937;
        }

        .status-pending {
            color: #b45309;
            background: #fef3c7;
            padding: 4px 10px;
            border-radius: 20px;
            display: inline-block;
            font-size: .85rem;
        }

        .status-closed {
            color: #166534;
            background: #dcfce7;
            padding: 4px 10px;
            border-radius: 20px;
            display: inline-block;
            font-size: .85rem;
        }
    </style>
</asp:Content>

<asp:Content ID="ContentMain" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container-fluid py-3">

        <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-3">
            <div>
                <h4 class="mb-1">Grievance Details</h4>
                <asp:Literal ID="litPageSubtitle" runat="server" />
            </div>

            <asp:HyperLink ID="lnkBack" runat="server"
                CssClass="btn btn-outline-secondary"
                Text="Back to Dashboard" />
        </div>

        <asp:Panel ID="pnlMessage" runat="server" Visible="false"
            CssClass="alert alert-warning">
            <asp:Literal ID="litMessage" runat="server" />
        </asp:Panel>

        <asp:Panel ID="pnlDetails" runat="server" Visible="false">

            <!-- Grievance information -->
            <div class="detail-card">
                <div class="detail-heading">Grievance Information</div>

                <div class="row">
                    <div class="col-md-4 detail-field">
                        <div class="detail-label">PGC Number</div>
                        <div class="detail-value">
                            <asp:Literal ID="litPgcNo" runat="server" />
                        </div>
                    </div>

                    <div class="col-md-4 detail-field">
                        <div class="detail-label">Inward Number</div>
                        <div class="detail-value">
                            <asp:Literal ID="litInwardNo" runat="server" />
                        </div>
                    </div>

                    <div class="col-md-4 detail-field">
                        <div class="detail-label">Grievance Date</div>
                        <div class="detail-value">
                            <asp:Literal ID="litPgcDate" runat="server" />
                        </div>
                    </div>

                    <div class="col-md-4 detail-field">
                        <div class="detail-label">Applicant Name</div>
                        <div class="detail-value">
                            <asp:Literal ID="litApplicantName" runat="server" />
                        </div>
                    </div>

                    <div class="col-md-4 detail-field">
                        <div class="detail-label">Contact Number</div>
                        <div class="detail-value">
                            <asp:Literal ID="litTelephone" runat="server" />
                        </div>
                    </div>

                    <div class="col-md-4 detail-field">
                        <div class="detail-label">Status</div>
                        <div class="detail-value">
                            <asp:Literal ID="litStatus" runat="server" />
                        </div>
                    </div>
                </div>
            </div>

            <!-- Location -->
            <div class="detail-card">
                <div class="detail-heading">Location</div>

                <div class="row">
                    <div class="col-md-4 detail-field">
                        <div class="detail-label">Taluka</div>
                        <div class="detail-value">
                            <asp:Literal ID="litTaluk" runat="server" />
                        </div>
                    </div>

                    <div class="col-md-4 detail-field">
                        <div class="detail-label">Gram Panchayat</div>
                        <div class="detail-value">
                            <asp:Literal ID="litPanchayat" runat="server" />
                        </div>
                    </div>

                    <div class="col-md-4 detail-field">
                        <div class="detail-label">Village</div>
                        <div class="detail-value">
                            <asp:Literal ID="litVillage" runat="server" />
                        </div>
                    </div>
                </div>
            </div>

            <!-- Scheme and issue -->
            <div class="detail-card">
                <div class="detail-heading">Scheme Information</div>

                <div class="row">
                    <div class="col-md-6 detail-field">
                        <div class="detail-label">Scheme</div>
                        <div class="detail-value">
                            <asp:Literal ID="litScheme" runat="server" />
                        </div>
                    </div>

                    <div class="col-md-6 detail-field">
                        <div class="detail-label">Issue</div>
                        <div class="detail-value">
                            <asp:Literal ID="litIssue" runat="server" />
                        </div>
                    </div>

                    <div class="col-md-4 detail-field">
                        <div class="detail-label">Priority</div>
                        <div class="detail-value">
                            <asp:Literal ID="litPriority" runat="server" />
                        </div>
                    </div>

                    <div class="col-md-4 detail-field">
                        <div class="detail-label">Resolution Time (Days)</div>
                        <div class="detail-value">
                            <asp:Literal ID="litTimeBound" runat="server" />
                        </div>
                    </div>

                    <div class="col-md-4 detail-field">
                        <div class="detail-label">Closed Date</div>
                        <div class="detail-value">
                            <asp:Literal ID="litClosedDate" runat="server" />
                        </div>
                    </div>
                </div>
            </div>

            <!-- Subject -->
            <div class="detail-card">
                <div class="detail-heading">Grievance Subject / Description</div>
                <div class="subject-box">
                    <asp:Literal ID="litSubject" runat="server" />
                </div>
            </div>

            <!-- Action history -->
            <div class="detail-card">
                <div class="detail-heading">Action History</div>

                <asp:Panel ID="pnlNoActions" runat="server" Visible="false"
                    CssClass="text-muted">
                    No action history is available for this grievance.
                </asp:Panel>

                <asp:Repeater ID="rptActionHistory" runat="server">
                    <ItemTemplate>
                        <div class="action-item">
                            <div class="action-date">
                                <%#: Eval("Action_Date", "{0:dd-MM-yyyy}") %>
                                <span class="mx-1">|</span>
                                Action No. <%#: Eval("Slno") %>
                            </div>

                            <div class="action-text">
                                <%#: Eval("Action_Taken") %>
                            </div>

                            <div class="small text-muted mt-2">
                                Recorded by: <%#: Eval("Created_By") %>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

        </asp:Panel>
    </div>

</asp:Content>
