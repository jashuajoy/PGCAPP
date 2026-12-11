<%@ Page Title="Scheme and Issue Wise Report" Language="C#" MasterPageFile="~/PGCOfficers/OfficerSite.Master" AutoEventWireup="true" CodeBehind="SchemeIssueWise_Rep.aspx.cs" Inherits="PGCAPP_New.PGCReports.SchemeIssueWise_Rep" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .scheme-report-page {
            max-width: 1560px;
            margin: 0 auto;
            padding: 26px 18px 42px;
            color: #352a24;
        }

        .scheme-report-heading {
            margin: 0 0 22px;
        }

        .scheme-report-eyebrow {
            margin: 0 0 6px;
            color: #9a5935;
            font-size: 11px;
            font-weight: 800;
            letter-spacing: 1px;
            text-transform: uppercase;
        }

        .scheme-report-heading h1 {
            margin: 0 0 7px;
            color: #531f00;
            font-size: 27px;
            font-weight: 750;
            letter-spacing: -.4px;
        }

        .scheme-report-heading p {
            margin: 0;
            color: #83736a;
            font-size: 13px;
            line-height: 1.65;
        }

        .scheme-report-card {
            margin-bottom: 20px;
            padding: 22px;
            border: 1px solid #eadfd7;
            border-radius: 15px;
            background: #fff;
            box-shadow: 0 13px 35px rgba(83, 31, 0, .07);
        }

        .scheme-report-card-title {
            margin: 0 0 5px;
            color: #531f00;
            font-size: 16px;
            font-weight: 750;
        }

        .scheme-report-card-caption {
            margin: 0 0 20px;
            color: #8b7b72;
            font-size: 12px;
            line-height: 1.6;
        }

        .scheme-report-filters {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 16px;
        }

        .scheme-report-field {
            min-width: 0;
        }

        .scheme-report-label {
            display: block;
            margin-bottom: 7px;
            color: #54382a;
            font-size: 12px;
            font-weight: 700;
        }

        .scheme-report-page .form-control {
            width: 100%;
            min-height: 44px;
            padding: 9px 12px;
            border: 1px solid #e2d8d1;
            border-radius: 8px;
            background: #fdfbf9;
            color: #33251f;
            font-size: 13px;
            box-shadow: none;
        }

        .scheme-report-page .form-control:focus {
            border-color: #9a5935;
            background: #fff;
            outline: 0;
            box-shadow: 0 0 0 3px rgba(118, 43, 0, .12);
        }

        .scheme-report-page .form-control:disabled {
            background: #f3efec;
            color: #78685f;
            opacity: 1;
        }

        .scheme-report-scope {
            margin: 15px 0 0;
            padding: 10px 13px;
            border: 1px solid #eee2d9;
            border-radius: 8px;
            background: #fbf7f3;
            color: #725a4c;
            font-size: 12px;
            line-height: 1.6;
        }

        .scheme-report-actions {
            display: flex;
            justify-content: flex-end;
            margin-top: 19px;
        }

        .scheme-report-button {
            min-width: 145px;
            min-height: 44px;
            padding: 10px 20px;
            border: 1px solid #762b00 !important;
            border-radius: 8px !important;
            background: #762b00 !important;
            color: #fff !important;
            font-size: 13px !important;
            font-weight: 700 !important;
            box-shadow: 0 6px 14px rgba(118, 43, 0, .16);
        }

        .scheme-report-button:hover,
        .scheme-report-button:focus {
            border-color: #531f00 !important;
            background: #531f00 !important;
        }

        .scheme-report-message {
            display: block;
            margin: 14px 0 0;
            color: #8a3b20;
            font-size: 12px;
            line-height: 1.6;
        }

        .scheme-report-summary {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            margin-bottom: 15px;
            color: #725a4c;
            font-size: 12px;
        }

        .scheme-report-total {
            color: #531f00;
            font-size: 14px;
            font-weight: 800;
            white-space: nowrap;
        }

        .scheme-report-table-wrap {
            overflow-x: auto;
            border: 1px solid #eee3dc;
            border-radius: 10px;
        }

        .scheme-report-grid {
            width: 100%;
            min-width: 600px;
            margin: 0;
            border-collapse: separate;
            border-spacing: 0;
            font-size: 12px;
        }

        .scheme-report-grid th {
            padding: 13px 14px;
            border: 0;
            border-bottom: 1px solid #e9dcd2;
            background: #fbf4ee;
            color: #5b321d;
            font-weight: 750;
            text-align: left;
            white-space: nowrap;
        }

        .scheme-report-grid td {
            padding: 13px 14px;
            border: 0;
            border-bottom: 1px solid #f0e9e4;
            color: #51443d;
            vertical-align: middle;
        }

        .scheme-report-grid tr:last-child td {
            border-bottom: 0;
        }

        .scheme-report-grid tr:hover td {
            background: #fffaf6;
        }

        .scheme-report-count-link {
            display: inline-flex;
            min-width: 46px;
            align-items: center;
            justify-content: center;
            padding: 6px 10px;
            border: 1px solid #e8d3c4;
            border-radius: 7px;
            background: #fff7f1;
            color: #762b00 !important;
            font-weight: 800;
            text-decoration: none !important;
        }

        .scheme-report-count-link:hover,
        .scheme-report-count-link:focus {
            border-color: #c79e84;
            background: #fceee4;
            color: #531f00 !important;
            text-decoration: underline !important;
        }

        .scheme-report-empty {
            padding: 25px !important;
            color: #8b7b72 !important;
            text-align: center;
        }

        @media (max-width: 1050px) {
            .scheme-report-filters {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        @media (max-width: 767px) {
            .scheme-report-page {
                padding: 21px 13px 32px;
            }

            .scheme-report-heading h1 {
                font-size: 23px;
            }

            .scheme-report-card {
                padding: 17px;
            }

            .scheme-report-filters {
                grid-template-columns: 1fr;
                gap: 13px;
            }

            .scheme-report-actions {
                justify-content: stretch;
            }

            .scheme-report-button {
                width: 100%;
            }

            .scheme-report-summary {
                align-items: flex-start;
                flex-direction: column;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="scheme-report-page">
        <div class="scheme-report-heading">
            <p class="scheme-report-eyebrow">Public Grievance System</p>
            <h1>Scheme and Issue Wise Report</h1>
            <p>View grievance totals by scheme and related issue. Select a count to open the individual grievance records.</p>
        </div>

        <section class="scheme-report-card" aria-labelledby="schemeFilterHeading">
            <h2 id="schemeFilterHeading" class="scheme-report-card-title">Report filters</h2>
            <p class="scheme-report-card-caption">Choose a scheme and issue. Location filters are limited to the area permitted for your login.</p>

            <div class="scheme-report-filters">
                <asp:Panel ID="pnlTalukFilter" runat="server" CssClass="scheme-report-field" Visible="False">
                    <asp:Label ID="lblTaluk" runat="server" AssociatedControlID="DDL_Taluk" CssClass="scheme-report-label" Text="Taluka" />
                    <asp:DropDownList ID="DDL_Taluk" runat="server" CssClass="form-control"
                        AutoPostBack="True" OnSelectedIndexChanged="DDL_Taluk_SelectedIndexChanged" />
                </asp:Panel>

                <asp:Panel ID="pnlPanchayatFilter" runat="server" CssClass="scheme-report-field" Visible="False">
                    <asp:Label ID="lblPanchayat" runat="server" AssociatedControlID="DDL_Panchayat" CssClass="scheme-report-label" Text="Gram Panchayat" />
                    <asp:DropDownList ID="DDL_Panchayat" runat="server" CssClass="form-control" />
                </asp:Panel>

                <div class="scheme-report-field">
                    <asp:Label ID="lblScheme" runat="server" AssociatedControlID="DDL_Scheme" CssClass="scheme-report-label" Text="Scheme" />
                    <asp:DropDownList ID="DDL_Scheme" runat="server" CssClass="form-control"
                        AutoPostBack="True" OnSelectedIndexChanged="DDL_Scheme_SelectedIndexChanged" />
                </div>

                <div class="scheme-report-field">
                    <asp:Label ID="lblIssue" runat="server" AssociatedControlID="DDL_Issue" CssClass="scheme-report-label" Text="Issue" />
                    <asp:DropDownList ID="DDL_Issue" runat="server" CssClass="form-control" />
                </div>
            </div>

            <asp:Panel ID="pnlTpTalukScope" runat="server" CssClass="scheme-report-scope" Visible="False">
                <asp:Literal ID="litTpTalukScope" runat="server" />
            </asp:Panel>
            <asp:Panel ID="pnlPdoScope" runat="server" CssClass="scheme-report-scope" Visible="False">
                <asp:Literal ID="litPdoScope" runat="server" />
            </asp:Panel>
            <asp:Panel ID="pnlDistrictScope" runat="server" CssClass="scheme-report-scope" Visible="False">
                <asp:Literal ID="litDistrictScope" runat="server" />
            </asp:Panel>

            <asp:HiddenField ID="hidCSRF" runat="server" />
            <div class="scheme-report-actions">
                <asp:Button ID="cmdShow" runat="server" Text="Show Report"
                    CssClass="btn scheme-report-button" OnClick="cmdShow_Click" />
            </div>
            <asp:Label ID="lblMessage" runat="server" CssClass="scheme-report-message" EnableViewState="False" />
        </section>

        <section class="scheme-report-card" aria-labelledby="schemeResultsHeading">
            <h2 id="schemeResultsHeading" class="scheme-report-card-title">Aggregated grievance summary</h2>
            <p class="scheme-report-card-caption">Each row represents a Scheme and Issue combination. Click its grievance count to view the matching records.</p>

            <div class="scheme-report-summary">
                <asp:Label ID="lblResultCaption" runat="server" Text="Apply filters and select Show Report to load the summary." />
                <asp:Label ID="lblTotalCount" runat="server" CssClass="scheme-report-total" />
            </div>

            <div class="scheme-report-table-wrap">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                    CssClass="scheme-report-grid" GridLines="None"
                    EmptyDataText="No grievances found for the selected filters."
                    OnRowDataBound="GridView1_RowDataBound">
                    <Columns>
                        <asp:BoundField DataField="Scheme_Name" HeaderText="Scheme" HtmlEncode="True" />
                        <asp:BoundField DataField="Issue_Name" HeaderText="Issue" HtmlEncode="True" />
                        <asp:TemplateField HeaderText="Grievances (View Details)">
                            <ItemTemplate>
                                <asp:HyperLink ID="lnkGrievanceCount" runat="server"
                                    CssClass="scheme-report-count-link"
                                    Text='<%# Eval("GrievanceCount", "{0:N0}") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <EmptyDataRowStyle CssClass="scheme-report-empty" />
                </asp:GridView>
            </div>
        </section>
    </div>
</asp:Content>
