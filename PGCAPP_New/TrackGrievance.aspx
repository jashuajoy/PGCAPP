<%@ Page Title="" Language="C#" MasterPageFile="~/MainSite.Master" AutoEventWireup="true" CodeBehind="TrackGrievance.aspx.cs" Inherits="PGCAPP_New.TrackGrievance" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">
        body { background:#faf7f4; color:#33251f; font-family:"Segoe UI",Arial,sans-serif; }
        /* Shared brown theme used on Login.aspx and SendGrievance.aspx. */
        .navbar.navbar-dark { background:linear-gradient(110deg,#762b00 0%,#8b3b0c 100%) !important; padding:13px 4%; box-shadow:0 3px 14px rgba(83,31,0,.18); }
        .navbar .navbar-brand { display:inline-flex; align-items:center; gap:15px; margin:0; white-space:normal; }
        .navbar .navbar-brand img { width:58px; height:58px; object-fit:contain; background:#fff; border-radius:12px; padding:5px; }
        .navbar .navbar-brand b { color:#fff; font-size:23px !important; font-weight:650; letter-spacing:.1px; line-height:1.25; }
        header .container-fluid { background:#531f00 !important; padding:8px 4%; }
        header .container-fluid p { margin:0; }
        header .footerlinks { color:rgba(255,255,255,.9) !important; font-size:13px; font-weight:600; text-decoration:none; padding:5px 2px; transition:color .2s ease; }
        header .footerlinks:hover { color:#ffd800 !important; }

        .tracking-page-shell {
            position:relative; min-height:62vh; overflow:hidden; padding:38px 22px 54px;
            background:radial-gradient(circle at 8% 12%,rgba(118,43,0,.07) 0,rgba(118,43,0,0) 29%),
                       radial-gradient(circle at 94% 88%,rgba(83,31,0,.06) 0,rgba(83,31,0,0) 26%),#faf7f4;
        }
        .tracking-container { max-width:1320px; margin:0 auto; }
        .tracking-page-heading { margin:0 auto 26px; text-align:center; }
        .tracking-page-heading h1 { margin:0 0 7px; color:#531f00; font-size:27px; font-weight:700; letter-spacing:-.4px; }
        .tracking-page-heading p { margin:0; color:#83736a; font-size:13px; line-height:1.6; }

        .tracking-search-panel { width:100%; max-width:680px; margin:0 auto; }
        .tracking-results-panel { display:block; width:100%; margin:30px auto 0; }
        .tracking-card { overflow:hidden; border:1px solid #eadfd7; border-radius:16px; background:#fff; box-shadow:0 16px 42px rgba(83,31,0,.10); }
        .tracking-card-header { padding:19px 24px; border-bottom:1px solid #eee3dc; background:#fbf5f0; }
        .tracking-card-heading { text-align:left; }
        .tracking-card-heading h2 { margin:0 0 6px; color:#531f00; font-size:20px; font-weight:700; letter-spacing:-.25px; }
        .tracking-card-heading p { margin:0; color:#83736a; font-size:12px; line-height:1.6; }
        .tracking-step-tag { display:inline-flex; align-items:center; margin-bottom:9px; padding:5px 9px; border:1px solid #ecd8c9; border-radius:30px; background:#fbf2eb; color:#762b00; font-size:10px; font-weight:700; letter-spacing:.6px; text-transform:uppercase; }
        .tracking-card-body { padding:24px; }
        .tracking-label { display:block; margin-bottom:8px; color:#54382a; font-size:12px; font-weight:700; line-height:1.5; }
        .tracking-input.form-control { width:100%; min-height:46px; padding:10px 13px; border:1px solid #e2d8d1; border-radius:9px; background:#fdfbf9; color:#33251f; font-size:14px; box-shadow:none; transition:border-color .2s ease,box-shadow .2s ease,background .2s ease; }
        .tracking-input.form-control:focus { border-color:#9a5935; background:#fff; outline:0; box-shadow:0 0 0 3px rgba(118,43,0,.12); }
        .tracking-input.form-control::placeholder { color:#aa9c93; }

        .tracking-captcha-row { display:flex; align-items:center; gap:12px; margin:5px 0 16px; padding:10px 12px; border:1px solid #e9dfd8; border-radius:10px; background:#fbf8f5; }
        .tracking-captcha-image { display:block; width:140px; max-width:calc(100% - 54px); height:45px; object-fit:contain; border-radius:4px; background:#fff; }
        .tracking-captcha-refresh { display:inline-flex; flex:0 0 38px; align-items:center; justify-content:center; width:38px !important; height:38px !important; padding:5px; border:1px solid #e4d7ce; border-radius:8px; background:#fff; object-fit:contain; cursor:pointer; transition:background .2s ease,border-color .2s ease; }
        .tracking-captcha-refresh:hover { border-color:#c79e84; background:#fbf0e8; }

        .tracking-actions { display:flex; flex-wrap:wrap; align-items:center; gap:10px; margin-top:21px; }
        .tracking-button { display:inline-flex; align-items:center; justify-content:center; min-height:44px; padding:9px 19px; border-radius:9px !important; font-size:13px !important; font-weight:700 !important; letter-spacing:.2px; text-decoration:none !important; transition:transform .15s ease,box-shadow .2s ease,background .2s ease; }
        .tracking-button:hover { transform:translateY(-1px); }
        .tracking-primary { border-color:#762b00 !important; background:#762b00 !important; color:#fff !important; box-shadow:0 7px 16px rgba(118,43,0,.18); }
        .tracking-primary:hover,.tracking-primary:focus { border-color:#531f00 !important; background:#531f00 !important; color:#fff !important; box-shadow:0 9px 20px rgba(83,31,0,.23); }
        .tracking-secondary,.tracking-print { border:1px solid #e3d9d2 !important; background:#fff !important; color:#725a4c !important; }
        .tracking-secondary:hover,.tracking-print:hover,.tracking-secondary:focus,.tracking-print:focus { border-color:#d3b9a8 !important; background:#fbf5f0 !important; color:#531f00 !important; }
        .tracking-button[disabled],.tracking-button.aspNetDisabled { opacity:.48; cursor:not-allowed; pointer-events:none; box-shadow:none; }

        .tracking-results-card > .tracking-card-header { padding:20px 24px; }
        .tracking-results-heading h2 { margin:0 0 5px; color:#531f00; font-size:19px; font-weight:700; }
        .tracking-results-heading p { margin:0; color:#83736a; font-size:12px; line-height:1.6; }
        .tracking-section + .tracking-section { margin-top:30px; padding-top:25px; border-top:1px solid #eee3dc; }
        .tracking-section-heading { margin:0 0 14px; color:#644633; font-size:15px; font-weight:700; }
        .tracking-details-responsive,.tracking-history-responsive { width:100%; overflow-x:auto; border:1px solid #eadfd7; border-radius:10px; background:#fff; -webkit-overflow-scrolling:touch; }
        .tracking-details-view {
            display:block; width:100% !important; margin:0 !important;
            border-collapse:separate; border-spacing:0; color:#33251f; font-size:13px;
        }
        .tracking-details-view tbody {
            display:grid; width:100%;
            grid-template-columns:repeat(2,minmax(0,1fr));
            gap:10px 14px;
        }
        .tracking-details-view tr {
            display:grid; min-width:0;
            grid-template-columns:minmax(95px,38%) minmax(0,1fr);
            align-content:stretch; overflow:hidden;
            border:1px solid #eee3dc; border-radius:9px;
            background:#fff;
        }
        .tracking-details-view th,.tracking-details-view td {
            display:block; min-width:0; padding:12px 13px !important;
            border:0 !important; vertical-align:top; overflow-wrap:anywhere;
        }
        .tracking-details-view th {
            width:auto; background:#fbf5f0 !important; color:#644633 !important;
            font-weight:700 !important; text-align:left;
        }
        .tracking-details-view td { background:#fff !important; color:#3b2d26 !important; }
        .tracking-details-view a { color:#8b3b0c !important; font-weight:700; text-decoration:none; }
        .tracking-details-view a:hover { color:#531f00 !important; text-decoration:underline; }
        .tracking-history-table { width:100% !important; min-width:680px; margin:0 !important; border-collapse:separate; border-spacing:0; color:#33251f; font-size:13px; }
        .tracking-history-table th { padding:13px 14px !important; border:0 !important; background:#762b00 !important; color:#fff !important; font-size:12px; font-weight:700 !important; white-space:nowrap; }
        .tracking-history-table td { padding:12px 14px !important; border:0 !important; border-bottom:1px solid #eee3dc !important; background:#fff !important; color:#44352d !important; vertical-align:middle; }
        .tracking-history-table tr:nth-child(even) td { background:#fbf8f5 !important; }
        .tracking-history-table tr:last-child td { border-bottom:0 !important; }
        .tracking-history-table a { color:#8b3b0c !important; font-weight:700; text-decoration:none; }
        .tracking-history-table a:hover { color:#531f00 !important; text-decoration:underline; }
        .tracking-history-table img { max-width:26px; height:auto; vertical-align:middle; }

        .tracking-progress-overlay { position:fixed; z-index:9999; inset:0; display:flex; align-items:center; justify-content:center; background:rgba(55,29,15,.42); backdrop-filter:blur(3px); }
        .tracking-progress-box { display:flex; align-items:center; gap:13px; padding:17px 22px; border:1px solid #eadfd7; border-radius:12px; background:#fff; color:#54382a; font-size:13px; font-weight:600; box-shadow:0 12px 35px rgba(83,31,0,.16); }
        .tracking-progress-box img { width:32px; height:32px; }

        footer #footer2 { padding:15px 18px; background:#531f00 !important; }
        footer #footer2 p { margin:0; color:rgba(255,255,255,.82) !important; font-size:11px; line-height:1.5; }

        @media (max-width:767px) {
            .navbar.navbar-dark { padding:10px 15px; }
            .navbar .navbar-brand { gap:10px; }
            .navbar .navbar-brand img { width:48px; height:48px; }
            .navbar .navbar-brand b { font-size:18px !important; }
            .tracking-page-shell { padding:25px 13px 32px; }
            .tracking-page-heading { margin-bottom:20px; }
            .tracking-page-heading h1 { font-size:23px; }
            .tracking-card-header { padding:17px 18px; }
            .tracking-card-body { padding:19px; }
            .tracking-actions { display:grid; grid-template-columns:1fr 1fr; }
            .tracking-actions .tracking-primary { grid-column:1 / -1; }
            .tracking-button { width:100%; }
            .tracking-details-view tbody { grid-template-columns:minmax(0,1fr); gap:9px; }
            .tracking-details-view tr { grid-template-columns:minmax(105px,38%) minmax(0,1fr); }
            .tracking-details-view th,.tracking-details-view td { padding:10px 11px !important; }
        }
        @media (max-width:420px) {
            .tracking-page-shell { padding:22px 10px 28px; }
            .tracking-actions { grid-template-columns:1fr; }
            .tracking-actions .tracking-primary { grid-column:auto; }
            .tracking-card-body { padding:16px; }
            header .container-fluid { padding-right:12px; padding-left:12px; }
            header .footerlinks { font-size:11px; }
        }
        @media (prefers-reduced-motion:reduce) {
            .tracking-input.form-control,.tracking-captcha-refresh,.tracking-button { transition:none; }
            .tracking-button:hover { transform:none; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" ScriptMode="Release">
    </asp:ScriptManager>

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
            <main class="tracking-page-shell">
                <div class="container-fluid tracking-container">
                    <div class="tracking-page-heading">
                        <h1>Track Your Grievance</h1>
                        <p>Check the current status and action history using your PGC number.</p>
                    </div>

                    <asp:Panel ID="Panel1" runat="server" CssClass="tracking-search-panel">
                        <div class="card tracking-card tracking-search-card">
                            <div class="card-header tracking-card-header">
                                <div class="tracking-card-heading">
                                    <span class="tracking-step-tag">Grievance Services</span>
                                    <h2>Track Grievance</h2>
                                    <p>Enter the 14-character PGC number and complete the CAPTCHA verification.</p>
                                </div>
                                <asp:HiddenField ID="hidCSRF" runat="server" />
                            </div>
                            <div class="card-body tracking-card-body">
                                    <div class="form-group">
                                        <div class="row">
                                            <div class="col-12">
                                                <asp:Label ID="Label2" runat="server" CssClass="tracking-label" AssociatedControlID="txt_PGCNo" Text="PGC Number / ಪಿಜಿಸಿ ಸಂಖ್ಯೆ"></asp:Label>
                                                <div class="form-group">
                                                    <asp:TextBox ID="txt_PGCNo" CssClass="form-control tracking-input" runat="server" placeholder="Enter your 14-character PGC number" AutoCompleteType="Disabled" ValidationGroup="VGroup1" MaxLength="14" TextMode="SingleLine"></asp:TextBox>
                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Enter PGC No." ControlToValidate="txt_PGCNo" Display="None" ValidationGroup="VGroup1" ForeColor="Red"></asp:RequiredFieldValidator>
                                                    <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator1_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator1_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator1">
                                                    </ajaxToolkit:ValidatorCalloutExtender>
                                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="Special Characters not Allowd" ControlToValidate="txt_PGCNo" ValidationGroup="VGroup1" SetFocusOnError="True" Display="None" ForeColor="Red" ValidationExpression="[a-zA-Z0-9]+$"></asp:RegularExpressionValidator>
                                                    <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator1_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator1_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator1">
                                                    </ajaxToolkit:ValidatorCalloutExtender>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                        <div class="tracking-captcha-row">
                                            <asp:Image ID="Image1" runat="server" CssClass="tracking-captcha-image" Width="140" Height="45" AlternateText="CAPTCHA verification image" ImageUrl="~/Captcha.aspx" />
                                            <asp:ImageButton ID="ImageButton2" runat="server" CssClass="tracking-captcha-refresh" CausesValidation="False" ValidationGroup="VGroup1" Width="40" Height="45" AlternateText="Refresh CAPTCHA" ImageUrl="~/Imgs/refresh.jpg" />
                                        </div>
                                    </div>

                                    <div class="row">
                                        <div class="col-12">
                                            <asp:Label ID="Label3" runat="server" CssClass="tracking-label" AssociatedControlID="txt_Captcha" Text="CAPTCHA Code / ಕ್ಯಾಪ್ಚಾ ಕೋಡ್"></asp:Label>
                                            <div class="form-group">
                                                <asp:TextBox ID="txt_Captcha" CssClass="form-control tracking-input" runat="server" placeholder="Enter the code shown above" AutoCompleteType="Disabled" ValidationGroup="VGroup1"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Enter Captcha" ControlToValidate="txt_Captcha" Display="None" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup1"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator2_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator2_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator2">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ErrorMessage="Special Character not Allowed" ControlToValidate="txt_Captcha" Display="None" ForeColor="Red" SetFocusOnError="True" ValidationExpression="[a-zA-Z0-9]+$" ValidationGroup="VGroup1"></asp:RegularExpressionValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator2_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator2_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator2">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="tracking-actions">
                                        <asp:Button ID="Cmd_Submit" CssClass="btn btn-primary tracking-button tracking-primary" runat="server" Text="Track Status" ValidationGroup="VGroup1" OnClick="Cmd_Submit_Click" />
                                        <asp:Button ID="Cmd_Close" CssClass="btn btn-light tracking-button tracking-secondary" runat="server" Text="Close" OnClick="Cmd_Close_Click" />
                                        <asp:LinkButton ID="Link_Print" CssClass="btn btn-light tracking-button tracking-print" runat="server" OnClick="Link_Print_Click">Print Page</asp:LinkButton>
                                    </div>
                                    <asp:UpdateProgress ID="updProgress" AssociatedUpdatePanelID="UpdatePanel1" runat="server">
                                        <ProgressTemplate>
                                            <div class="tracking-progress-overlay">
                                                <div class="tracking-progress-box">
                                                    <img alt="Processing" src="Imgs/waiting.gif" />
                                                    <span>Processing your request...</span>
                                                </div>
                                            </div>
                                        </ProgressTemplate>
                                    </asp:UpdateProgress>
                                </div>
                            </div>
                        </asp:Panel>
                    </asp:Panel>

                    <asp:Panel ID="Panel2" runat="server" CssClass="tracking-results-panel">
                        <div class="card tracking-card tracking-results-card">
                            <div class="card-header tracking-card-header tracking-results-heading">
                                <h2>Grievance Details</h2>
                                <p>Review the information recorded for this PGC number and the action history updated by the concerned offices.</p>
                            </div>
                            <div class="card-body tracking-card-body">
                                    <section class="tracking-section">
                                        <h3 class="tracking-section-heading">Grievance Overview</h3>
                                        <div class="tracking-details-responsive">
                                             <asp:DetailsView ID="DetailsView1" CssClass="tracking-details-view" runat="server" AutoGenerateRows="False" DataKeyNames="PGC NO" DataSourceID="SqlDataSource1" CellPadding="4" ForeColor="#333333" GridLines="None" >
                                                 <AlternatingRowStyle BackColor="White" />
                                                 <CommandRowStyle BackColor="#D1DDF1" Font-Bold="True" />
                                                 <EditRowStyle BackColor="#2461BF" />
                                                 <FieldHeaderStyle BackColor="#DEE8F5" Font-Bold="True" />
                                                 <Fields>
                                                     <asp:BoundField DataField="State Name" HeaderText="State Name" SortExpression="State Name" />
                                                     <asp:BoundField DataField="District Name" HeaderText="District Name" SortExpression="District Name" />
                                                     <asp:BoundField DataField="Taluk Name" HeaderText="Taluk Name" SortExpression="Taluk Name" />
                                                     <asp:BoundField DataField="PGC NO" HeaderText="PGC NO" ReadOnly="True" SortExpression="PGC NO" />
                                                     <asp:BoundField DataField="PGC Name" HeaderText="PGC Name" SortExpression="PGC Name" />
                                                     <asp:BoundField DataField="PGC Date" HeaderText="PGC Date" ReadOnly="True" SortExpression="PGC Date" />
                                                     <asp:BoundField DataField="Subject" HeaderText="Subject" SortExpression="Subject" />
                                                     <asp:HyperLinkField DataNavigateUrlFields="pgc no" DataNavigateUrlFormatString="~/PGCOfficers/ImgLetter.aspx?pgc_no={0}" 
                                                      HeaderText="Letter Image" Target="_blank" Text="Letter Image" />
                                                     <asp:BoundField DataField="Action Dept" HeaderText="Action Dept" SortExpression="Action Dept" />
                                                     <asp:BoundField DataField="Office Name" HeaderText="Office Name" SortExpression="Office Name" />
                                                     <asp:BoundField DataField="Action Taken Details" HeaderText="Action Taken Details" ReadOnly="True" SortExpression="Action Taken Details" />
                                                     <asp:BoundField DataField="Category" HeaderText="Category" SortExpression="Category" />
                                                     <asp:BoundField DataField="PGC Status" HeaderText="PGC Status" ReadOnly="True" SortExpression="PGC Status" />
                                                     <asp:BoundField DataField="Closed Date" HeaderText="Closed Date" ReadOnly="True" SortExpression="Closed Date" />
                                                 </Fields>
                                                 <FooterStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                                                 <HeaderStyle BackColor="#507CD1" Font-Bold="True" ForeColor="White" />
                                                 <PagerStyle BackColor="#2461BF" ForeColor="White" HorizontalAlign="Center" />
                                                 <RowStyle BackColor="#EFF3FB" />
                                             </asp:DetailsView>
                                             <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Track_Grievance_Grid" SelectCommandType="StoredProcedure">
                                                 <SelectParameters>
                                                     <asp:ControlParameter ControlID="txt_PGCNo" DefaultValue="0" Name="Pgcno" PropertyName="Text" Type="String" />
                                                 </SelectParameters>
                                             </asp:SqlDataSource>
                                        </div>
                                    </section>

                                    <section class="tracking-section">
                                        <h3 class="tracking-section-heading">Action History</h3>
                                        <div class="tracking-history-responsive">
                                            <asp:GridView ID="GridView1" CssClass="tracking-history-table" runat="server" AllowPaging="True" AutoGenerateColumns="False" CellPadding="4" DataSourceID="SqlDataSource2" ForeColor="#333333" GridLines="None" OnRowDataBound="GridView1_RowDataBound">
                                                <AlternatingRowStyle BackColor="White" />
                                                <Columns>
                                                    <asp:BoundField DataField="PGC_No" HeaderText="PGC_No" ReadOnly="True" SortExpression="PGC_No" />
                                                    <asp:BoundField DataField="SLNo" HeaderText="SLNo" ReadOnly="True" SortExpression="SLNo" />
                                                    <asp:BoundField DataField="Action_taken" HeaderText="Action_taken" ReadOnly="True" SortExpression="Action_taken" />
                                                    <asp:BoundField DataField="scanned_image_Path" HeaderText="scanned_image_Path" ReadOnly="True" SortExpression="scanned_image_Path" />
                                                    <asp:BoundField DataField="scanned_image_Type" HeaderText="scanned_image_Type" ReadOnly="True" SortExpression="scanned_image_Type" />
                                                    <asp:TemplateField HeaderText="Scanned Letter">
                                                      <ItemTemplate>
                                                        <asp:HyperLink ID="HyperLink2" runat="server"></asp:HyperLink>
                                                      </ItemTemplate>
                                                   </asp:TemplateField>
                                                    <asp:BoundField DataField="Action_By" HeaderText="Action By" ReadOnly="True" />
                                                </Columns>
                                                <EditRowStyle BackColor="#7C6F57" />
                                                <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                                                <RowStyle BackColor="#E3EAEB" />
                                                <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                                                <SortedAscendingCellStyle BackColor="#F8FAFA" />
                                                <SortedAscendingHeaderStyle BackColor="#246B61" />
                                                <SortedDescendingCellStyle BackColor="#D4DFE1" />
                                                <SortedDescendingHeaderStyle BackColor="#15524A" />
                                            </asp:GridView>   
                                            <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="PGC_ActionHistory_Grid" SelectCommandType="StoredProcedure">
                                                <SelectParameters>
                                                    <asp:ControlParameter ControlID="txt_PGCNo" DefaultValue="0" Name="Pgcno" PropertyName="Text" Type="String" />
                                                </SelectParameters>
                                            </asp:SqlDataSource>
                                        </div>
                                    </section>
                                </div>
                            </div>
                        </asp:Panel>
                </div>
            </main>

        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="ImageButton2" />
            <asp:PostBackTrigger ControlID="Cmd_Submit" />
            <asp:PostBackTrigger ControlID="Link_Print" />
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>
