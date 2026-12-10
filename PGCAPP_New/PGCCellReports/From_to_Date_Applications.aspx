<%@ Page Title="PGC Cell Applications Between Dates" Language="C#" MasterPageFile="~/PGC/PGCSite.Master" AutoEventWireup="true" CodePage="65001" CodeBehind="From_to_Date_Applications.aspx.cs" Inherits="PGCAPP_New.PGCCellReports.From_to_Date_Applications" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <meta charset="utf-8" />
    <style>
        .date-applications-page {
            max-width: 1700px;
            margin: 0 auto;
            padding: 24px 18px 40px;
            color: #352a24;
        }

        .applications-heading {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 16px;
            margin-bottom: 22px;
        }

        .applications-heading-main {
            display: flex;
            align-items: center;
            gap: 14px;
            min-width: 0;
        }

        .applications-heading-mark {
            display: flex;
            align-items: center;
            justify-content: center;
            flex: 0 0 48px;
            width: 48px;
            height: 48px;
            border-radius: 12px;
            background: #f7eee8;
            color: #762b00;
            font-size: 25px;
            font-weight: 700;
        }

        .applications-eyebrow {
            margin-bottom: 4px;
            color: #9a6546;
            font-size: 10px;
            font-weight: 750;
            letter-spacing: .12em;
            text-transform: uppercase;
        }

        .applications-heading h1 {
            margin: 0;
            color: #531f00;
            font-size: 24px;
            font-weight: 750;
            line-height: 1.25;
        }

        .applications-heading p {
            margin: 5px 0 0;
            color: #786b62;
            font-size: 13px;
        }

        .applications-heading-meta {
            padding: 9px 13px;
            border: 1px solid #eee4dd;
            border-radius: 9px;
            background: #fff;
            color: #786b62;
            font-size: 12px;
        }

        .applications-heading-meta strong {
            color: #531f00;
            font-weight: 700;
        }

        .applications-card {
            min-width: 0;
            padding: 22px;
            border: 1px solid #eee4dd;
            border-radius: 13px;
            background: #fff;
            box-shadow: 0 2px 9px rgba(61,35,20,.045);
        }

        .applications-filter-card {
            margin-bottom: 22px;
        }

        .applications-card-heading {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 10px;
            margin-bottom: 19px;
        }

        .applications-card-heading h2 {
            margin: 0;
            color: #531f00;
            font-size: 17px;
            font-weight: 750;
        }

        .applications-card-heading p {
            margin: 5px 0 0;
            color: #81736a;
            font-size: 12px;
        }

        .applications-required-note {
            color: #8a817b;
            font-size: 11px;
        }

        .applications-required-mark {
            margin-left: 3px;
            color: #b42318;
            font-weight: 750;
        }

        .applications-filter-grid {
            display: grid;
            grid-template-columns: repeat(14, minmax(0, 1fr));
            gap: 17px 15px;
        }

        .applications-field {
            min-width: 0;
            grid-column: span 2;
        }

        .applications-field-label {
            display: block;
            margin-bottom: 7px;
            color: #40332c;
            font-size: 12px;
            font-weight: 700;
        }

        .applications-page .form-control {
            width: 100%;
            min-width: 0;
            height: 41px;
            border: 1px solid #dfd4cd;
            border-radius: 8px;
            padding: 7px 11px;
            background-color: #fff;
            color: #352a24;
            font-size: 13px;
            box-shadow: none;
        }

        .applications-page .form-control:focus {
            border-color: #a65b31;
            outline: 0;
            box-shadow: 0 0 0 .2rem rgba(118,43,0,.11);
        }

        .applications-page .form-control:disabled,
        .applications-page .form-control[readonly] {
            background-color: #f7f3f0;
            color: #62564f;
            opacity: 1;
        }

        .applications-date-wrap {
            position: relative;
        }

        .applications-date-wrap .form-control {
            padding-right: 38px;
            cursor: pointer;
        }

        .applications-date-icon {
            position: absolute;
            top: 50%;
            right: 12px;
            color: #946344;
            font-size: 15px;
            line-height: 1;
            pointer-events: none;
            transform: translateY(-50%);
        }

        .applications-status-list {
            display: flex;
            min-height: 41px;
            align-items: center;
            flex-wrap: wrap;
            gap: 7px 13px;
            padding: 4px 0;
        }

        .applications-status-list input {
            margin-right: 4px;
            accent-color: #762b00;
        }

        .applications-status-list label {
            margin: 0;
            color: #51443d;
            font-size: 12px;
            font-weight: 500;
            cursor: pointer;
        }

        .applications-filter-footer {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 14px;
            margin-top: 20px;
            padding-top: 17px;
            border-top: 1px solid #f0e8e2;
        }

        .applications-filter-note {
            display: flex;
            align-items: flex-start;
            gap: 8px;
            color: #786b62;
            font-size: 12px;
        }

        .applications-filter-note strong {
            color: #762b00;
        }

        .applications-filter-buttons {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 9px;
        }

        .applications-page .btn-applications-primary,
        .applications-page .btn-applications-secondary {
            min-height: 40px;
            border-radius: 8px;
            padding: 9px 17px;
            font-size: 12px;
            font-weight: 700;
            transition: background-color .15s ease, border-color .15s ease, box-shadow .15s ease;
        }

        .applications-page .btn-applications-primary {
            border: 1px solid #762b00;
            background: #762b00;
            color: #fff;
        }

        .applications-page .btn-applications-primary:hover,
        .applications-page .btn-applications-primary:focus {
            border-color: #531f00;
            background: #531f00;
            color: #fff;
            box-shadow: 0 0 0 .2rem rgba(118,43,0,.12);
        }

        .applications-page .btn-applications-secondary {
            border: 1px solid #d8c7ba;
            background: #fff;
            color: #65351b;
        }

        .applications-page .btn-applications-secondary:hover,
        .applications-page .btn-applications-secondary:focus {
            border-color: #a65b31;
            background: #fbf6f2;
            color: #531f00;
        }

        .applications-page .btn-applications-secondary:disabled {
            border-color: #e7dfd9;
            background: #f5f2ef;
            color: #a39a94;
            cursor: not-allowed;
            opacity: 1;
        }

        .applications-results-heading {
            display: flex;
            align-items: flex-end;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 9px;
            margin-bottom: 16px;
        }

        .applications-results-heading h2 {
            margin: 0;
            color: #531f00;
            font-size: 17px;
            font-weight: 750;
        }

        .applications-results-heading p {
            margin: 5px 0 0;
            color: #81736a;
            font-size: 12px;
        }

        .applications-results-hint {
            color: #8a817b;
            font-size: 11px;
        }

        .applications-table-wrap {
            width: 100%;
            overflow-x: auto;
            border: 1px solid #eee4dd;
            border-radius: 9px;
            -webkit-overflow-scrolling: touch;
        }

        .applications-grid {
            width: 100%;
            min-width: 1120px;
            margin: 0;
            border-collapse: separate;
            border-spacing: 0;
            color: #42362f;
            font-size: 12px;
        }

        .applications-grid th {
            padding: 12px 11px;
            border: 0;
            border-bottom: 1px solid #612300;
            background: #762b00;
            color: #fff;
            font-size: 11px;
            font-weight: 700;
            text-align: left;
            white-space: nowrap;
        }

        .applications-grid td {
            padding: 11px;
            border: 0;
            border-bottom: 1px solid #f0eae5;
            color: #42362f;
            vertical-align: top;
            white-space: nowrap;
        }

        .applications-grid tr:nth-child(even) td {
            background: #fcf8f5;
        }

        .applications-grid tr:hover td {
            background: #f8eee7;
        }

        .applications-grid td:nth-child(5) {
            min-width: 260px;
            max-width: 420px;
            white-space: normal;
            overflow-wrap: anywhere;
        }

        .applications-grid tr:last-child td {
            border-bottom: 0;
        }

        .applications-grid-empty td {
            padding: 26px 16px;
            background: #fcf8f5 !important;
            color: #786b62;
            text-align: center;
            white-space: normal;
        }

        .applications-progress-overlay {
            position: fixed;
            z-index: 2000;
            inset: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 16px;
            background: rgba(45,31,23,.28);
        }

        .applications-progress-card {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 16px 20px;
            border: 1px solid #eee4dd;
            border-radius: 12px;
            background: #fff;
            color: #531f00;
            box-shadow: 0 12px 36px rgba(40,24,14,.16);
            font-size: 13px;
            font-weight: 700;
        }

        .applications-progress-card img {
            width: 34px;
            height: 34px;
        }

        @media (max-width: 1199px) {
            .applications-filter-grid {
                grid-template-columns: repeat(3, minmax(0, 1fr));
            }

            .applications-field {
                grid-column: span 1;
            }
        }

        @media (max-width: 767px) {
            .date-applications-page {
                padding: 15px 10px 25px;
            }

            .applications-heading {
                margin-bottom: 16px;
            }

            .applications-heading h1 {
                font-size: 20px;
            }

            .applications-heading-mark {
                flex-basis: 42px;
                width: 42px;
                height: 42px;
                font-size: 22px;
            }

            .applications-card {
                padding: 15px;
                border-radius: 10px;
            }

            .applications-filter-grid {
                gap: 14px;
            }

            .applications-filter-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }

            .applications-field {
                grid-column: span 1;
            }

            .applications-filter-footer {
                align-items: stretch;
            }

            .applications-filter-buttons {
                width: 100%;
            }

            .applications-filter-buttons input {
                flex: 1 1 145px;
            }
        }

        @media (max-width: 480px) {
            .applications-filter-grid {
                grid-template-columns: 1fr;
            }

            .applications-field {
                grid-column: span 1;
            }

            .applications-heading-meta {
                width: 100%;
            }

            .applications-results-heading {
                align-items: flex-start;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" ScriptMode="Release" />

    <asp:UpdateProgress ID="updProgress" AssociatedUpdatePanelID="UpdatePanel1" runat="server">
        <ProgressTemplate>
            <div class="applications-progress-overlay">
                <div class="applications-progress-card">
                    <img alt="" src="../Imgs/waiting.gif" />
                    <span>Preparing application details...</span>
                </div>
            </div>
        </ProgressTemplate>
    </asp:UpdateProgress>

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <div class="container-fluid date-applications-page applications-page">
                <asp:Panel ID="Panel1" runat="server">
                    <div class="applications-heading">
                        <div class="applications-heading-main">
                            <div class="applications-heading-mark" aria-hidden="true">&#128197;</div>
                            <div>
                                <div class="applications-eyebrow">Application report</div>
                                <h1>Applications Between Dates</h1>
                                <p>View grievance applications received during a selected period.</p>
                            </div>
                        </div>
                        <div class="applications-heading-meta">
                            <strong>Report scope</strong> &nbsp; Entire district (PGC Cell)
                        </div>
                    </div>

                    <section class="applications-card applications-filter-card" aria-labelledby="applicationsFilterHeading">
                        <div class="applications-card-heading">
                            <div>
                                <h2 id="applicationsFilterHeading">Report filters</h2>
                                <p>Results are restricted to the district associated with your login. Select All Taluks to include every taluk in the district.</p>
                            </div>
                            <div class="applications-required-note">
                                <span class="applications-required-mark">*</span> Required fields
                            </div>
                        </div>

                        <asp:HiddenField ID="hidCSRF" runat="server" />

                        <div class="applications-filter-grid">
                            <div class="applications-field">
                                <asp:Label ID="Label2" runat="server" CssClass="applications-field-label" AssociatedControlID="DDL_State" Text="State / &#xCB0;&#xCBE;&#xC9C;&#xCCD;&#xCAF;" />
                                <span class="applications-required-mark">*</span>
                                <asp:DropDownList ID="DDL_State" CssClass="form-control" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="State_name_Eng" DataValueField="State_code" ValidationGroup="VGroup3" Enabled="False" />
                                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="State_Combo_Qry" SelectCommandType="StoredProcedure" />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="DDL_State" Display="None" ErrorMessage="Select State" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3" />
                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator4_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator4_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator4" />
                            </div>

                            <div class="applications-field">
                                <asp:Label ID="Label3" runat="server" CssClass="applications-field-label" AssociatedControlID="DDL_District" Text="District / &#xC9C;&#xCBF;&#xCB2;&#xCCD;&#xCB2;&#xCC6;" />
                                <span class="applications-required-mark">*</span>
                                <asp:DropDownList ID="DDL_District" CssClass="form-control" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource2" DataTextField="district_name_Eng" DataValueField="district_code" ValidationGroup="VGroup3" Enabled="False" />
                                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="District_Combo_Qry" SelectCommandType="StoredProcedure">
                                    <SelectParameters>
                                        <asp:ControlParameter ControlID="DDL_State" DefaultValue="0" Name="Scode" PropertyName="SelectedValue" Type="String" />
                                    </SelectParameters>
                                </asp:SqlDataSource>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="DDL_District" Display="None" ErrorMessage="Select District" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3" />
                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator5_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator5_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator5" />
                            </div>

                            <div class="applications-field">
                                <asp:Label ID="Label17" runat="server" CssClass="applications-field-label" AssociatedControlID="DDL_Taluk" Text="Taluk / &#xCA4;&#xCBE;&#xCB2;&#xCCD;&#xCB2;&#xCC2;&#xC95;&#xCC1;" />
                                <asp:DropDownList ID="DDL_Taluk" CssClass="form-control" runat="server"
                                    DataSourceID="SqlDataSource5" DataTextField="taluk_name_eng" DataValueField="taluk_code"
                                    OnDataBound="DDL_Taluk_DataBound" />
                                <asp:SqlDataSource ID="SqlDataSource5" runat="server"
                                    ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                    SelectCommand="Taluk_Combo_Qry" SelectCommandType="StoredProcedure">
                                    <SelectParameters>
                                        <asp:SessionParameter Name="Scode" SessionField="Statecode" Type="String" />
                                        <asp:SessionParameter Name="dcode" SessionField="Distcode" Type="String" />
                                    </SelectParameters>
                                </asp:SqlDataSource>
                            </div>

                            <div class="applications-field">
                                <asp:Label ID="Label16" runat="server" CssClass="applications-field-label" AssociatedControlID="fdate" Text="From date" />
                                <span class="applications-required-mark">*</span>
                                <div class="applications-date-wrap">
                                    <asp:TextBox ID="fdate" CssClass="form-control" runat="server" MaxLength="10" ValidationGroup="VGroup3" />
                                    <span class="applications-date-icon" aria-hidden="true">&#128197;</span>
                                </div>
                                <ajaxToolkit:CalendarExtender ID="fdate_CalendarExtender" runat="server" BehaviorID="fdate_CalendarExtender" Format="dd/MM/yyyy" TargetControlID="fdate" />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="fdate" Display="None" ErrorMessage="Select From Date" ValidationGroup="VGroup3" ForeColor="Red" />
                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator1_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator1_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator1" />
                            </div>

                            <div class="applications-field">
                                <asp:Label ID="Label4" runat="server" CssClass="applications-field-label" AssociatedControlID="tdate" Text="To date" />
                                <span class="applications-required-mark">*</span>
                                <div class="applications-date-wrap">
                                    <asp:TextBox ID="tdate" CssClass="form-control" runat="server" MaxLength="10" ValidationGroup="VGroup3" />
                                    <span class="applications-date-icon" aria-hidden="true">&#128197;</span>
                                </div>
                                <ajaxToolkit:CalendarExtender ID="tdate_CalendarExtender" runat="server" BehaviorID="tdate_CalendarExtender" Format="dd/MM/yyyy" TargetControlID="tdate" />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="tdate" Display="None" ErrorMessage="Select To Date" ValidationGroup="VGroup3" ForeColor="Red" />
                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator2_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator2_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator2" />
                            </div>

                            <div class="applications-field">
                                <asp:Label ID="Label5" runat="server" CssClass="applications-field-label" AssociatedControlID="DDL_Category" Text="Category" />
                                <asp:DropDownList ID="DDL_Category" CssClass="form-control" runat="server" DataSourceID="SqlDataSource3" DataTextField="Category_name_eng" DataValueField="Category_code" />
                                <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Category_Combo_Qry" SelectCommandType="StoredProcedure" />
                            </div>

                            <div class="applications-field">
                                <asp:Label ID="Label6" runat="server" CssClass="applications-field-label" AssociatedControlID="rbl_status" Text="Application status" />
                                <asp:RadioButtonList ID="rbl_status" runat="server" CssClass="applications-status-list" RepeatDirection="Horizontal" RepeatLayout="Flow" ValidationGroup="VGroup3">
                                    <asp:ListItem Value="P" Selected="True">Pending</asp:ListItem>
                                    <asp:ListItem Value="C">Closed</asp:ListItem>
                                    <asp:ListItem Value="B">Both</asp:ListItem>
                                </asp:RadioButtonList>
                            </div>
                        </div>

                        <div class="applications-filter-footer">
                            <div class="applications-filter-note">
                                <span aria-hidden="true">&#9432;</span>
                                <span><strong>Select Category</strong> means all categories.</span>
                            </div>
                            <div class="applications-filter-buttons">
                                <asp:Button ID="Cmd_Show" CssClass="btn-applications-primary" runat="server" Text="Show applications" ValidationGroup="VGroup3" OnClick="Cmd_Show_Click" />
                                <asp:Button ID="Cmd_Excel" CssClass="btn-applications-secondary" runat="server" Text="Export to Excel" ValidationGroup="VGroup3" OnClick="Cmd_Excel_Click" />
                            </div>
                        </div>
                    </section>

                    <section class="applications-card" aria-labelledby="applicationsResultsHeading">
                        <div class="applications-results-heading">
                            <div>
                                <h2 id="applicationsResultsHeading">Application details</h2>
                                <p>Records matching the selected date range and filters.</p>
                            </div>
                            <div class="applications-results-hint">Scroll horizontally to view all columns.</div>
                        </div>

                        <div class="applications-table-wrap">
                            <asp:GridView ID="GridView1" runat="server" CellPadding="0" DataSourceID="SqlDataSource4"
                                CssClass="applications-grid" GridLines="None" AutoGenerateColumns="False"
                                DataKeyNames="PGC NO" UseAccessibleHeader="true" ShowHeaderWhenEmpty="true"
                                EmptyDataText="Choose your filters and select Show applications to display records.">
                                <HeaderStyle CssClass="applications-grid-header" />
                                <RowStyle CssClass="applications-grid-row" />
                                <AlternatingRowStyle CssClass="applications-grid-alternate" />
                                <EmptyDataRowStyle CssClass="applications-grid-empty" />
                                <Columns>
                                    <asp:BoundField DataField="Taluk Name" HeaderText="Taluk Name" SortExpression="Taluk Name">
                                        <HeaderStyle HorizontalAlign="Left" />
                                        <ItemStyle HorizontalAlign="Left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="PGC NO" HeaderText="PGC No." ReadOnly="True" SortExpression="PGC NO" />
                                    <asp:BoundField DataField="PGC Name" HeaderText="Applicant Name" SortExpression="PGC Name">
                                        <HeaderStyle HorizontalAlign="Left" />
                                        <ItemStyle HorizontalAlign="Left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="PGC Date" HeaderText="Received Date" ReadOnly="True" SortExpression="PGC Date" />
                                    <asp:BoundField DataField="Subject" HeaderText="Subject" SortExpression="Subject">
                                        <HeaderStyle HorizontalAlign="Left" Width="320px" />
                                        <ItemStyle HorizontalAlign="Left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="Office Name" HeaderText="Office" SortExpression="Office Name">
                                        <HeaderStyle HorizontalAlign="Left" />
                                        <ItemStyle HorizontalAlign="Left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="Category" HeaderText="Category" SortExpression="Category">
                                        <HeaderStyle HorizontalAlign="Left" />
                                        <ItemStyle HorizontalAlign="Left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="PGC Status" HeaderText="Status" SortExpression="PGC Status">
                                        <HeaderStyle HorizontalAlign="Left" />
                                        <ItemStyle HorizontalAlign="Left" />
                                    </asp:BoundField>
                                    <asp:BoundField DataField="Closed Date" HeaderText="Closed Date" ReadOnly="True" SortExpression="Closed Date" />
                                </Columns>
                            </asp:GridView>

                            <asp:SqlDataSource ID="SqlDataSource4" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                SelectCommand="PGCCell_From_To_Date_Applications_Grid" SelectCommandType="StoredProcedure">
                                <SelectParameters>
                                    <asp:SessionParameter Name="Scode" SessionField="Statecode" Type="String" />
                                    <asp:SessionParameter Name="Dcode" SessionField="Distcode" Type="String" />
                                    <asp:ControlParameter ControlID="fdate" Type="String" DefaultValue="0" Name="fdate" />
                                    <asp:ControlParameter ControlID="tdate" Type="String" DefaultValue="0" Name="tdate" />
                                    <asp:ControlParameter ControlID="DDL_Category" DefaultValue="0" Name="cat" Type="Int16" />
                                    <asp:ControlParameter ControlID="rbl_status" DefaultValue="P" Name="pstatus" PropertyName="SelectedValue" Type="String" />
                                    <asp:ControlParameter ControlID="DDL_Taluk" DefaultValue="0" Name="Talukcode" PropertyName="SelectedValue" Type="String" />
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
