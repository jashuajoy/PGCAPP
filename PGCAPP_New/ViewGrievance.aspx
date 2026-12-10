<%@ Page Title="View Grievance" Language="C#" MasterPageFile="~/MainSite.Master" AutoEventWireup="true" CodePage="65001" CodeBehind="ViewGrievance.aspx.cs" Inherits="PGCAPP_New.ViewGrievance" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <meta charset="utf-8" />
    <style>
        .view-grievance-page {
            max-width: 1180px;
            margin: 0 auto;
            padding: 26px 18px 42px;
            color: #352a24;
        }

        .grievance-heading {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 20px;
        }

        .grievance-heading-main {
            display: flex;
            align-items: center;
            gap: 13px;
            min-width: 0;
        }

        .grievance-heading-mark {
            display: flex;
            width: 48px;
            height: 48px;
            flex: 0 0 48px;
            align-items: center;
            justify-content: center;
            border-radius: 12px;
            background: #f7eee8;
            color: #762b00;
            font-size: 23px;
            font-weight: 750;
        }

        .grievance-eyebrow {
            margin-bottom: 4px;
            color: #9a6546;
            font-size: 10px;
            font-weight: 750;
            letter-spacing: .12em;
            text-transform: uppercase;
        }

        .grievance-heading h1 {
            margin: 0;
            color: #531f00;
            font-size: 24px;
            font-weight: 750;
            line-height: 1.25;
        }

        .grievance-heading p {
            margin: 5px 0 0;
            color: #786b62;
            font-size: 13px;
        }

        .grievance-actions {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 9px;
        }

        .grievance-actions .btn {
            min-height: 20px;
            border-radius: 8px;
            padding: 9px 17px;
            font-size: 12px;
            font-weight: 700;
        }

        .grievance-actions .btn-print {
            border: 1px solid #d8c7ba;
            background: #fff;
            color: #65351b;
        }

        .grievance-actions .btn-print:hover,
        .grievance-actions .btn-print:focus {
            border-color: #a65b31;
            background: #fbf6f2;
            color: #531f00;
        }

        .grievance-actions .btn-close {
            border: 1px solid #762b00;
            background: #762b00;
            color: #fff;
            width: auto;
        }

        .grievance-actions .btn-close:hover,
        .grievance-actions .btn-close:focus {
            border-color: #531f00;
            background: #531f00;
            color: #fff;
        }

        .grievance-card {
            overflow: hidden;
            border: 1px solid #eee4dd;
            border-radius: 13px;
            background: #fff;
            box-shadow: 0 2px 10px rgba(61,35,20,.05);
        }

        .grievance-card-heading {
            padding: 19px 22px;
            border-bottom: 1px solid #eee4dd;
            background: #fff;
        }

        .grievance-card-heading h2 {
            margin: 0;
            color: #531f00;
            font-size: 17px;
            font-weight: 750;
        }

        .grievance-card-heading p {
            margin: 5px 0 0;
            color: #81736a;
            font-size: 12px;
        }

        .grievance-details-wrap {
            width: 100%;
            overflow-x: auto;
        }

        .grievance-details {
            width: 100%;
            margin: 0;
            border-collapse: collapse;
            color: #42362f;
            font-size: 13px;
        }

        .grievance-details th {
            width: 23%;
            min-width: 170px;
            padding: 13px 18px;
            border-bottom: 1px solid #f0eae5;
            background: #fcf8f5;
            color: #5b3928;
            font-size: 12px;
            font-weight: 700;
            text-align: left;
            vertical-align: top;
        }

        .grievance-details td {
            padding: 13px 18px;
            border-bottom: 1px solid #f0eae5;
            background: #fff;
            color: #352a24;
            line-height: 1.6;
            overflow-wrap: anywhere;
            vertical-align: top;
        }

        .grievance-details tr:last-child th,
        .grievance-details tr:last-child td {
            border-bottom: 0;
        }

        .grievance-details .grievance-action-detail {
            display: block;
            min-height: 54px;
            white-space: pre-wrap;
            overflow-wrap: anywhere;
        }

        .grievance-details a {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            border: 1px solid #e6d4c8;
            border-radius: 7px;
            padding: 7px 11px;
            background: #fbf6f2;
            color: #762b00;
            font-size: 12px;
            font-weight: 700;
            text-decoration: none;
        }

        .grievance-details a:hover {
            border-color: #c9a58e;
            background: #f7eee8;
            color: #531f00;
            text-decoration: none;
        }

        .grievance-empty {
            padding: 28px !important;
            color: #786b62;
            background: #fcf8f5;
            text-align: center;
        }

        .grievance-note {
            margin-top: 14px;
            color: #81736a;
            font-size: 11px;
        }

        .grievance-note strong {
            color: #65351b;
        }

        @media (max-width: 767px) {
            .view-grievance-page { padding: 14px 10px 26px; }
            .grievance-heading { align-items: flex-start; }
            .grievance-heading h1 { font-size: 21px; }
            .grievance-actions { width: 100%; }
            .grievance-actions .btn { flex: 1 1 auto; }
            .grievance-card-heading { padding: 16px; }
            .grievance-details th {
                width: 38%;
                min-width: 135px;
                padding: 11px 12px;
            }
            .grievance-details td { padding: 11px 12px; }
        }

        @media print {
            .grievance-actions,
            .grievance-heading-mark,
            .grievance-eyebrow,
            .grievance-note {
                display: none !important;
            }

            .view-grievance-page {
                max-width: none;
                padding: 0;
            }

            .grievance-card {
                border: 0;
                box-shadow: none;
            }

            .grievance-details th,
            .grievance-details td {
                padding: 8px;
            }
        }
        .action-history-card {
            margin-top: 22px;
        }

        .action-history-table-wrap {
            width: 100%;
            overflow-x: auto;
            overscroll-behavior-x: contain;
        }

        .action-history-table {
            width: 100%;
            min-width: 760px;
            margin: 0;
            border-collapse: separate;
            border-spacing: 0;
            color: #352a24;
            font-size: 13px;
        }

        .action-history-table th {
            padding: 14px 16px;
            border: 0;
            border-bottom: 2px solid #531f00;
            background: #762b00;
            color: #fff;
            font-size: 11px;
            font-weight: 750;
            letter-spacing: .045em;
            text-align: left;
            text-transform: uppercase;
            white-space: nowrap;
        }

        .action-history-table td {
            padding: 14px 16px;
            border: 0;
            border-bottom: 1px solid #eee7e2;
            background: #fff;
            color: #42362f;
            font-size: 13px;
            line-height: 1.6;
            vertical-align: top;
        }

        .action-history-table .action-history-row-alt td {
            background: #fcf8f5;
        }

        .action-history-table tbody tr:hover td {
            background: #f7eee8;
        }

        .action-history-table th:first-child,
        .action-history-table td:first-child {
            width: 145px;
            white-space: nowrap;
        }

        .action-history-table th:nth-child(2),
        .action-history-table td:nth-child(2) {
            width: 105px;
            text-align: center;
            white-space: nowrap;
        }

        .action-history-table th:nth-child(3),
        .action-history-table td:nth-child(3) {
            min-width: 350px;
        }

        .action-history-table th:last-child,
        .action-history-table td:last-child {
            min-width: 190px;
        }

        .action-history-text {
            min-width: 300px;
            white-space: pre-wrap;
            overflow-wrap: anywhere;
        }

        .action-history-actor {
            display: inline-block;
            max-width: 260px;
            border: 1px solid #ead8cc;
            border-radius: 7px;
            padding: 5px 9px;
            background: #fbf6f2;
            color: #65351b;
            font-size: 12px;
            font-weight: 700;
            overflow-wrap: anywhere;
        }

        .action-history-empty td {
            padding: 28px !important;
            background: #fcf8f5 !important;
            color: #786b62 !important;
            text-align: center;
        }

        @media (max-width: 767px) {
            .action-history-card {
                margin-top: 16px;
            }

            .action-history-table {
                min-width: 700px;
            }

            .action-history-table th,
            .action-history-table td {
                padding: 11px 12px;
            }
        }

        @media print {
            .action-history-table {
                min-width: 0;
                font-size: 11px;
            }

            .action-history-table th,
            .action-history-table td {
                padding: 7px;
                color: #222 !important;
                background: #fff !important;
                border: 1px solid #bbb;
            }

            .action-history-actor {
                border: 0;
                padding: 0;
                background: transparent;
                color: #222;
            }
        }

    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" ScriptMode="Release" />

    <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <div class="view-grievance-page">
                <div class="grievance-heading">
                    <div class="grievance-heading-main">
                        <div class="grievance-heading-mark" aria-hidden="true">&#9776;</div>
                        <div>
                            <div class="grievance-eyebrow">Public Grievance System</div>
                            <h1>Grievance Details</h1>
                            <p>Review the application information and action taken by the concerned office.</p>
                        </div>
                    </div>

                    <div class="grievance-actions">
                        <asp:LinkButton ID="Link_Print" runat="server" CssClass="btn btn-print"
                            OnClick="Link_Print_Click">Print page</asp:LinkButton>
                        <asp:Button ID="Cmd_Close" runat="server" Text="Close"
                            CssClass="btn btn-close" OnClick="Cmd_Close_Click" />
                    </div>
                </div>

                <asp:Panel ID="Panel2" runat="server">
                    <asp:HiddenField ID="hidCSRF" runat="server" />

                    <section class="grievance-card">
                        <div class="grievance-card-heading">
                            <h2>Application information</h2>
                            <p>Official details recorded in the Public Grievance System.</p>
                        </div>

                        <div class="grievance-details-wrap">
                            <asp:DetailsView ID="DetailsView1" runat="server"
                                AutoGenerateRows="False" DataKeyNames="PGC NO"
                                DataSourceID="SqlDataSource1" GridLines="None"
                                CssClass="grievance-details"
                                EmptyDataText="No grievance details were found for this reference number.">
                                <Fields>
                                    <asp:BoundField DataField="State Name" HeaderText="State" SortExpression="State Name" />
                                    <asp:BoundField DataField="District Name" HeaderText="District" SortExpression="District Name" />
                                    <asp:BoundField DataField="Taluk Name" HeaderText="Taluk" SortExpression="Taluk Name" />
                                    <asp:BoundField DataField="PGC NO" HeaderText="PGC Number" ReadOnly="True" SortExpression="PGC NO" />
                                    <asp:BoundField DataField="PGC Name" HeaderText="Applicant name" SortExpression="PGC Name" />
                                    <asp:BoundField DataField="PGC Date" HeaderText="Received date" ReadOnly="True" SortExpression="PGC Date" />
                                    <asp:BoundField DataField="Subject" HeaderText="Subject" SortExpression="Subject" />
                                    <asp:HyperLinkField DataNavigateUrlFields="pgc no"
                                        DataNavigateUrlFormatString="~/PGCOfficers/Imgletter.aspx?pgc_no={0}"
                                        HeaderText="Supporting letter" Target="_blank" Text="View letter image" />
                                    <asp:BoundField DataField="Action Dept" HeaderText="Action department" SortExpression="Action Dept" />
                                    <asp:BoundField DataField="Office Name" HeaderText="Action office" SortExpression="Office Name" />
                                    <asp:TemplateField HeaderText="Action taken details" SortExpression="Action Taken Details">
                                        <ItemTemplate>
                                            <div class="grievance-action-detail">
                                                <asp:Literal ID="litActionTaken" runat="server" Mode="Encode"
                                                    Text='<%# Eval("Action Taken Details") %>' />
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:BoundField DataField="Category" HeaderText="Category" SortExpression="Category" />
                                    <asp:BoundField DataField="PGC Status" HeaderText="Current status" ReadOnly="True" SortExpression="PGC Status" />
                                    <asp:BoundField DataField="Closed Date" HeaderText="Closed date" ReadOnly="True" SortExpression="Closed Date" />
                                </Fields>
                                <FieldHeaderStyle CssClass="grievance-detail-label" />
                                <RowStyle CssClass="grievance-detail-row" />
                                <AlternatingRowStyle CssClass="grievance-detail-alt-row" />
                                <EmptyDataRowStyle CssClass="grievance-empty" />
                            </asp:DetailsView>
                        </div>
                    </section>

                    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                        ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                        SelectCommand="Track_Grievance_Grid" SelectCommandType="StoredProcedure">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="HPGCno" DefaultValue="0" Name="Pgcno"
                                PropertyName="Value" Type="String" />
                        </SelectParameters>
                    </asp:SqlDataSource>

                    <asp:HiddenField ID="HPGCno" runat="server" />

                    <section class="grievance-card action-history-card" aria-labelledby="actionHistoryHeading">
                        <div class="grievance-card-heading">
                            <h2 id="actionHistoryHeading">Action History</h2>
                            <p>A chronological record of actions submitted by the public and the concerned officers.</p>
                        </div>
                        <div class="action-history-table-wrap" role="region" aria-label="Grievance action history" tabindex="0">
                            <asp:GridView ID="GridViewActionHistory" runat="server"
                                AutoGenerateColumns="False"
                                DataSourceID="SqlDataSourceActionHistory"
                                CssClass="table action-history-table"
                                GridLines="None"
                                CellPadding="0"
                                UseAccessibleHeader="True"
                                EmptyDataText="No action history is available for this grievance."
                                ShowHeaderWhenEmpty="False">
                                <HeaderStyle CssClass="action-history-header" />
                                <RowStyle CssClass="action-history-row" />
                                <AlternatingRowStyle CssClass="action-history-row-alt" />
                                <EmptyDataRowStyle CssClass="action-history-empty" />
                                <Columns>
                                    <asp:BoundField DataField="Action_Date" HeaderText="Action Date"
                                        DataFormatString="{0:dd MMM yyyy}" HtmlEncode="False" />
                                    <asp:BoundField DataField="SLNo" HeaderText="Action No." />
                                    <asp:TemplateField HeaderText="Action Taken">
                                        <ItemTemplate>
                                            <div class="action-history-text">
                                                <asp:Literal ID="litHistoryAction" runat="server" Mode="Encode"
                                                    Text='<%# Eval("Action_Taken") %>' />
                                            </div>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="Action By">
                                        <ItemTemplate>
                                            <span class="action-history-actor"><%#: Eval("Action_By") %></span>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>
                        </div>
                    </section>

                    <asp:SqlDataSource ID="SqlDataSourceActionHistory" runat="server"
                        ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                        SelectCommand="PGC_ActionHistory_Grid" SelectCommandType="StoredProcedure">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="HPGCno" DefaultValue="0"
                                Name="Pgcno" PropertyName="Value" Type="String" />
                        </SelectParameters>
                    </asp:SqlDataSource>

                    <div class="grievance-note">
                        <strong>Note:</strong> The details displayed above are retrieved from the official grievance record.
                    </div>
                </asp:Panel>
            </div>
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="Link_Print" />
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>