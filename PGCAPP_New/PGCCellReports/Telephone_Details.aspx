<%@ Page Title="Officer Telephone List" Language="C#" CodePage="65001" MasterPageFile="~/PGC/PGCSite.Master" AutoEventWireup="true" CodeBehind="Telephone_Details.aspx.cs" Inherits="PGCAPP_New.PGCCellReports.Telephone_Details" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <meta charset="utf-8" />
    <style>
        .telephone-report-page {
            max-width: 1440px;
            margin: 0 auto;
            padding: 1.5rem 1rem 2.5rem;
        }

        .telephone-report-heading {
            margin-bottom: 1.25rem;
        }

        .telephone-report-heading h1 {
            margin: 0 0 .35rem;
            color: #18324b;
            font-size: clamp(1.45rem, 2.5vw, 2rem);
            font-weight: 700;
        }

        .telephone-report-heading p {
            margin: 0;
            color: #64748b;
        }

        .telephone-report-card {
            overflow: hidden;
            margin-bottom: 1.25rem;
            border: 1px solid #e2e8f0;
            border-radius: .85rem;
            background: #fff;
            box-shadow: 0 4px 18px rgba(15, 23, 42, .045);
        }

        .telephone-report-card-header {
            padding: 1rem 1.25rem;
            border-bottom: 1px solid #e8edf3;
            background: #f8fafc;
        }

        .telephone-report-card-header h2 {
            margin: 0;
            color: #243b53;
            font-size: 1.05rem;
            font-weight: 700;
        }

        .telephone-report-card-body {
            padding: 1.25rem;
        }

        .telephone-filter-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(210px, 1fr));
            gap: 1rem;
            align-items: end;
        }

        .telephone-field label {
            display: block;
            margin-bottom: .45rem;
            color: #334155;
            font-size: .9rem;
            font-weight: 600;
        }

        .telephone-filter-actions {
            display: flex;
            flex-wrap: wrap;
            gap: .65rem;
            margin-top: 1.25rem;
        }

        .telephone-report-primary {
            min-width: 125px;
            font-weight: 600;
        }

        .telephone-report-secondary {
            min-width: 150px;
            font-weight: 600;
        }

        .telephone-results-meta {
            color: #64748b;
            font-size: .9rem;
        }

        .telephone-table-wrap {
            overflow-x: auto;
        }

        .telephone-grid {
            min-width: 780px;
            margin: 0;
            color: #334155;
            vertical-align: middle;
        }

        .telephone-grid thead th {
            padding: .85rem .9rem;
            border-bottom: 0;
            background: #edf3f8;
            color: #243b53;
            font-size: .82rem;
            font-weight: 700;
            white-space: nowrap;
        }

        .telephone-grid tbody td {
            padding: .8rem .9rem;
            border-color: #edf1f5;
            font-size: .9rem;
        }

        .telephone-grid tbody tr:hover {
            background: #f8fbff;
        }

        .telephone-grid-empty {
            padding: 1.5rem !important;
            color: #64748b;
            text-align: center;
        }

        @media (max-width: 575.98px) {
            .telephone-report-page {
                padding: 1rem .65rem 1.5rem;
            }

            .telephone-report-card-body {
                padding: 1rem;
            }

            .telephone-filter-actions .btn {
                width: 100%;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:Panel ID="Panel1" runat="server" CssClass="telephone-report-page">
        <asp:HiddenField ID="hidCSRF" runat="server" />

        <header class="telephone-report-heading">
            <h1>Officer Telephone List</h1>
            <p>View office-wise officer contact details across the district.</p>
        </header>

        <section class="telephone-report-card" aria-labelledby="telephoneFiltersHeading">
            <div class="telephone-report-card-header">
                <h2 id="telephoneFiltersHeading">Report filters</h2>
            </div>
            <div class="telephone-report-card-body">
                <div class="telephone-filter-grid">
                    <div class="telephone-field">
                        <asp:Label ID="Label2" runat="server" AssociatedControlID="DDL_State" Text="State" />
                        <asp:DropDownList ID="DDL_State" runat="server" CssClass="form-select"
                            DataSourceID="SqlDataSource1" DataTextField="State_name_Eng"
                            DataValueField="State_code" Enabled="False" />
                    </div>

                    <div class="telephone-field">
                        <asp:Label ID="Label3" runat="server" AssociatedControlID="DDL_District" Text="District" />
                        <asp:DropDownList ID="DDL_District" runat="server" CssClass="form-select"
                            DataSourceID="SqlDataSource2" DataTextField="district_name_Eng"
                            DataValueField="district_code" Enabled="False" />
                    </div>

                    <div class="telephone-field">
                        <asp:Label ID="Label4" runat="server" AssociatedControlID="DDL_Taluk" Text="Taluk" />
                        <asp:DropDownList ID="DDL_Taluk" runat="server" CssClass="form-select"
                            DataSourceID="SqlDataSource3" DataTextField="taluk_name_eng"
                            DataValueField="taluk_code" OnDataBound="DDL_Taluk_DataBound" />
                    </div>
                </div>

                <div class="telephone-filter-actions">
                    <asp:Button ID="Cmd_Show" runat="server" Text="Show telephone list"
                        CssClass="btn btn-primary telephone-report-primary" OnClick="Cmd_Show_Click" />
                    <asp:Button ID="Cmd_Excel" runat="server" Text="Export to Excel"
                        CssClass="btn btn-outline-secondary telephone-report-secondary"
                        OnClick="Cmd_Excel_Click" Enabled="False" />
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

                <asp:SqlDataSource ID="SqlDataSource3" runat="server"
                    ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                    SelectCommand="Taluk_Combo_Qry" SelectCommandType="StoredProcedure">
                    <SelectParameters>
                        <asp:SessionParameter Name="Scode" SessionField="Statecode" Type="String" />
                        <asp:SessionParameter Name="dcode" SessionField="Distcode" Type="String" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </div>
        </section>

        <section class="telephone-report-card" aria-labelledby="telephoneResultsHeading">
            <div class="telephone-report-card-header d-flex flex-wrap justify-content-between align-items-center gap-2">
                <h2 id="telephoneResultsHeading">Office-wise contact details</h2>
                <span class="telephone-results-meta">
                    <asp:Literal ID="litRecordCount" runat="server" Text="Run the report to view records." />
                </span>
            </div>
            <div class="telephone-table-wrap">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                    CssClass="table table-striped table-hover telephone-grid"
                    GridLines="None" ShowHeaderWhenEmpty="True" UseAccessibleHeader="True"
                    EmptyDataText="Select a taluk and click Show telephone list to display records.">
                    <HeaderStyle />
                    <EmptyDataRowStyle CssClass="telephone-grid-empty" />
                    <Columns>
                        <asp:BoundField DataField="dept_name_eng" HeaderText="Department"
                            HtmlEncode="True" />
                        <asp:BoundField DataField="office_name_eng" HeaderText="Office"
                            HtmlEncode="True" />
                        <asp:BoundField DataField="login_id" HeaderText="Login ID"
                            HtmlEncode="True" />
                        <asp:BoundField DataField="officer_name" HeaderText="Officer Name"
                            HtmlEncode="True" />
                        <asp:BoundField DataField="officer_mobile" HeaderText="Mobile Number"
                            HtmlEncode="True" />
                    </Columns>
                </asp:GridView>
            </div>
        </section>
    </asp:Panel>
</asp:Content>
