<%@ Page Title="" Language="C#" MasterPageFile="~/MainSite.Master" AutoEventWireup="true" CodeBehind="SendGrievance.aspx.cs" Inherits="PGCAPP_New.SendGrievance" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">
        body { background:#faf7f4; color:#33251f; font-family:"Segoe UI",Arial,sans-serif; }

        /* Shared brown theme from Login.aspx and MainSite.Master. */
        .navbar.navbar-dark {
            background:linear-gradient(110deg,#762b00 0%,#8b3b0c 100%) !important;
            padding:13px 4%; box-shadow:0 3px 14px rgba(83,31,0,.18);
        }
        .navbar .navbar-brand { display:inline-flex; align-items:center; gap:15px; margin:0; white-space:normal; }
        .navbar .navbar-brand img { width:58px; height:58px; object-fit:contain; background:#fff; border-radius:12px; padding:5px; }
        .navbar .navbar-brand b { color:#fff; font-size:23px !important; font-weight:650; letter-spacing:.1px; line-height:1.25; }
        header .container-fluid { background:#531f00 !important; padding:8px 4%; }
        header .container-fluid p { margin:0; }
        header .footerlinks { color:rgba(255,255,255,.9) !important; font-size:13px; font-weight:600; text-decoration:none; padding:5px 2px; transition:color .2s ease; }
        header .footerlinks:hover { color:#ffd800 !important; }

        .grievance-page-shell {
            position:relative; min-height:62vh; overflow:hidden; padding:38px 22px 54px;
            background:
                radial-gradient(circle at 8% 12%,rgba(118,43,0,.07) 0,rgba(118,43,0,0) 29%),
                radial-gradient(circle at 94% 88%,rgba(83,31,0,.06) 0,rgba(83,31,0,0) 26%),#faf7f4;
        }
        .grievance-container { max-width:1480px; margin:0 auto; }
        .grievance-page-heading { margin:0 auto 27px; }
        .grievance-page-heading h1 { margin:0 0 7px; color:#531f00; font-size:27px; font-weight:700; letter-spacing:-.4px; }
        .grievance-page-heading p { margin:0; color:#83736a; font-size:13px; line-height:1.6; }
        .grievance-grid { align-items:flex-start; row-gap:24px; }

        /* Center the OTP-only view; show the two-column layout after OTP verification. */
        .grievance-grid:not(:has(.details-card)) .otp-column { flex:0 0 100%; max-width:560px; margin-right:auto; margin-left:auto; }
        .grievance-grid:not(:has(.details-card)) .grievance-details-column { display:none; }

        .grievance-card {
            height:100%; overflow:hidden; border:1px solid #eadfd7; border-radius:16px;
            background:#fff; box-shadow:0 16px 42px rgba(83,31,0,.10);
        }
        .grievance-card-header { padding:18px 22px; border-bottom:1px solid #eee3dc; background:#fbf5f0; }
        .grievance-card-header h5 { margin:0; color:#531f00; font-size:16px; font-weight:700; letter-spacing:-.1px; }
        .grievance-card-body { padding:24px; }
        .grievance-card .form-group { margin-bottom:14px; }
        .grievance-card label,
        .grievance-card .card-body span[id^="Label"] {
            display:block; margin-bottom:7px; color:#54382a; font-size:12px; font-weight:700; line-height:1.5;
        }
        .grievance-card .form-control {
            width:100%; min-height:44px; padding:9px 12px; border:1px solid #e2d8d1;
            border-radius:9px; background-color:#fdfbf9; color:#33251f; font-size:13px;
            box-shadow:none; transition:border-color .2s ease,box-shadow .2s ease,background .2s ease;
        }
        .grievance-card .form-control:focus {
            border-color:#9a5935; background-color:#fff; outline:0; box-shadow:0 0 0 3px rgba(118,43,0,.12);
        }
        .grievance-card .form-control::placeholder { color:#aa9c93; }
        .grievance-card .form-control:disabled,
        .grievance-card .form-control[disabled] { background:#f2eeeb; color:#84766e; cursor:not-allowed; opacity:1; }
        .grievance-card textarea.form-control { min-height:128px; resize:vertical; }
        .grievance-card input[type="file"] {
            min-height:48px; padding:9px; border:1px dashed #d9c8bb; border-radius:9px; background:#fbf8f5; font-size:12px;
        }

        .otp-card .card-body { padding:25px; }
        .otp-card .btn { width:100%; }
        .otp-card img[id$="img_captcha"] {
            display:block; max-width:100%; height:45px; object-fit:contain; border:1px solid #eadfd7; border-radius:6px; background:#fff;
        }
        .otp-card input[type="image"] {
            display:inline-block; width:38px !important; height:38px !important; padding:5px; border:1px solid #e4d7ce;
            border-radius:8px; background:#fff; object-fit:contain; cursor:pointer;
        }
        .otp-card input[type="image"]:hover { border-color:#c79e84; background:#fbf0e8; }

        .grievance-action-button {
            min-height:43px; padding:9px 18px; border-radius:9px !important; font-size:13px !important;
            font-weight:700 !important; letter-spacing:.2px; transition:transform .15s ease,box-shadow .2s ease,background .2s ease;
        }
        .grievance-action-button:hover { transform:translateY(-1px); }
        .grievance-submit, .grievance-otp-submit {
            border-color:#762b00 !important; background:#762b00 !important; color:#fff !important;
            box-shadow:0 7px 16px rgba(118,43,0,.18);
        }
        .grievance-submit:hover, .grievance-submit:focus,
        .grievance-otp-submit:hover, .grievance-otp-submit:focus {
            border-color:#531f00 !important; background:#531f00 !important; box-shadow:0 9px 20px rgba(83,31,0,.23);
        }
        .grievance-cancel { border:1px solid #e3d9d2 !important; background:#fff !important; color:#725a4c !important; }
        .grievance-cancel:hover, .grievance-cancel:focus { border-color:#d3b9a8 !important; background:#fbf5f0 !important; color:#531f00 !important; }
        .grievance-actions { align-items:center; justify-content:center; margin-top:12px; }
        .grievance-actions .btn { width:100%; }

        .grievance-progress-overlay {
            position:fixed; z-index:9999; inset:0; display:flex; align-items:center; justify-content:center;
            background:rgba(55,29,15,.42); backdrop-filter:blur(3px);
        }
        .grievance-progress-box {
            display:flex; align-items:center; gap:13px; padding:17px 22px; border:1px solid #eadfd7;
            border-radius:12px; background:#fff; color:#54382a; font-size:13px; font-weight:600;
            box-shadow:0 12px 35px rgba(83,31,0,.16);
        }
        .grievance-progress-box img { width:32px; height:32px; }
        footer #footer2 { padding:15px 18px; background:#531f00 !important; }
        footer #footer2 p { margin:0; color:rgba(255,255,255,.82) !important; font-size:11px; line-height:1.5; }

        @media (max-width:991px) {
            .grievance-page-shell { padding:30px 16px 40px; }
            .grievance-card-body { padding:21px; }
        }
        @media (max-width:767px) {
            .navbar.navbar-dark { padding:10px 15px; }
            .navbar .navbar-brand { gap:10px; }
            .navbar .navbar-brand img { width:48px; height:48px; }
            .navbar .navbar-brand b { font-size:18px !important; }
            .grievance-page-shell { padding:25px 13px 32px; }
            .grievance-page-heading { margin-bottom:20px; }
            .grievance-page-heading h1 { font-size:23px; }
            .grievance-card-header { padding:16px 18px; }
            .grievance-card-body, .otp-card .card-body { padding:19px; }
        }
        @media (max-width:420px) {
            .grievance-card .row > [class*="col-"] { margin-bottom:5px; }
            .grievance-actions > [class*="col-"] { flex:0 0 50%; max-width:50%; }
            header .container-fluid { padding-right:12px; padding-left:12px; }
            header .footerlinks { font-size:11px; }
        }
        @media (prefers-reduced-motion:reduce) {
            .grievance-card .form-control, .grievance-action-button { transition:none; }
            .grievance-action-button:hover { transform:none; }
        }
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" ScriptMode="Release">
    </asp:ScriptManager>

    <asp:UpdateProgress ID="updProgress" AssociatedUpdatePanelID="UpdatePanel1" runat="server">
        <ProgressTemplate>
            <div class="grievance-progress-overlay">
                <div class="grievance-progress-box">
                    <img alt="Processing" src="Imgs/waiting.gif" />
                    <span>Processing your request...</span>
                </div>
            </div>
        </ProgressTemplate>
    </asp:UpdateProgress>

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>
           
                <div class="container-fluid grievance-container grievance-page-shell">
                    <div class="grievance-page-heading">
                        <h1>Submit a Grievance</h1>
                        <p>Verify your mobile number and provide the details of your grievance below.</p>
                    </div>
                    <div class="row grievance-grid">
                        <div class="col-12 col-lg-4 otp-column">
                            <br />
                            <asp:Panel ID="Panel1" runat="server">
                                 <div class="card grievance-card otp-card">
                                <div class="card-header grievance-card-header">
                                    <h5>OTP Verification</h5>
                                    <asp:HiddenField ID="hidCSRF" runat="server" />
                                </div>
                                <div class="card-body grievance-card-body">
                                    <div class="form-group">
                                    <div class="row">
                                       <div class="col-12">
                                            <asp:Label ID="Label13" runat="server" Text="Mobile No./ಮೊಬೈಲ್ ಸಂಖ್ಯೆ:"></asp:Label>
                                          <div class="form-group">    
                                             <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txt_OTPMobile" Display="None" ErrorMessage="Enter 10- Digit Mobile No." SetFocusOnError="True" ValidationGroup="VGroup1" ForeColor="Red"></asp:RequiredFieldValidator>
                                             <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txt_OTPMobile"
                                                        ErrorMessage="Check Mobile No" ForeColor="Red" ValidationExpression="^[7-9][0-9]{9}$"
                                                        ValidationGroup="VGroup1" Display="None" SetFocusOnError="True"></asp:RegularExpressionValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator1_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator1_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator1">
                                              </ajaxToolkit:ValidatorCalloutExtender>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator1_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator1_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator1">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                                <asp:TextBox ID="txt_OTPMobile" class="form-control" runat="server" placeholder="10 Digit Mobile No." AutoCompleteType="Disabled" ValidationGroup="VGroup1" MaxLength="10" TextMode="Number"></asp:TextBox>
                                          </div>
                                         </div>  
                                      </div>     
                                    </div>

                                    <div class="form-group">
                                        <div class="row">
                                            
                                            <div class="col-4">
                                                <asp:Button ID="cmd_GetOTP" CssClass="btn btn-primary btn-sm grievance-action-button grievance-otp-submit" runat="server" Text="Get OTP" ValidationGroup="VGroup1" OnClick="cmd_GetOTP_Click" />
                                            </div>
                                            <div class="col-8">
                                                <asp:Label ID="Label14" runat="server" ForeColor="Red"></asp:Label>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="form-group">
                                         <div class="row">
                                        <div class="col-12">
                                            <asp:Label ID="Label4" runat="server" Text="OTP Here /ಒಟಿಪಿ ಇಲ್ಲಿ"></asp:Label>
                                            <div class="form-group">
                                               <asp:TextBox ID="txt_OTPValidate" class="form-control" runat="server" placeholder="OTP Here" AutoCompleteType="Disabled" ValidationGroup="VGroup2" TextMode="Number"></asp:TextBox>
                                                 <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Enter OTP Here" ControlToValidate="txt_OTPValidate" Display="None" SetFocusOnError="True" ValidationGroup="VGroup2"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator2_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator2_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator2">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                    </div>

                                    </div>
                                    

                                    <div class="form-group">
                                        <div class="row">
                                            <div class="col-2">
                                               
                                            </div>
                                            <div class="col-6">
                                                <asp:Image ID="img_captcha" runat="server" Width="140" Height="45" ImageUrl="~/Captcha.aspx" ValidationGroup="VGroup55" />
                                                <%-- <asp:Image ID="img_captcha" runat="server" Width="140" Height="45"  ValidationGroup="VGroup55" />--%>
                                                
                                            </div>
                                            <div class="col-4">
                                                <asp:ImageButton ID="ImageButton1" runat="server" CausesValidation="false" ValidationGroup="VGroup55" Width="40" Height="45" ImageUrl="~/Imgs/refresh.jpg" />
                                            </div>
                                        </div>
                                    </div>




                                      <div class="row">
                                        <div class="col-12">
                                            <asp:Label ID="Label1" runat="server" Text="Captcha Here /ಕ್ಯಾಪ್ಚಾ ಕೋಡ್"></asp:Label>
                                            <div class="form-group">
                                               <asp:TextBox ID="txt_OTPCaptcha" class="form-control" runat="server" placeholder="Captcha Here" AutoCompleteType="Disabled" ValidationGroup="VGroup2"></asp:TextBox>
                                               <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Enter Captcha" ControlToValidate="txt_OTPCaptcha" Display="None" SetFocusOnError="True" ValidationGroup="VGroup2"></asp:RequiredFieldValidator>
                                                <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator3_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator3_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator3">
                                                </ajaxToolkit:ValidatorCalloutExtender>
                                            </div>
                                        </div>
                                      </div>

                                   

                                    <div class="form-group">
                                        <div class="row">
                                            <div class="col-4">
                                            </div>
                                            <div class="col-5">
                                                <asp:Button ID="cmd_VerifyOTP" CssClass="btn btn-primary btn-sm grievance-action-button grievance-otp-submit"  runat="server" Text="Verify OTP" ValidationGroup="VGroup2" OnClick="cmd_VerifyOTP_Click" />
                                            </div>
                                            <div class="col-3">
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            </asp:Panel>
                           
                            <br />
                        </div>
                        <div class="col-12 col-lg-8 grievance-details-column">
                            <br />
                             <asp:Panel ID="Panel2" runat="server">
                                   <div class="card grievance-card details-card">
                                <div class="card-header grievance-card-header">
                                    <h5>Fill Grievance Details</h5>
                                </div>
                                <div class="card-body grievance-card-body">

                                    <div class="row">
                                       <div class="col-6">
                                           <asp:Label ID="Label2" runat="server" Text="State/ ರಾಜ್ಯ:"></asp:Label>
                                          <div class="form-group">    
                                             <asp:DropDownList ID="DDL_State"  CssClass ="form-control" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="State_name_Eng" DataValueField="State_code" OnSelectedIndexChanged="LocationSelectionChanged" ValidationGroup="VGroup3"></asp:DropDownList>
                                              <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="State_Combo_Qry" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
                                              <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="DDL_State" Display="None" ErrorMessage="Select State" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                              <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator4_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator4_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator4">
                                              </ajaxToolkit:ValidatorCalloutExtender>
                                          </div>
                                         </div>  
                                        <div class="col-6">
                                          <asp:Label ID="Label3" runat="server" Text="District/ ಜಿಲ್ಲೆ:"></asp:Label> 
                                          <div class="form-group">    
                                             <asp:DropDownList ID="DDL_District"  CssClass ="form-control" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource2" DataTextField="district_name_Eng" DataValueField="district_code" OnSelectedIndexChanged="LocationSelectionChanged" ValidationGroup="VGroup3"></asp:DropDownList>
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
                                    </div>
                                    <div class="row">
                                       <div class="col-6">
                                           <asp:Label ID="Label5" runat="server" Text="Taluk/ ತಾಲ್ಲೂಕು:"></asp:Label>
                                          <div class="form-group">    
                                             <asp:DropDownList ID="DDL_Taluk"  CssClass ="form-control" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource3" DataTextField="taluk_name_eng" DataValueField="taluk_code" ValidationGroup="VGroup3"></asp:DropDownList>
                                              <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:PGCCon %>" SelectCommand="Taluk_Combo_Qry" SelectCommandType="StoredProcedure">
                                                  <SelectParameters>
                                                      <asp:ControlParameter ControlID="DDL_State" DefaultValue="0" Name="Scode" PropertyName="SelectedValue" Type="String" />
                                                      <asp:ControlParameter ControlID="DDL_District" DefaultValue="0" Name="dcode" PropertyName="SelectedValue" Type="String" />
                                                  </SelectParameters>
                                              </asp:SqlDataSource>
                                              <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="DDL_Taluk" Display="None" ErrorMessage="Select Taluk" ForeColor="Red" InitialValue="0" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                              <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator6_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator6_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator6">
                                              </ajaxToolkit:ValidatorCalloutExtender>
                                          </div>
                                         </div>  
                                        <div class="col-6">
                                            <asp:Label ID="Label6" runat="server" Text="Gram Panchayat/ ಗ್ರಾಮ ಪಂಚಾಯಿತಿ:"></asp:Label>
                                                <asp:DropDownList ID="DDL_Panchayat"
                                                    CssClass="form-control"
                                                    runat="server"
                                                    AutoPostBack="True"
                                                    DataSourceID="SqlDataSource4"
                                                    DataTextField="Panchayat_name_eng"
                                                    DataValueField="Panchayat_code"
                                                    ValidationGroup="VGroup3">
                                                </asp:DropDownList>

                                                <asp:SqlDataSource ID="SqlDataSource4"
                                                    runat="server"
                                                    ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                                    SelectCommand="Panchayat_Combo_Qry"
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
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                         </div>  
                                    </div>

                                    <div class="row">
                                       <div class="col-6">
                                           <asp:Label ID="Label7" runat="server" Text="Village/ ಗ್ರಾಮ:"></asp:Label>
                                          <div class="form-group">    
                                             <asp:DropDownList ID="DDL_Village"  CssClass ="form-control" runat="server" DataSourceID="SqlDataSource5" DataTextField="Village_name_eng" DataValueField="Village_code" ValidationGroup="VGroup3"></asp:DropDownList>
                                              <asp:SqlDataSource ID="SqlDataSource5"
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
                                              <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator8_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator8_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator8">
                                              </ajaxToolkit:ValidatorCalloutExtender>
                                          </div>
                                         </div>  
                                        <div class="col-6">
                                           <asp:Label ID="Label8" runat="server" Text="Mobile No. /ಮೊಬೈಲ್ ಸಂಖ್ಯೆ:"></asp:Label> 
                                          <div class="form-group">    
                                            <asp:TextBox ID="txt_GreMobile" CssClass="form-control" runat="server" AutoCompleteType="Disabled" MaxLength="10" TextMode="Number" ValidationGroup="VGroup3" ></asp:TextBox>
                                          </div>
                                         </div>  
                                    </div>

                                    <div class="row">
                                        <div class="col-6">
                                            <asp:Label ID="Label15" runat="server" Text="Scheme/ ಯೋಜನೆ:"></asp:Label>
                                            <div class="form-group">    
                                                <asp:DropDownList ID="DDL_Scheme"
                                                    runat="server"
                                                    CssClass="form-control"
                                                    DataSourceID="SqlDataSource6"
                                                    DataTextField="Scheme_Name"
                                                    DataValueField="Scheme_ID"
                                                    AutoPostBack="True"
                                                    OnSelectedIndexChanged="DDL_Scheme_SelectedIndexChanged"
                                                    OnDataBound="DDL_Scheme_DataBound"
                                                    ValidationGroup="VGroup3">
                                                </asp:DropDownList>
                                                <asp:SqlDataSource ID="SqlDataSource6"
                                                    runat="server"
                                                    ConnectionString="<%$ ConnectionStrings:PGCCon %>"
                                                    SelectCommand="
                                                        SELECT Scheme_ID, Scheme_Name
                                                        FROM Scheme_Mast
                                                        WHERE State_Code = @Scode
                                                          AND District_Code = @Dcode
                                                          AND Is_Active = 1
                                                        ORDER BY Display_Order, Scheme_Name">
                                                    <SelectParameters>
                                                        <asp:ControlParameter ControlID="DDL_State"
                                                            Name="Scode" PropertyName="SelectedValue"
                                                            Type="String" />
                                                        <asp:ControlParameter ControlID="DDL_District"
                                                            Name="Dcode" PropertyName="SelectedValue"
                                                            Type="String" />
                                                    </SelectParameters>
                                                </asp:SqlDataSource>
                                            </div>
                                        </div>
                                        <div class="col-6">
                                            <asp:Panel ID="pnlSchemeIssue" runat="server" Visible="false">
                                                <div class="row">
                                                    <div class="col-6">
                                                        <asp:Label ID="Label16" runat="server"
                                                            Text="Related Issue / ಸಂಬಂಧಿತ ಸಮಸ್ಯೆ:">
                                                        </asp:Label>

                                                        <div class="form-group">
                                                            <asp:DropDownList ID="DDL_SchemeIssue"
                                                                runat="server"
                                                                CssClass="form-control"
                                                                Enabled="false">
                                                                <asp:ListItem Value="0">
                                                                    -- Select Related Issue --
                                                                </asp:ListItem>
                                                            </asp:DropDownList>
                                                        </div>
                                                    </div>
                                                </div>
                                            </asp:Panel>
                                        </div>
                                    </div>

                                   <div class="row">
                                       <div class="col-6">
                                           <asp:Label ID="Label9" runat="server" Text="Date/ ದಿನಾಂಕ:"></asp:Label>
                                          <div class="form-group">    
                                             <asp:TextBox ID="txt_GreDate" CssClass="form-control" runat="server" ValidationGroup="VGroup3" ></asp:TextBox>
                                          </div>
                                         </div>  
                                        <div class="col-6">
                                           <asp:Label ID="Label10" runat="server" Text="Applicant Name /ಅರ್ಜಿದಾರರ ಹೆಸರು:"></asp:Label> 
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="txt_Gname" Display="None" ErrorMessage="Enter Name" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                            <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator9_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator9_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator9">
                                            </ajaxToolkit:ValidatorCalloutExtender>
                                            <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txt_Gname" Display="None" ErrorMessage="Special Characters not Allowed." ForeColor="Red" SetFocusOnError="True" ValidationExpression="[^@='!$%&amp;*()_;:&lt;&gt;?/{}~|\\`]+$" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                            <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator2_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator2_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator2">
                                            </ajaxToolkit:ValidatorCalloutExtender>
                                          <div class="form-group">    
                                            <asp:TextBox ID="txt_Gname" CssClass="form-control" runat="server" AutoCompleteType="Disabled" ValidationGroup="VGroup3"  ></asp:TextBox>
                                          </div>
                                         </div>  
                                    </div>
                                   <div class="row">
                                       <div class="col-12">
                                           <asp:Label ID="Label11" runat="server" Text="Subject/ ವಿಷಯ:"></asp:Label>
                                           <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" ControlToValidate="txt_Subject" Display="None" ErrorMessage="Enter Subject" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                           <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator10_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator10_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator10">
                                           </ajaxToolkit:ValidatorCalloutExtender>
                                           <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="txt_Subject" Display="None" ErrorMessage="Special Characters not Allowed." ForeColor="Red" SetFocusOnError="True" ValidationExpression="[^@='!$%&amp;*()_;:&lt;&gt;?/{}~|\\`]+$" ValidationGroup="VGroup3"></asp:RegularExpressionValidator>
                                           <ajaxToolkit:ValidatorCalloutExtender ID="RegularExpressionValidator3_ValidatorCalloutExtender" runat="server" BehaviorID="RegularExpressionValidator3_ValidatorCalloutExtender" TargetControlID="RegularExpressionValidator3">
                                           </ajaxToolkit:ValidatorCalloutExtender>
                                          <div class="form-group">    
                                             <asp:TextBox ID="txt_Subject" CssClass="form-control" runat="server" TextMode="MultiLine" ValidationGroup="VGroup3" ></asp:TextBox>
                                          </div>
                                         </div>  
                                    </div>
                                   <div class="row">
                                       <div class="col-12">
                                           <asp:Label ID="Label12" runat="server" Text="Upload Application Details(PDF format)/ ಅಪ್ಲಿಕೇಶನ್ ವಿವರಗಳನ್ನು ಅಪ್‌ಲೋಡ್ ಮಾಡಿ (ಪಿಡಿಎಫ್ ಸ್ವರೂಪ):"></asp:Label>
                                          <div class="form-group">    
                                              <asp:FileUpload ID="FileUpload1" runat="server" ValidationGroup="VGroup3" />
                                              <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" ControlToValidate="FileUpload1" Display="None" ErrorMessage="Upload pdf Files" ForeColor="Red" SetFocusOnError="True" ValidationGroup="VGroup3"></asp:RequiredFieldValidator>
                                              <ajaxToolkit:ValidatorCalloutExtender ID="RequiredFieldValidator11_ValidatorCalloutExtender" runat="server" BehaviorID="RequiredFieldValidator11_ValidatorCalloutExtender" TargetControlID="RequiredFieldValidator11">
                                              </ajaxToolkit:ValidatorCalloutExtender>
                                          </div>
                                         </div>  
                                    </div>
                                    <div class="row grievance-actions">
                                      <div class="col-3">
                                      </div>
                                      <div class="col-3">
                                           <asp:Button ID="Cmd_Save" CssClass="btn btn-primary btn-sm grievance-action-button grievance-submit" runat="server" Text="Submit" OnClick="Cmd_Save_Click" ValidationGroup="VGroup3" />
                                      </div>
                                      <div class="col-3">
                                          <asp:Button ID="Cmd_Close" CssClass="btn btn-light btn-sm grievance-action-button grievance-cancel" runat="server" Text="Close" ValidationGroup="VGroup4" OnClick="Cmd_Close_Click" />
                                      </div>
                                      <div class="col-3">                                       
                                      </div>  
                                    </div>
                                   
                                </div>
                            </div>
                             </asp:Panel>
                          

                            <br />
                        </div>
                    </div>
                </div>
            
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="ImageButton1" />
            <asp:PostBackTrigger ControlID="Cmd_Save" />
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>
