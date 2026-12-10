<%@ page title="" language="C#" masterpagefile="~/PGCMonitoring/MonitoringSite.Master" autoeventwireup="true" codebehind="PGCAction_Details.aspx.cs" inherits="PGCAPP_New.PGCMonitoring.PGCAction_Details" %>

<%@ register assembly="AjaxControlToolkit" namespace="AjaxControlToolkit" tagprefix="ajaxToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>
        .action-page-shell {
            max-width: 1680px;
            margin: 0 auto;
            padding-top: 1.5rem;
            padding-bottom: 2.5rem;
        }
        .action-page-card {
            overflow: hidden;
            border-radius: 18px;
            background: #ffffff;
        }
        .action-page-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 1rem;
            padding: 1.25rem 1.5rem;
            border: 0;
            color: #ffffff;
            background: linear-gradient(120deg, #762b00 0%, #531f00 100%);
        }
        .action-page-header h1 {
            color: #ffffff;
            font-size: 1.35rem;
            font-weight: 700;
            letter-spacing: -.02em;
        }
        .action-page-header p {
            margin: 0;
            color: rgba(255,255,255,.82);
            font-size: .9rem;
        }
        .action-page-header-tag {
            flex: 0 0 auto;
            padding: .45rem .8rem;
            border: 1px solid rgba(255,255,255,.28);
            border-radius: 999px;
            color: #ffffff;
            background: rgba(255,255,255,.12);
            font-size: .78rem;
            font-weight: 600;
        }
        .action-page-body {
            padding: 1.5rem;
            background: #ffffff;
        }
        .action-section-card {
            height: 100%;
            overflow: hidden;
            border: 1px solid #eee4dd !important;
            border-radius: 14px;
            background: #ffffff;
        }
        .action-section-header {
            padding: 1rem 1.15rem;
            border-bottom: 1px solid #eee4dd;
            background: #fcf8f5;
        }
        .action-section-header h2 {
            margin: 0;
            color: #531f00;
            font-size: 1rem;
            font-weight: 700;
        }
        .action-section-header p {
            margin: .25rem 0 0;
            color: #796b62;
            font-size: .82rem;
        }
        .action-section-card > .card-body {
            padding: 1.2rem;
        }
        .action-page .card-body span[id*="Label"] {
            display: inline-block;
            margin-bottom: .4rem;
            color: #40332c;
            font-size: .9rem;
            font-weight: 600;
        }
        .action-page .form-group {
            margin-bottom: .65rem;
        }
        .action-page .form-control {
            min-height: 42px;
            border: 1px solid #dfd4cd;
            border-radius: 9px;
            color: #352a24;
            background-color: #ffffff;
            box-shadow: none;
        }
        .action-page .form-control:focus {
            border-color: #a65b31;
            box-shadow: 0 0 0 .2rem rgba(118,43,0,.12);
        }
        .action-page .form-control:disabled,
        .action-page select.form-control:disabled {
            color: #62564f;
            background-color: #f7f3f0;
            opacity: 1;
        }
        .action-page textarea.form-control {
            min-height: 94px;
            resize: vertical;
        }
        .action-table-responsive {
            max-width: 100%;
            margin-top: .55rem;
            overflow-x: auto;
            border: 1px solid #eee4dd;
            border-radius: 10px;
        }
        .action-page .action-grid {
            min-width: 560px;
            margin-bottom: 0;
            color: #42362f;
            font-size: .88rem;
            vertical-align: middle;
        }
        .action-page .action-grid th {
            padding: .8rem .75rem;
            border-color: #762b00 !important;
            color: #ffffff !important;
            background: #762b00 !important;
            font-weight: 600;
            white-space: nowrap;
        }
        .action-page .action-grid td {
            padding: .7rem .75rem;
            border-color: #eee7e2;
        }
        .action-page .action-grid a {
            color: #762b00;
            font-weight: 600;
            text-decoration: none;
        }
        .action-page .action-grid a:hover {
            color: #531f00;
            text-decoration: underline;
        }
        .action-page .action-status-options {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: .75rem 1.5rem;
            padding: .45rem 0;
        }
        .action-page .action-status-options input {
            margin-right: .4rem;
            accent-color: #762b00;
        }
        .action-page .action-status-options label {
            display: inline;
            margin: 0;
            color: #40332c;
            font-weight: 500;
        }
        .action-page .btn {
            min-height: 40px;
            border-radius: 9px;
            font-weight: 600;
        }
        .action-page .btn-primary {
            border-color: #762b00;
            color: #ffffff;
            background: #762b00;
        }
        .action-page .btn-primary:hover,
        .action-page .btn-primary:focus {
            border-color: #531f00;
            background: #531f00;
        }
        .action-page .btn-outline-secondary {
            border-color: #cfc3bb;
            color: #5d5048;
            background: #ffffff;
        }
        .action-page .btn-outline-secondary:hover {
            border-color: #8e7a6d;
            color: #352a24;
            background: #f7f3f0;
        }
        .action-progress-overlay {
            position: fixed;
            z-index: 2000;
            inset: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 1rem;
            background: rgba(45,31,23,.28);
        }
        .action-progress-card {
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
        .action-progress-card img {
            width: 34px;
            height: 34px;
        }
        @media (max-width: 767.98px) {
            .action-page-shell {
                padding: 1rem .65rem 1.5rem;
            }
            .action-page-header {
                align-items: flex-start;
                padding: 1.1rem;
            }
            .action-page-header-tag {
                display: none;
            }
            .action-page-body {
                padding: .8rem;
            }
            .action-section-card > .card-body {
                padding: .9rem;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" ScriptMode="Release">
    </asp:ScriptManager>

    <asp:UpdateProgress ID="updProgress" AssociatedUpdatePanelID="UpdatePanel1" runat="server">
        <progresstemplate>
            <div class="action-progress-overlay">
                <div class="action-progress-card">
                    <img alt="" src="../Imgs/waiting.gif" />
                    <span>Processing your request...</span>
                </div>
            </div>
        </progresstemplate>
    </asp:UpdateProgress>

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <contenttemplate>
            <div class="container-fluid action-page action-page-shell">
                <div class="row g-3">
                    <div class="col-12">
                        <asp:Panel ID="Panel1" runat="server">
                            <div class="card action-page-card border-0 shadow-sm">
                                <div class="card-header action-page-header">
                                    <asp:HiddenField ID="hidCSRF" runat="server" />
                                    <div>
                                        <h1 class="h4 mb-1">PGC Action Taken Details</h1>
                                        <p>Review pending grievances in your taluka, view application details and record the action taken by your Taluka Panchayat.</p>
                                    </div>
                                    <span class="action-page-header-tag">Action Entry</span>
                                </div>
                                <div class="card-body action-page-body">
                                    <div class="row g-4 align-items-start">
                                        <div class="col-12 col-xl-8">
                                            <div class="card action-section-card border-0 shadow-sm">
                                                <div class="card-header action-section-header">
                                                    <h2>Pending grievances and action entry</h2>
                                                    <p>Select a grievance from the list, then record the latest action</p>
                                                </div>
                                                <div class="card-body">
                                                    <div class="row g-3">
                                                        <div class="col-sm-12">
                                                            <asp:HiddenField ID="PGCno" runat="server" />
                                                            <asp:Label ID="Label1" runat="server" Text="Select PGC No. to Take Action:"></asp:Label>
                                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                                            <div class="table-responsive action-table-responsive">

                                                                <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AutoGenerateColumns="False" AutoGenerateSelectButton="True" CellPadding="4" DataSourceID="SqlDataSource6" ForeColor="#333333" GridLines="None" PageSize="6" CssClass="table table-hover align-middle action-grid mb-0" OnSelectedIndexChanged="GridView1_SelectedIndexChanged" OnRowDataBound="GridView1_RowDataBound" EmptyDataText="No pending grievances found." ShowHeaderWhenEmpty="true">
                                                                <alternatingrowstyle backcolor="White" />
                                                                <columns>
                                                                    <asp:BoundField DataField="pgc_no" HeaderText="pgc_no" ReadOnly="True" SortExpression="pgc_no" />
                                                                    <asp:BoundField DataField="priorty_name_eng" HeaderText="priorty_name_eng" ReadOnly="True" SortExpression="priorty_name_eng" />
                                                                    <asp:BoundField DataField="PendingDays" HeaderText="PendingDays" ReadOnly="True" SortExpression="PendingDays" />
                                                                    <asp:BoundField DataField="scanned_image_Path" HeaderText="scanned_image_Path" ReadOnly="True" SortExpression="scanned_image_Path" />
                                                                    <asp:BoundField DataField="scanned_image_Type" HeaderText="scanned_image_Type" ReadOnly="True" SortExpression="scanned_image_Type" />
                                                                    <asp:TemplateField HeaderText="Scanned Letter">
                                                                        <itemtemplate>
                                                                            <asp:HyperLink ID="HyperLink1" runat="server" Target="_blank"></asp:HyperLink>
                                                                        </itemtemplate>
                                                                    </asp:TemplateField>
                                                                </columns>
                                                                <editrowstyle backcolor="#7C6F57" />
                                                                <footerstyle backcolor="#1C5E55" font-bold="True" forecolor="White" />
                                                                <headerstyle backcolor="#1C5E55" font-bold="True" forecolor="White" />
                                                                <pagerstyle backcolor="#666666" forecolor="White" horizontalalign="Center" />
                                                                <rowstyle backcolor="#E3EAEB" />
                                                                <selectedrowstyle backcolor="#C5BBAF" font-bold="True" forecolor="#333333" />
                                                                <sortedascendingcellstyle backcolor="#F8FAFA" />
                                                                <sortedascendingheaderstyle backcolor="#246B61" />
                                                                <sorteddescendingcellstyle backcolor="#D4DFE1" />
                                                                <sorteddescendingheaderstyle backcolor="#15524A" />
                                                            </asp:GridView>

                                                            </div>
                                                            <asp:SqlDataSource ID="SqlDataSource6" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="TP_Officer_PGCPendency_Grid" SelectCommandType="StoredProcedure">
                                                                <selectparameters>
                                                                    <asp:SessionParameter DefaultValue="0" Name="Scode" SessionField="Statecode" Type="String" />
                                                                    <asp:SessionParameter DefaultValue="0" Name="Dcode" SessionField="Distcode" Type="String" />
                                                                    <asp:SessionParameter DefaultValue="" Name="Deptcode" SessionField="Deptcode" Type="Int16" />
                                                                    <asp:SessionParameter DefaultValue="0" Name="Talukcode" SessionField="Talukcode" Type="String" />
                                                                </selectparameters>
                                                            </asp:SqlDataSource>
                                                        </div>
                                                    </div>
                                                    <div class="row g-3">
                                                        <div class="col-sm-12">
                                                            <asp:Label ID="Label11" runat="server" Text="Subject/ ವಿಷಯ:"></asp:Label>
                                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                                            <div class="form-group">
                                                                <asp:TextBox ID="txt_Subject" CssClass="form-control" runat="server" Rows="3" TextMode="MultiLine" ValidationGroup="VGroup3" Enabled="False"></asp:TextBox>
                                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" ControlToValidate="txt_Subject" Display="None" ErrorMessage="Enter Subject" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                                <ajaxToolkit:ValidatorCalloutExtender id="RequiredFieldValidator10_ValidatorCalloutExtender" runat="server" behaviorid="RequiredFieldValidator10_ValidatorCalloutExtender" targetcontrolid="RequiredFieldValidator10">
                                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="txt_Subject" Display="None" ErrorMessage="Special Characters not Allowed." ForeColor="Red" SetFocusOnError="True" ValidationExpression="[^@='!$%&amp;*()_;:&lt;&gt;?/{}~|\\`]+$" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                                                <ajaxToolkit:ValidatorCalloutExtender id="RegularExpressionValidator3_ValidatorCalloutExtender" runat="server" behaviorid="RegularExpressionValidator3_ValidatorCalloutExtender" targetcontrolid="RegularExpressionValidator3">
                                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <div class="row g-3">
                                                        <div class="col-sm-12">
                                                            <asp:Label ID="Label8" runat="server" Text="Earlier Taken Action:"></asp:Label>
                                                            <div class="table-responsive action-table-responsive">

                                                                <asp:GridView ID="GridView2" runat="server" CellPadding="4" ForeColor="#333333" GridLines="None" AutoGenerateColumns="False" CssClass="table table-hover align-middle action-grid mb-0" DataSourceID="SqlDataSource8" OnRowDataBound="GridView2_RowDataBound"  EmptyDataText="No pending grievances found." ShowHeaderWhenEmpty="true">
                                                                <alternatingrowstyle backcolor="White" />
                                                                <columns>
                                                                    <asp:BoundField DataField="PGC_No" HeaderText="PGC_No" ReadOnly="True" SortExpression="PGC_No" />
                                                                    <asp:BoundField DataField="SLNo" HeaderText="SLNo" ReadOnly="True" SortExpression="SLNo" />
                                                                    <asp:BoundField DataField="Action_taken" HeaderText="Action_taken" ReadOnly="True" SortExpression="Action_taken" />
                                                                    <asp:BoundField DataField="scanned_image_Path" HeaderText="scanned_image_Path" ReadOnly="True" SortExpression="scanned_image_Path" />
                                                                    <asp:BoundField DataField="scanned_image_Type" HeaderText="scanned_image_Type" ReadOnly="True" SortExpression="scanned_image_Type" />
                                                                    <asp:TemplateField HeaderText="Scanned Letter">
                                                                        <itemtemplate>
                                                                            <asp:HyperLink ID="HyperLink2" runat="server"></asp:HyperLink>
                                                                        </itemtemplate>
                                                                    </asp:TemplateField>
                                                                                                                                    <asp:BoundField DataField="Action_By" HeaderText="Action By" ReadOnly="True" />
                                                                </columns>
                                                                <editrowstyle backcolor="#7C6F57" />
                                                                <footerstyle backcolor="#1C5E55" font-bold="True" forecolor="White" />
                                                                <headerstyle backcolor="#1C5E55" font-bold="True" forecolor="White" />
                                                                <pagerstyle backcolor="#666666" forecolor="White" horizontalalign="Center" />
                                                                <rowstyle backcolor="#E3EAEB" />
                                                                <selectedrowstyle backcolor="#C5BBAF" font-bold="True" forecolor="#333333" />
                                                                <sortedascendingcellstyle backcolor="#F8FAFA" />
                                                                <sortedascendingheaderstyle backcolor="#246B61" />
                                                                <sorteddescendingcellstyle backcolor="#D4DFE1" />
                                                                <sorteddescendingheaderstyle backcolor="#15524A" />
                                                            </asp:GridView>

                                                            </div>
                                                            <asp:SqlDataSource ID="SqlDataSource8" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="PGC_ActionHistory_Grid" SelectCommandType="StoredProcedure">
                                                                <selectparameters>
                                                                    <asp:ControlParameter ControlID="PGCno" DefaultValue="0" Name="Pgcno" PropertyName="Value" Type="String" />
                                                                    <asp:SessionParameter DefaultValue="15" Name="Scode" SessionField="Statecode" Type="String" />
                                                                    <asp:SessionParameter DefaultValue="1501" Name="Dcode" SessionField="Distcode" Type="String" />
                                                                    <asp:SessionParameter DefaultValue="4" Name="Deptcode" SessionField="Deptcode" Type="Int16" />
                                                                    <asp:SessionParameter DefaultValue="0" Name="Talukcode" SessionField="Talukcode" Type="String" />
                                                                </selectparameters>
                                                            </asp:SqlDataSource>
                                                        </div>
                                                    </div>
                                                    <%--<div class="row g-3">
                                                        <div class="col-sm-4">
                                                         
                                                        </div>
                                                        <div class="col-sm-4">
                                                            <asp:Label ID="Label1" runat="server" Text="Priority"></asp:Label>
                                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                                            <div class="form-group">
                                                                <asp:DropDownList ID="DDL_Priority" CssClass="form-control" runat="server" ValidationGroup="VGroup3" DataSourceID="SqlDataSource6" DataTextField="Priorty_name_eng" DataValueField="Priorty_code" OnSelectedIndexChanged="DDL_Priority_SelectedIndexChanged" AutoPostBack="True"></asp:DropDownList>
                                                                <asp:SqlDataSource ID="SqlDataSource6" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Priorty_Combo_Qry" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Select Priority" ControlToValidate="DDL_Priority" Display="None" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator1_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator1_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator1">
                                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                            </div>
                                                        </div>
                                                        <div class="col-sm-4">
                                                            <asp:Label ID="Label16" runat="server" Text="Time Bound In Days"></asp:Label>
                                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                                            <div class="form-group">
                                                                <asp:TextBox ID="txt_NDays" CssClass="form-control" runat="server" ValidationGroup="VGroup3" MaxLength="2"></asp:TextBox>
                                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Enter Priority Days" ControlToValidate="txt_NDays" Display="None" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator2_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator2_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator2">
                                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="Contains Only 2-Digits" ControlToValidate="txt_NDays" Display="None" ForeColor="Red" SetFocusOnError="True" ValidationExpression="\d{2}" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                                                <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator1_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator1_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator1">
                                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                            </div>
                                                        </div>
                                                    </div>--%>
                                                    <%--<div class="row g-3">
                                                        <div class="col-sm-4">
                                                            <asp:Label ID="Label13" runat="server" Text="Dept. to Take Action:"></asp:Label>
                                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                                            <div class="form-group">
                                                                <asp:DropDownList ID="DDL_Department" CssClass="form-control" runat="server" ValidationGroup="VGroup3" AutoPostBack="True" DataSourceID="SqlDataSource8" DataTextField="Dept_name_eng" DataValueField="Dept_code"></asp:DropDownList>
                                                                <asp:SqlDataSource ID="SqlDataSource8" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Dept_Combo_Qry" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator12" runat="server" ErrorMessage="Select Department" ControlToValidate="DDL_Department" Display="None" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator12_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator12_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator12">
                                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                            </div>
                                                        </div>
                                                        <div class="col-sm-4">
                                                            <asp:Label ID="Label14" runat="server" Text="Office:"></asp:Label>
                                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                                            <div class="form-group">
                                                                <asp:DropDownList ID="DDL_Office" CssClass="form-control" runat="server" ValidationGroup="VGroup3" DataSourceID="SqlDataSource9" DataTextField="Office_name_eng" DataValueField="office_code" OnSelectedIndexChanged="DDL_Office_SelectedIndexChanged" AutoPostBack="True"></asp:DropDownList>
                                                                <asp:SqlDataSource ID="SqlDataSource9" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Office_Combo_Qry" SelectCommandType="StoredProcedure">
                                                                    <SelectParameters>
                                                                        <asp:ControlParameter ControlID="DDL_State" DefaultValue="0" Name="Scode" PropertyName="SelectedValue" Type="String" />
                                                                        <asp:ControlParameter ControlID="DDL_District" DefaultValue="0" Name="Dcode" PropertyName="SelectedValue" Type="String" />
                                                                        <asp:ControlParameter ControlID="DDL_Department" DefaultValue="0" Name="Dept_Code" PropertyName="SelectedValue" Type="Int16" />
                                                                    </SelectParameters>
                                                                </asp:SqlDataSource>
                                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator13" runat="server" ErrorMessage="Select Office" ControlToValidate="DDL_Office" Display="None" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator13_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator13_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator13">
                                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                            </div>
                                                        </div>
                                                        <div class="col-sm-4">
                                                            <asp:Label ID="Label15" runat="server" Text="Mobile No:"></asp:Label>
                                                            <div class="form-group">
                                                                <asp:TextBox ID="txt_DPhone" CssClass="form-control" runat="server" ValidationGroup="VGroup3"></asp:TextBox>
                                                            </div>
                                                        </div>
                                                    </div>--%>
                                                    <div class="row g-3">
                                                        <div class="col-sm-12">
                                                            <asp:Label ID="Label12" runat="server" Text="Action Taken Details/ ವಿಷಯ:"></asp:Label>
                                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                                            <div class="form-group">
                                                                <asp:TextBox ID="txt_ActionDetails" CssClass="form-control" runat="server" Rows="4" TextMode="MultiLine" ValidationGroup="VGroup3"></asp:TextBox>
                                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txt_ActionDetails" Display="None" ErrorMessage="Enter Action Details" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                                <ajaxToolkit:ValidatorCalloutExtender id="RequiredFieldValidator1_ValidatorCalloutExtender" runat="server" behaviorid="RequiredFieldValidator1_ValidatorCalloutExtender" targetcontrolid="RequiredFieldValidator1">
                                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                                <ajaxToolkit:ValidatorCalloutExtender id="ValidatorCalloutExtender1" runat="server" behaviorid="RequiredFieldValidator10_ValidatorCalloutExtender" targetcontrolid="RequiredFieldValidator10">
                                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txt_ActionDetails" Display="None" ErrorMessage="Special Characters not Allowed." ForeColor="Red" SetFocusOnError="True" ValidationExpression="[^@='!$%&amp;*()_;:&lt;&gt;?/{}~|\\`]+$" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                                                <ajaxToolkit:ValidatorCalloutExtender id="RegularExpressionValidator1_ValidatorCalloutExtender" runat="server" behaviorid="RegularExpressionValidator1_ValidatorCalloutExtender" targetcontrolid="RegularExpressionValidator1">
                                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                                <ajaxToolkit:ValidatorCalloutExtender id="ValidatorCalloutExtender2" runat="server" behaviorid="RegularExpressionValidator3_ValidatorCalloutExtender" targetcontrolid="RegularExpressionValidator3">
                                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="row g-3">
                                                        <div class="col-sm-12">
                                                            <asp:Label ID="Label13" runat="server" Text="Upload Action Details(PDF format)/ ಕ್ರಿಯೆಯ ವಿವರಗಳನ್ನು ಅಪ್‌ಲೋಡ್ ಮಾಡಿ (ಪಿಡಿಎಫ್ ಸ್ವರೂಪ):"></asp:Label>
                                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                                            <div class="form-group">
                                                                <asp:FileUpload ID="FileUpload1" runat="server" CssClass="form-control" ValidationGroup="VGroup3" />
                                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" ControlToValidate="FileUpload1" Display="None" ErrorMessage="Upload pdf Files" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                                <ajaxToolkit:ValidatorCalloutExtender id="RequiredFieldValidator11_ValidatorCalloutExtender" runat="server" behaviorid="RequiredFieldValidator11_ValidatorCalloutExtender" targetcontrolid="RequiredFieldValidator11">
                                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <div class="row g-3">
                                                        <div class="col-sm-12">
                                                            <asp:Label ID="Label14" runat="server" Text="Status/ ಸ್ಥಿತಿ:"></asp:Label>
                                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                                            <div class="form-group">
                                                                <asp:RadioButtonList ID="Stat" runat="server" CssClass="action-status-options" Font-Bold="True" RepeatDirection="Horizontal" RepeatLayout="Flow">
                                                                    <asp:ListItem Value="P" Selected="True">Pending</asp:ListItem>
                                                                    <asp:ListItem Value="C">Closed</asp:ListItem>
                                                                </asp:RadioButtonList>
                                                            </div>

                                                        </div>
                                                    </div>

                                                    <div class="row g-2 justify-content-end pt-2">
                                                        <div class="col-6 col-sm-auto">
                                                            <asp:Button ID="Cmd_Save" CssClass="btn btn-primary btn-sm px-4 w-100" runat="server" Text="Save" ValidationGroup="VGroup3" OnClick="Cmd_Save_Click" />
                                                        </div>
                                                        <div class="col-6 col-sm-auto">
                                                            <asp:Button ID="Cmd_Close" CssClass="btn btn-outline-secondary btn-sm px-4 w-100" runat="server" Text="Close" ValidationGroup="VGroup4" OnClick="Cmd_Close_Click" />
                                                        </div>
                                                    </div>

                                                    <%--<div class="row g-3">
                                                        <div class="col-sm-12">
                                                            <br />
                                                            <br />
                                                            <asp:Label ID="Label16" runat="server" Text="Note:" Font-Bold="True" Font-Size="Large"></asp:Label>
                                                            <asp:Label ID="Label15" runat="server" Text="  if the Application is not belonging  to your Department Click on:"></asp:Label>
                                                            <div class="form-group">
                                                                <asp:Button ID="Cmd_Forward" CssClass="btn btn-info btn-lg" runat="server" Text="Forward Back to PGC Section" ValidationGroup="VGroup5" OnClick="Cmd_Forward_Click" />
                                                            </div>
                                                        </div>
                                                    </div>--%>

                                                </div>
                                            </div>
                                        </div>
                                        <div class="col-12 col-xl-4">
                                            <div class="card action-section-card action-grievance-card border-0 shadow-sm">
                                                <div class="card-header action-section-header">
                                                    <h2>Grievance details</h2>
                                                    <p>Read-only information for the selected application</p>
                                                </div>
                                                <div class="card-body">
                                                    <div class="row g-3">
                                                        <div class="col-sm-12">
                                                            <asp:Label ID="Label2" runat="server" Text="State/ ರಾಜ್ಯ:"></asp:Label>
                                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                                            <div class="form-group">
                                                                <asp:DropDownList ID="DDL_State" CssClass="form-control" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="State_name_Eng" DataValueField="State_code" ValidationGroup="VGroup3" Enabled="False"></asp:DropDownList>
                                                                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="State_Combo_Qry" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="DDL_State" Display="None" ErrorMessage="Select State" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                                <ajaxToolkit:ValidatorCalloutExtender id="RequiredFieldValidator4_ValidatorCalloutExtender" runat="server" behaviorid="RequiredFieldValidator4_ValidatorCalloutExtender" targetcontrolid="RequiredFieldValidator4">
                                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="row g-3">
                                                        <div class="col-sm-12">
                                                            <asp:Label ID="Label3" runat="server" Text="District/ ಜಿಲ್ಲೆ:"></asp:Label>
                                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                                            <div class="form-group">
                                                                <asp:DropDownList ID="DDL_District" CssClass="form-control" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource2" DataTextField="district_name_Eng" DataValueField="district_code" ValidationGroup="VGroup3" Enabled="False"></asp:DropDownList>
                                                                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="District_Combo_Qry" SelectCommandType="StoredProcedure">
                                                                    <selectparameters>
                                                                        <asp:ControlParameter ControlID="DDL_State" DefaultValue="0" Name="Scode" PropertyName="SelectedValue" Type="String" />
                                                                    </selectparameters>
                                                                </asp:SqlDataSource>
                                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="DDL_District" Display="None" ErrorMessage="Select District" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                                <ajaxToolkit:ValidatorCalloutExtender id="RequiredFieldValidator5_ValidatorCalloutExtender" runat="server" behaviorid="RequiredFieldValidator5_ValidatorCalloutExtender" targetcontrolid="RequiredFieldValidator5">
                                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="row g-3">
                                                        <div class="col-sm-12">
                                                            <asp:Label ID="Label5" runat="server" Text="Taluk/ ತಾಲ್ಲೂಕು:"></asp:Label>
                                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                                            <div class="form-group">
                                                                <asp:DropDownList ID="DDL_Taluk" CssClass="form-control" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource3" DataTextField="taluk_name_eng" DataValueField="taluk_code" ValidationGroup="VGroup3" Enabled="False"></asp:DropDownList>
                                                                <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Taluk_Combo_Qry" SelectCommandType="StoredProcedure">
                                                                    <selectparameters>
                                                                        <asp:ControlParameter ControlID="DDL_State" DefaultValue="0" Name="Scode" PropertyName="SelectedValue" Type="String" />
                                                                        <asp:ControlParameter ControlID="DDL_District" DefaultValue="0" Name="dcode" PropertyName="SelectedValue" Type="String" />
                                                                    </selectparameters>
                                                                </asp:SqlDataSource>
                                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="DDL_Taluk" Display="None" ErrorMessage="Select Taluk" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                                <ajaxToolkit:ValidatorCalloutExtender id="RequiredFieldValidator6_ValidatorCalloutExtender" runat="server" behaviorid="RequiredFieldValidator6_ValidatorCalloutExtender" targetcontrolid="RequiredFieldValidator6">
                                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="row" id="HobliRow" runat="server">
                                                        <div class="col-sm-12">
                                                            <asp:Label ID="Label6" runat="server" Text="Hobli/ ಹೊಬ್ಲಿ:"></asp:Label>
                                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                                            <div class="form-group">
                                                                <asp:DropDownList ID="DDL_Hobli" CssClass="form-control" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource4" DataTextField="Hobli_name_eng" DataValueField="Hobli_code" ValidationGroup="VGroup3" Enabled="False"></asp:DropDownList>
                                                                <asp:SqlDataSource ID="SqlDataSource4" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Hobli_Combo_Qry" SelectCommandType="StoredProcedure">
                                                                    <selectparameters>
                                                                        <asp:ControlParameter ControlID="DDL_State" DefaultValue="0" Name="Scode" PropertyName="SelectedValue" Type="String" />
                                                                        <asp:ControlParameter ControlID="DDL_District" DefaultValue="0" Name="Dcode" PropertyName="SelectedValue" Type="String" />
                                                                        <asp:ControlParameter ControlID="DDL_Taluk" DefaultValue="0" Name="Tcode" PropertyName="SelectedValue" Type="String" />
                                                                    </selectparameters>
                                                                </asp:SqlDataSource>
                                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="DDL_Hobli" Display="None" ErrorMessage="Select Hobli" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                                <ajaxToolkit:ValidatorCalloutExtender id="RequiredFieldValidator7_ValidatorCalloutExtender" runat="server" behaviorid="RequiredFieldValidator7_ValidatorCalloutExtender" targetcontrolid="RequiredFieldValidator7">
                                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="row" id="PanchayatRow" runat="server" visible="false">
                                                        <div class="col-sm-12">
                                                            <asp:Label ID="LabelPanchayat" runat="server"
                                                                Text="Gram Panchayat:"></asp:Label>

                                                            <div class="form-group">
                                                                <asp:DropDownList ID="DDL_Panchayat"
                                                                    CssClass="form-control"
                                                                    runat="server"
                                                                    DataSourceID="SqlDataSource10"
                                                                    DataTextField="Panchayat_Name_Eng"
                                                                    DataValueField="Panchayat_Code"
                                                                    Enabled="False">
                                                                </asp:DropDownList>

                                                                <asp:SqlDataSource ID="SqlDataSource10"
                                                                    runat="server"
                                                                    ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                                                    SelectCommand="Panchayat_Combo_Qry"
                                                                    SelectCommandType="StoredProcedure">
                                                                    <selectparameters>
                                                                        <asp:ControlParameter ControlID="DDL_State"
                                                                            Name="Scode" PropertyName="SelectedValue"
                                                                            Type="String" />
                                                                        <asp:ControlParameter ControlID="DDL_District"
                                                                            Name="Dcode" PropertyName="SelectedValue"
                                                                            Type="String" />
                                                                        <asp:ControlParameter ControlID="DDL_Taluk"
                                                                            Name="Tcode" PropertyName="SelectedValue"
                                                                            Type="String" />
                                                                    </selectparameters>
                                                                </asp:SqlDataSource>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="row g-3">
                                                        <div class="col-sm-12">
                                                            <asp:Label ID="Label7" runat="server" Text="Village/ ಗ್ರಾಮ:"></asp:Label>
                                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                                            <div class="form-group">
                                                                <asp:DropDownList ID="DDL_Village" CssClass="form-control" runat="server" DataSourceID="SqlDataSource5" DataTextField="Village_name_eng" DataValueField="Village_code" ValidationGroup="VGroup3" Enabled="False"></asp:DropDownList>
                                                                <asp:SqlDataSource ID="SqlDataSource5" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="HobliVillage_Combo_Qry" SelectCommandType="StoredProcedure">
                                                                    <selectparameters>
                                                                        <asp:ControlParameter ControlID="DDL_State" DefaultValue="0" Name="Scode" PropertyName="SelectedValue" Type="String" />
                                                                        <asp:ControlParameter ControlID="DDL_District" DefaultValue="0" Name="Dcode" PropertyName="SelectedValue" Type="String" />
                                                                        <asp:ControlParameter ControlID="DDL_Taluk" DefaultValue="0" Name="Tcode" PropertyName="SelectedValue" Type="String" />
                                                                        <asp:ControlParameter ControlID="DDL_Hobli" DefaultValue="0" Name="Hcode" PropertyName="SelectedValue" Type="String" />
                                                                    </selectparameters>
                                                                </asp:SqlDataSource>
                                                                <asp:SqlDataSource ID="SqlDataSource11"
                                                                    runat="server"
                                                                    ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                                                    SelectCommand="PanchayatVillage_Combo_Qry"
                                                                    SelectCommandType="StoredProcedure">
                                                                    <SelectParameters>
                                                                        <asp:ControlParameter ControlID="DDL_State"
                                                                            Name="Scode" PropertyName="SelectedValue"
                                                                            Type="String" />
                                                                        <asp:ControlParameter ControlID="DDL_District"
                                                                            Name="Dcode" PropertyName="SelectedValue"
                                                                            Type="String" />
                                                                        <asp:ControlParameter ControlID="DDL_Taluk"
                                                                            Name="Tcode" PropertyName="SelectedValue"
                                                                            Type="String" />
                                                                        <asp:ControlParameter ControlID="DDL_Panchayat"
                                                                            Name="Pcode" PropertyName="SelectedValue"
                                                                            Type="String" />
                                                                    </SelectParameters>
                                                                </asp:SqlDataSource>
                                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="DDL_Village" Display="None" ErrorMessage="Select Village" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                                <ajaxToolkit:ValidatorCalloutExtender id="RequiredFieldValidator8_ValidatorCalloutExtender" runat="server" behaviorid="RequiredFieldValidator8_ValidatorCalloutExtender" targetcontrolid="RequiredFieldValidator8">
                                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="row g-3">
                                                        <div class="col-sm-12">
                                                            <asp:Label ID="Label4" runat="server" Text="Category"></asp:Label>
                                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                                            <div class="form-group">
                                                                <asp:DropDownList ID="DDL_Category" CssClass="form-control" runat="server" ValidationGroup="VGroup3" DataSourceID="SqlDataSource7" DataTextField="Category_name_eng" DataValueField="Category_code" Enabled="False"></asp:DropDownList>
                                                                <asp:SqlDataSource ID="SqlDataSource7" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Category_Combo_Qry" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Select Category" ControlToValidate="DDL_Category" Display="None" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                                <ajaxToolkit:ValidatorCalloutExtender id="RequiredFieldValidator3_ValidatorCalloutExtender" runat="server" behaviorid="RequiredFieldValidator3_ValidatorCalloutExtender" targetcontrolid="RequiredFieldValidator3">
                                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="row g-3">
                                                        <div class="col-sm-12">
                                                            <asp:Label ID="Label17" runat="server" Text="Inward No. /ಆಂತರಿಕ ಸಂಖ್ಯೆ:"></asp:Label>
                                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                                            <div class="form-group">
                                                                <asp:TextBox ID="txt_Inward" CssClass="form-control" runat="server" AutoCompleteType="Disabled" TextMode="SingleLine" ValidationGroup="VGroup3" Enabled="False"></asp:TextBox>

                                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator5" runat="server" ErrorMessage="Special Characters not Allowed" ControlToValidate="txt_Inward" Display="None" ForeColor="Red" SetFocusOnError="True" ValidationExpression="[^@='!$%&amp;*();:&lt;&gt;?\{}~|`]+$" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>

                                                                <ajaxToolkit:ValidatorCalloutExtender id="RegularExpressionValidator5_ValidatorCalloutExtender" runat="server" behaviorid="RegularExpressionValidator5_ValidatorCalloutExtender" targetcontrolid="RegularExpressionValidator5">
                                                                </ajaxToolkit:ValidatorCalloutExtender>

                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="row g-3">
                                                        <div class="col-sm-12">
                                                            <asp:Label ID="Label10" runat="server" Text="Appl. Name /ಅರ್ಜಿದಾರರ ಹೆಸರು:"></asp:Label>
                                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                                            <div class="form-group">
                                                                <asp:TextBox ID="txt_Gname" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3" Enabled="False"></asp:TextBox>
                                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="txt_Gname" Display="None" ErrorMessage="Enter Name" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                                <ajaxToolkit:ValidatorCalloutExtender id="RequiredFieldValidator9_ValidatorCalloutExtender" runat="server" behaviorid="RequiredFieldValidator9_ValidatorCalloutExtender" targetcontrolid="RequiredFieldValidator9">
                                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txt_Gname" Display="None" ErrorMessage="Special Characters not Allowed." ForeColor="Red" SetFocusOnError="True" ValidationExpression="[^@='!$%&amp;*()_;:&lt;&gt;?/{}~|\\`]+$" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                                                <ajaxToolkit:ValidatorCalloutExtender id="RegularExpressionValidator2_ValidatorCalloutExtender" runat="server" behaviorid="RegularExpressionValidator2_ValidatorCalloutExtender" targetcontrolid="RegularExpressionValidator2">
                                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="row g-3">
                                                        <div class="col-sm-12">
                                                            <asp:Label ID="Label9" runat="server" Text="Date/ ದಿನಾಂಕ:"></asp:Label>
                                                            <span style="font-size: 15pt; font-family: Arial; color: red">*</span>
                                                            <div class="form-group">
                                                                <asp:TextBox ID="txt_GreDate" CssClass="form-control" runat="server" ValidationGroup="VGroup3" Enabled="False"></asp:TextBox>

                                                                <ajaxtoolkit:calendarextender id="txt_GreDate_CalendarExtender" runat="server" enabled="true" format="dd/MM/yyyy" behaviorid="txt_GreDate_CalendarExtender" targetcontrolid="txt_GreDate" />
                                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator15" runat="server" ErrorMessage="Enter Date" ControlToValidate="txt_GreDate" Display="None" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                                                <ajaxToolkit:ValidatorCalloutExtender id="RequiredFieldValidator15_ValidatorCalloutExtender" runat="server" behaviorid="RequiredFieldValidator15_ValidatorCalloutExtender" targetcontrolid="RequiredFieldValidator15">
                                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="row g-3">
                                                        <div class="col-sm-12">
                                                        </div>
                                                    </div>

                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </asp:Panel>
                    </div>
                </div>
            </div>

        </contenttemplate>
        <triggers>
            <asp:PostBackTrigger ControlID="Cmd_Save" />
            <%--<asp:PostBackTrigger ControlID="Cmd_Forward" />--%>
        </triggers>
    </asp:UpdatePanel>
</asp:Content>
