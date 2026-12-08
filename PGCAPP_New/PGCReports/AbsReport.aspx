<%@ Page Title="" Language="C#" MasterPageFile="~/PGC/PGCSite.Master" AutoEventWireup="true" CodeBehind="AbsReport.aspx.cs" Inherits="PGCAPP_New.PGCReports.AbsReport" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>
<%@ Register assembly="Microsoft.ReportViewer.WebForms, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a" namespace="Microsoft.Reporting.WebForms" tagprefix="rsweb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>
        .abstract-report-page { max-width: 1700px; margin: 0 auto; padding: 1.5rem 1rem 2.5rem; }
        .abstract-report-heading { margin-bottom: 1.25rem; }
        .abstract-report-heading h1 { margin: 0 0 .35rem; color: #531f00; font-size: 1.55rem; font-weight: 700; letter-spacing: -.025em; }
        .abstract-report-heading p { margin: 0; color: #786b62; font-size: .92rem; }
        .abstract-report-card { overflow: hidden; border: 1px solid #eee4dd; border-radius: 16px; background: #ffffff; box-shadow: 0 5px 20px rgba(61,35,20,.06); }
        .abstract-report-card-header { padding: 1rem 1.25rem; border-bottom: 1px solid #eee4dd; background: #fcf8f5; }
        .abstract-report-card-header h2 { margin: 0; color: #531f00; font-size: 1rem; font-weight: 700; }
        .abstract-report-card-header p { margin: .25rem 0 0; color: #81736a; font-size: .82rem; }
        .abstract-report-filter-body { padding: 1.25rem; }
        .abstract-report-page .form-label { display: block; margin-bottom: .45rem; color: #40332c; font-size: .88rem; font-weight: 650; }
        .abstract-report-page .form-select { min-height: 42px; border: 1px solid #dfd4cd; border-radius: 9px; color: #352a24; background-color: #ffffff; box-shadow: none; }
        .abstract-report-page .form-select:focus { border-color: #a65b31; box-shadow: 0 0 0 .2rem rgba(118,43,0,.12); }
        .abstract-report-page .form-select:disabled { color: #62564f; background-color: #f7f3f0; opacity: 1; }
        .report-period-options { display: flex; min-height: 42px; align-items: center; flex-wrap: wrap; gap: .35rem .8rem; padding: .35rem 0; }
        .report-period-options input { margin-right: .3rem; accent-color: #762b00; }
        .report-period-options label { margin: 0 .4rem 0 .05rem; color: #40332c; font-size: .88rem; font-weight: 500; }
        .report-required-mark { margin-left: .15rem; color: #b42318; font-weight: 700; }
        .abstract-report-page .btn-generate-report { width: 100%; min-height: 42px; border: 1px solid #762b00; border-radius: 9px; color: #ffffff; background: #762b00; font-weight: 650; }
        .abstract-report-page .btn-generate-report:hover, .abstract-report-page .btn-generate-report:focus { border-color: #531f00; color: #ffffff; background: #531f00; }
        .abstract-report-output { margin-top: 1.25rem; }
        .abstract-report-output-body { padding: 1rem; background: #ffffff; }
        .report-viewer-scroll { width: 100%; max-width: 100%; min-height: 2rem; overflow-x: auto; overflow-y: hidden; }
        .abstract-report-note { display: flex; align-items: flex-start; gap: .55rem; margin-top: .85rem; color: #786b62; font-size: .82rem; }
        .abstract-report-note strong { color: #531f00; }
        .report-progress-overlay { position: fixed; z-index: 2000; inset: 0; display: flex; align-items: center; justify-content: center; padding: 1rem; background: rgba(45,31,23,.28); }
        .report-progress-card { display: flex; align-items: center; gap: .8rem; padding: 1rem 1.25rem; border: 1px solid #eee4dd; border-radius: 12px; color: #531f00; background: #ffffff; box-shadow: 0 12px 36px rgba(40,24,14,.16); font-weight: 600; }
        .report-progress-card img { width: 34px; height: 34px; }
        @media (max-width: 767.98px) {
            .abstract-report-page { padding: 1rem .65rem 1.5rem; }
            .abstract-report-heading h1 { font-size: 1.3rem; }
            .abstract-report-filter-body, .abstract-report-output-body { padding: .85rem; }
            .abstract-report-output-body { overflow-x: auto; }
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
                    <span>Generating report...</span>
                </div>
            </div>
        </ProgressTemplate>
    </asp:UpdateProgress>

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <div class="container-fluid abstract-report-page">
                <div class="row g-3 align-items-end">
                    <div class="col-12">
                        <asp:Panel ID="Panel1" runat="server">
                            <div class="abstract-report-heading">
                                <h1>Pendency Abstract Report</h1>
                                <p>View the district-wise grievance summary for all years or for a selected year.</p>
                            </div>
                            <div class="card abstract-report-card">
                                <div class="abstract-report-card-header">
                                    <h2>Report filters</h2>
                                    <p>State and district are based on your current login.</p>
                                    <asp:HiddenField ID="hidCSRF" runat="server" />
                                </div>
                                <div class="card-body abstract-report-filter-body">
                                    <div class="row">
                                        <div class="col-12 col-md-6 col-xl-2">
                                            <asp:Label ID="Label2" runat="server" Text="State/ ರಾಜ್ಯ:"></asp:Label>
                                            <span class="report-required-mark">*</span>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_State" CssClass="form-select" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="State_name_Eng" DataValueField="State_code" ValidationGroup="VGroup3" Enabled="False"></asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="State_Combo_Qry" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="DDL_State" Display="None" ErrorMessage="Select State" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator4_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator4_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator4">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>

                                        <div class="col-12 col-md-6 col-xl-2">
                                            <asp:Label ID="Label3" runat="server" CssClass="form-label" AssociatedControlID="DDL_District" Text="District / ಜಿಲ್ಲೆ"></asp:Label>
                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_District" CssClass="form-select" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource2" DataTextField="district_name_Eng" DataValueField="district_code" ValidationGroup="VGroup3" Enabled="False"></asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="District_Combo_Qry" SelectCommandType="StoredProcedure">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="DDL_State" DefaultValue="0" Name="Scode" PropertyName="SelectedValue" Type="String" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="DDL_District" Display="None" ErrorMessage="Select District" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator5_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator5_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator5">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                        <div class="col-12 col-md-6 col-xl-3">
                                            <asp:Label ID="Label16" runat="server" CssClass="form-label" AssociatedControlID="RBL_All" Text="Report period"></asp:Label>
                                           
                                            <div class="form-group">
                                                <asp:RadioButtonList ID="RBL_All" runat="server" CssClass="report-period-options"
                                                    AutoPostBack="True" OnSelectedIndexChanged="RBL_All_SelectedIndexChanged" RepeatDirection="Horizontal" RepeatLayout="Flow" ValidationGroup="VGroup3">
                                                    <asp:ListItem Value="Y" >All Years</asp:ListItem>
                                                    <asp:ListItem Value="N">Selected Years</asp:ListItem>
                                                </asp:RadioButtonList>

                                            </div>
                                        </div>

                                        <div class="col-12 col-md-6 col-xl-2">
                                            <asp:Label ID="Label4" runat="server" CssClass="form-label" AssociatedControlID="DDL_Year" Text="Year"></asp:Label>
                                            <div class="form-group">
                                                <asp:DropDownList ID="DDL_Year" CssClass="form-select" runat="server" DataSourceID="SqlDataSource3" DataTextField="Year_name" DataValueField="year_code"></asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Year_Combo_Qry" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                            </div>
                                        </div>
                                        <div class="col-12 col-md-6 col-xl-3">
                                            <asp:Label ID="Label1" runat="server" Text="" Visible="false"></asp:Label>
                                            <div class="form-group">
                                                <asp:Button ID="Cmd_Show" CssClass="btn btn-generate-report" runat="server" Text="Generate Report" ValidationGroup="VGroup3" OnClick="Cmd_Show_Click" />
                                            </div>
                                        </div>
                                    </div>
                                    <div class="abstract-report-note">
                                        <span aria-hidden="true">ⓘ</span>
                                        <span>Choose <strong>All Years</strong> to include the complete period, or select <strong>Selected Years</strong> and choose a year before generating the report.</span>
                                    </div>
                                </div>
                            </div>

                            <div class="card abstract-report-card abstract-report-output">
                                <div class="abstract-report-card-header">
                                    <h2>Report output</h2>
                                    <p>Use the report viewer toolbar to print or export the generated report.</p>
                                </div>
                                <div class="abstract-report-output-body">
                                    <div class="report-viewer-scroll">
                                        <rsweb:ReportViewer ID="ReportViewer1" runat="server" Visible="false">
                                        </rsweb:ReportViewer>
                                    </div>
                                </div>
                            </div>
                        </asp:Panel>
                    </div>
                </div>
            </div>

        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="Cmd_Show" />
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>
