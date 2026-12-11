<%@ Page Title="Scheme and Issue Wise Report - Details" Language="C#" MasterPageFile="~/PGCOfficers/OfficerSite.Master" AutoEventWireup="true" CodeBehind="SchemeIssueWise_Details.aspx.cs" Inherits="PGCAPP_New.PGCReports.SchemeIssueWise_Details" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .scheme-detail-page {
            max-width: 1700px;
            margin: 0 auto;
            padding: 25px 18px 42px;
            color: #352a24;
        }

        .scheme-detail-heading {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            gap: 18px;
            margin-bottom: 20px;
        }

        .scheme-detail-eyebrow {
            margin: 0 0 6px;
            color: #9a5935;
            font-size: 11px;
            font-weight: 800;
            letter-spacing: 1px;
            text-transform: uppercase;
        }

        .scheme-detail-heading h1 {
            margin: 0 0 7px;
            color: #531f00;
            font-size: 25px;
            font-weight: 750;
        }

        .scheme-detail-heading p {
            margin: 0;
            color: #83736a;
            font-size: 12px;
            line-height: 1.6;
        }

        .scheme-detail-back {
            display: inline-flex;
            min-height: 40px;
            align-items: center;
            justify-content: center;
            flex: 0 0 auto;
            padding: 9px 15px;
            border: 1px solid #e2d4ca;
            border-radius: 8px;
            background: #fff;
            color: #6a4734 !important;
            font-size: 12px;
            font-weight: 700;
            text-decoration: none !important;
        }

        .scheme-detail-back:hover,
        .scheme-detail-back:focus {
            border-color: #c79e84;
            background: #fbf5f0;
            color: #531f00 !important;
        }

        .scheme-detail-card {
            overflow: hidden;
            border: 1px solid #eadfd7;
            border-radius: 14px;
            background: #fff;
            box-shadow: 0 13px 35px rgba(83, 31, 0, .07);
        }

        .scheme-detail-card-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            padding: 17px 20px;
            border-bottom: 1px solid #eee3dc;
            background: #fbf5f0;
        }

        .scheme-detail-card-header h2 {
            margin: 0;
            color: #531f00;
            font-size: 15px;
            font-weight: 750;
        }

        .scheme-detail-total {
            color: #762b00;
            font-size: 13px;
            font-weight: 800;
            white-space: nowrap;
        }

        .scheme-detail-table-wrap {
            overflow-x: auto;
        }

        .scheme-detail-grid {
            width: 100%;
            min-width: 1250px;
            margin: 0;
            border-collapse: separate;
            border-spacing: 0;
            font-size: 12px;
        }

        .scheme-detail-grid th {
            padding: 13px 12px;
            border: 0;
            border-bottom: 1px solid #e9dcd2;
            background: #fff;
            color: #5b321d;
            font-weight: 750;
            text-align: left;
            white-space: nowrap;
        }

        .scheme-detail-grid td {
            max-width: 350px;
            padding: 12px;
            border: 0;
            border-bottom: 1px solid #f0e9e4;
            color: #51443d;
            vertical-align: top;
        }

        .scheme-detail-grid tr:last-child td {
            border-bottom: 0;
        }

        .scheme-detail-grid tr:hover td {
            background: #fffaf6;
        }

        .scheme-detail-pgcno {
            color: #762b00;
            font-weight: 800;
            white-space: nowrap;
        }

        .scheme-detail-subject {
            min-width: 230px;
            white-space: normal;
            line-height: 1.55;
        }

        .scheme-detail-empty {
            padding: 28px !important;
            color: #8b7b72 !important;
            text-align: center;
        }

        .scheme-detail-message {
            display: block;
            margin: 15px 0 0;
            color: #8a3b20;
            font-size: 12px;
            line-height: 1.6;
        }

        @media (max-width: 767px) {
            .scheme-detail-page {
                padding: 20px 12px 30px;
            }

            .scheme-detail-heading {
                flex-direction: column;
            }

            .scheme-detail-heading h1 {
                font-size: 22px;
            }

            .scheme-detail-card-header {
                align-items: flex-start;
                flex-direction: column;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="scheme-detail-page">
        <div class="scheme-detail-heading">
            <div>
                <p class="scheme-detail-eyebrow">Public Grievance System</p>
                <h1>Scheme and Issue Wise Report</h1>
                <p><asp:Literal ID="litSelection" runat="server" /></p>
                <p><asp:Literal ID="litLocationScope" runat="server" /></p>
            </div>
            <asp:HyperLink ID="lnkBack" runat="server" CssClass="scheme-detail-back"
                NavigateUrl="~/PGCReports/SchemeIssueWise_Rep.aspx">Back to Summary</asp:HyperLink>
        </div>

        <section class="scheme-detail-card" aria-labelledby="schemeDetailsHeading">
            <div class="scheme-detail-card-header">
                <h2 id="schemeDetailsHeading">Individual grievance records</h2>
                <asp:Label ID="lblTotalCount" runat="server" CssClass="scheme-detail-total" />
            </div>
            <div class="scheme-detail-table-wrap">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                    CssClass="scheme-detail-grid" GridLines="None"
                    EmptyDataText="No grievance records found for this Scheme and Issue.">
                    <Columns>
                        <asp:BoundField DataField="PGC_No" HeaderText="PGC No." HtmlEncode="True">
                            <ItemStyle CssClass="scheme-detail-pgcno" />
                        </asp:BoundField>
                        <asp:BoundField DataField="PGC_Date" HeaderText="Date" HtmlEncode="True" />
                        <asp:BoundField DataField="PGC_Name" HeaderText="Applicant" HtmlEncode="True" />
                        <asp:BoundField DataField="PSubject" HeaderText="Subject" HtmlEncode="True">
                            <ItemStyle CssClass="scheme-detail-subject" />
                        </asp:BoundField>
                        <asp:BoundField DataField="Taluk_Name" HeaderText="Taluka" HtmlEncode="True" />
                        <asp:BoundField DataField="Panchayat_Name" HeaderText="Gram Panchayat" HtmlEncode="True" />
                        <asp:BoundField DataField="Office_Name" HeaderText="Assigned Office" HtmlEncode="True" />
                        <asp:BoundField DataField="Status" HeaderText="Status" HtmlEncode="True" />
                    </Columns>
                    <EmptyDataRowStyle CssClass="scheme-detail-empty" />
                </asp:GridView>
            </div>
        </section>

        <asp:Label ID="lblMessage" runat="server" CssClass="scheme-detail-message" />
    </div>
</asp:Content>
