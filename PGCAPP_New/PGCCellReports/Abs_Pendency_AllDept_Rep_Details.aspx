<%@ Page Title="PGC Cell Pendency Details" Language="C#" MasterPageFile="~/PGC/PGCSite.Master" AutoEventWireup="true" CodePage="65001" CodeBehind="Abs_Pendency_AllDept_Rep_Details.aspx.cs" Inherits="PGCAPP_New.PGCCellReports.Abs_Pendency_AllDept_Rep_Details" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <meta charset="utf-8" />
    <style>
        .pgc-detail-page {
            max-width: 1800px;
            margin: 0 auto;
            padding: 22px 18px 40px;
            color: #352a24;
        }

        .pgc-detail-heading {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 14px;
            margin-bottom: 20px;
        }

        .pgc-detail-heading-main {
            display: flex;
            align-items: center;
            gap: 13px;
            min-width: 0;
        }

        .pgc-detail-heading-mark {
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

        .pgc-detail-eyebrow {
            margin-bottom: 4px;
            color: #9a6546;
            font-size: 10px;
            font-weight: 750;
            letter-spacing: .12em;
            text-transform: uppercase;
        }

        .pgc-detail-heading h1 {
            margin: 0;
            color: #531f00;
            font-size: 24px;
            font-weight: 750;
            line-height: 1.25;
        }

        .pgc-detail-heading p {
            margin: 5px 0 0;
            color: #786b62;
            font-size: 13px;
        }

        .pgc-detail-actions {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 9px;
        }

        .pgc-detail-actions .btn {
            min-height: 39px;
            border-radius: 8px;
            padding: 8px 16px;
            font-size: 12px;
            font-weight: 700;
        }

        .pgc-detail-actions .btn-print {
            border: 1px solid #d8c7ba;
            background: #fff;
            color: #65351b;
        }

        .pgc-detail-actions .btn-print:hover,
        .pgc-detail-actions .btn-print:focus {
            border-color: #a65b31;
            background: #fbf6f2;
            color: #531f00;
        }

        .pgc-detail-actions .btn-back {
            border: 1px solid #762b00;
            background: #762b00;
            color: #fff;
        }

        .pgc-detail-actions .btn-back:hover,
        .pgc-detail-actions .btn-back:focus {
            border-color: #531f00;
            background: #531f00;
            color: #fff;
        }

        .pgc-detail-card {
            min-width: 0;
            padding: 21px;
            border: 1px solid #eee4dd;
            border-radius: 12px;
            background: #fff;
            box-shadow: 0 2px 9px rgba(61,35,20,.045);
        }

        .pgc-detail-card-heading {
            margin-bottom: 16px;
        }

        .pgc-detail-card-heading h2 {
            margin: 0;
            color: #531f00;
            font-size: 17px;
            font-weight: 750;
        }

        .pgc-detail-card-heading p {
            margin: 5px 0 0;
            color: #81736a;
            font-size: 12px;
        }

        .pgc-detail-table-wrap {
            width: 100%;
            overflow-x: auto;
            border: 1px solid #eee4dd;
            border-radius: 9px;
            -webkit-overflow-scrolling: touch;
        }

        .pgc-detail-grid {
            width: 100%;
            min-width: 1320px;
            margin: 0;
            border-collapse: separate;
            border-spacing: 0;
            color: #42362f;
            font-size: 12px;
        }

        .pgc-detail-grid th {
            padding: 12px 11px;
            border-bottom: 1px solid #e9dcd2;
            background: #fcf8f5;
            color: #5b3928;
            font-weight: 700;
            text-align: left;
            white-space: nowrap;
        }

        .pgc-detail-grid td {
            padding: 11px;
            border-bottom: 1px solid #f0eae5;
            vertical-align: middle;
        }

        .pgc-detail-grid tr:last-child td {
            border-bottom: 0;
        }

        .pgc-detail-grid tr:hover td {
            background: #fdfaf8;
        }

        .pgc-detail-grid a {
            color: #762b00;
            font-weight: 750;
            text-decoration: none;
            white-space: nowrap;
        }

        .pgc-detail-grid a:hover {
            color: #531f00;
            text-decoration: underline;
        }

        .pgc-status-cell {
            font-weight: 750;
            white-space: nowrap;
        }

        .pgc-status-pending {
            color: #9a5a00 !important;
            background: #fff8e7 !important;
        }

        .pgc-status-closed {
            color: #176b45 !important;
            background: #eaf7ef !important;
        }

        .pgc-days-cell {
            font-variant-numeric: tabular-nums;
            font-weight: 700;
            text-align: right;
            white-space: nowrap;
        }

        .pgc-detail-empty {
            padding: 28px !important;
            color: #786b62;
            background: #fcf8f5;
            text-align: center;
        }

        .pgc-detail-progress {
            position: fixed;
            z-index: 2000;
            inset: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 1rem;
            background: rgba(45,31,23,.28);
        }

        .pgc-detail-progress-card {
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

        .pgc-detail-progress-card img {
            width: 34px;
            height: 34px;
        }

        @media (max-width: 767px) {
            .pgc-detail-page { padding: 12px 10px 24px; }
            .pgc-detail-card { padding: 15px; }
            .pgc-detail-heading h1 { font-size: 20px; }
            .pgc-detail-heading { align-items: flex-start; }
            .pgc-detail-actions { width: 100%; }
            .pgc-detail-actions .btn { flex: 1 1 auto; }
        }

        @media print {
            .pgc-detail-actions,
            .pgc-detail-heading-mark,
            .pgc-detail-eyebrow {
                display: none !important;
            }

            .pgc-detail-page {
                max-width: none;
                padding: 0;
            }

            .pgc-detail-card {
                border: 0;
                padding: 0;
                box-shadow: none;
            }

            .pgc-detail-table-wrap {
                overflow: visible;
                border: 0;
            }

            .pgc-detail-grid {
                min-width: 0;
                font-size: 9pt;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" ScriptMode="Release" />

    <asp:UpdateProgress ID="updProgress" AssociatedUpdatePanelID="UpdatePanel1" runat="server">
        <ProgressTemplate>
            <div class="pgc-detail-progress">
                <div class="pgc-detail-progress-card">
                    <img alt="" src="../Imgs/waiting.gif" />
                    <span>Loading applications...</span>
                </div>
            </div>
        </ProgressTemplate>
    </asp:UpdateProgress>

    <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <div class="pgc-detail-page">
                <div class="pgc-detail-heading">
                    <div class="pgc-detail-heading-main">
                        <div class="pgc-detail-heading-mark" aria-hidden="true">&#9776;</div>
                        <div>
                            <div class="pgc-detail-eyebrow">PGC Cell Reports</div>
                            <h1>Pendency Details</h1>
                            <p>Applications matching the selected department, office and category.</p>
                        </div>
                    </div>

                    <div class="pgc-detail-actions">
                        <asp:LinkButton ID="Link_Print" runat="server" CssClass="btn btn-print"
                            OnClick="Link_Print_Click">Print page</asp:LinkButton>
                        <asp:Button ID="Cmd_Back" runat="server" Text="Back to report"
                            CssClass="btn btn-back" OnClick="Cmd_Back_Click" />
                    </div>
                </div>

                <asp:Panel ID="Panel2" runat="server">
                    <asp:HiddenField ID="hidCSRF" runat="server" />

                    <section class="pgc-detail-card">
                        <div class="pgc-detail-card-heading">
                            <h2>Pending applications</h2>
                            <p>Select a PGC number to view the complete grievance record.</p>
                        </div>

                        <div class="pgc-detail-table-wrap">
                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                                CssClass="pgc-detail-grid" CellPadding="0" DataKeyNames="PGC NO"
                                DataSourceID="SqlDataSource1" GridLines="None"
                                OnRowDataBound="GridView1_RowDataBound"
                                EmptyDataText="No pending applications were found for this selection."
                                UseAccessibleHeader="True">
                                <Columns>
                                    <asp:BoundField DataField="State Name" HeaderText="State" SortExpression="State Name" />
                                    <asp:BoundField DataField="District Name" HeaderText="District" SortExpression="District Name" />
                                    <asp:BoundField DataField="Taluk Name" HeaderText="Taluk" SortExpression="Taluk Name" />
                                    <asp:HyperLinkField DataNavigateUrlFields="PGC NO"
                                        DataNavigateUrlFormatString="~/ViewGrievance.aspx?pgc_no={0}"
                                        DataTextField="PGC NO" HeaderText="PGC Number" Target="_blank" />
                                    <asp:BoundField DataField="PGC Name" HeaderText="Applicant" SortExpression="PGC Name" />
                                    <asp:BoundField DataField="PGC Date" HeaderText="Received date" ReadOnly="True" SortExpression="PGC Date" />
                                    <asp:BoundField DataField="Subject" HeaderText="Subject" SortExpression="Subject" />
                                    <asp:BoundField DataField="Action Dept" HeaderText="Action department" SortExpression="Action Dept" />
                                    <asp:BoundField DataField="Office Name" HeaderText="Office" SortExpression="Office Name" />
                                    <asp:BoundField DataField="Category" HeaderText="Category" SortExpression="Category" />
                                    <asp:BoundField DataField="Pendency Days" HeaderText="Pending days" ReadOnly="True" SortExpression="Pendency Days">
                                        <ItemStyle CssClass="pgc-days-cell" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="Status" HeaderText="Status" ReadOnly="True" SortExpression="Status" />
                                </Columns>
                                <HeaderStyle CssClass="pgc-detail-grid-header" />
                                <RowStyle CssClass="pgc-detail-grid-row" />
                                <AlternatingRowStyle CssClass="pgc-detail-grid-alt" />
                                <EmptyDataRowStyle CssClass="pgc-detail-empty" />
                            </asp:GridView>
                        </div>
                    </section>

                    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                        ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                        SelectCommand="PGCCell_Abs_Pendency_AllDept_Details_Qry" SelectCommandType="StoredProcedure">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="HScode" DefaultValue="0" Name="Scode" PropertyName="Value" Type="String" />
                            <asp:ControlParameter ControlID="HDcode" DefaultValue="" Name="Dcode" PropertyName="Value" Type="String" />
                            <asp:ControlParameter ControlID="Hyr" DefaultValue="0" Name="yr" PropertyName="Value" Type="String" />
                            <asp:ControlParameter ControlID="Hdeptcode" DefaultValue="0" Name="deptcode" PropertyName="Value" Type="Int16" />
                            <asp:ControlParameter ControlID="Hofficecode" DefaultValue="0" Name="officecode" PropertyName="Value" Type="Int16" />
                            <asp:ControlParameter ControlID="hcat" DefaultValue="0" Name="cat" PropertyName="Value" Type="Int16" />
                            <asp:ControlParameter ControlID="HTalukcode" DefaultValue="0" Name="Talukcode" PropertyName="Value" Type="String" />
                        </SelectParameters>
                    </asp:SqlDataSource>

                    <asp:HiddenField ID="HScode" runat="server" />
                    <asp:HiddenField ID="HDcode" runat="server" />
                    <asp:HiddenField ID="Hdeptcode" runat="server" />
                    <asp:HiddenField ID="Hofficecode" runat="server" />
                    <asp:HiddenField ID="hcat" runat="server" />
                    <asp:HiddenField ID="Hyr" runat="server" />
                    <asp:HiddenField ID="HTalukcode" runat="server" />
                </asp:Panel>
            </div>
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="Link_Print" />
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>