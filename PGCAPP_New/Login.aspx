<%@ Page Title="Login"
    Language="C#"
    MasterPageFile="~/MainSite.Master"
    AutoEventWireup="true"
    CodeBehind="Login.aspx.cs"
    Inherits="PGCAPP_New.Login" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="javascripts/SHA.js" type="text/javascript"></script>
    <script type="text/javascript">
        function Encryptpwd() {
            document.getElementById("<%= txt_PWD.ClientID %>").value =
                SHA512(
                    SHA512(document.getElementById("<%= txt_PWD.ClientID %>").value) +
                    document.getElementById("<%= hr.ClientID %>").value
                );

            document.getElementById("<%= hr.ClientID %>").value = "";
            return true;
        }
    </script>

    <style type="text/css">
        /* Login page */
        body {
            background: #f3f5f9;
            color: #1f2937;
            font-family: "Segoe UI", Arial, sans-serif;
        }

        /* The login page uses the existing public-site master page. */
        .navbar.navbar-dark {
            background: linear-gradient(110deg, #172b4d 0%, #233f68 100%) !important;
            padding: 13px 4%;
            box-shadow: 0 3px 14px rgba(15, 34, 60, .16);
        }

        .navbar .navbar-brand {
            display: inline-flex;
            align-items: center;
            gap: 15px;
            margin: 0;
            white-space: normal;
        }

        .navbar .navbar-brand img {
            width: 58px;
            height: 58px;
            object-fit: contain;
            background: #fff;
            border-radius: 12px;
            padding: 5px;
        }

        .navbar .navbar-brand b {
            color: #fff;
            font-size: 23px !important;
            font-weight: 650;
            letter-spacing: .1px;
            line-height: 1.25;
        }

        header .container-fluid {
            background: #10233f !important;
            padding: 8px 4%;
        }

        header .container-fluid p {
            margin: 0;
        }

        header .footerlinks {
            color: rgba(255,255,255,.88) !important;
            font-size: 13px;
            font-weight: 600;
            text-decoration: none;
            padding: 5px 2px;
            transition: color .2s ease;
        }

        header .footerlinks:hover {
            color: #f6c86a !important;
        }

        .login-page-shell {
            position: relative;
            overflow: hidden;
            padding: 54px 22px 60px;
            background:
                radial-gradient(circle at 7% 12%, rgba(48, 91, 146, .08) 0, rgba(48, 91, 146, 0) 28%),
                radial-gradient(circle at 95% 86%, rgba(31, 75, 130, .07) 0, rgba(31, 75, 130, 0) 25%),
                #f3f5f9;
        }

        .login-layout {
            position: relative;
            z-index: 1;
            display: grid;
            grid-template-columns: minmax(0, 1fr) minmax(390px, .82fr);
            max-width: 1040px;
            min-height: 570px;
            margin: 0 auto;
            overflow: hidden;
            background: #fff;
            border: 1px solid #e4e9f1;
            border-radius: 20px;
            box-shadow: 0 22px 60px rgba(26, 45, 75, .12);
        }

        .login-intro {
            position: relative;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            overflow: hidden;
            padding: 52px 46px 40px;
            color: #fff;
            background: linear-gradient(145deg, #1c3558 0%, #244c78 58%, #173451 100%);
        }

        .login-intro:before,
        .login-intro:after {
            position: absolute;
            content: "";
            border: 1px solid rgba(255,255,255,.10);
            border-radius: 50%;
            pointer-events: none;
        }

        .login-intro:before {
            width: 390px;
            height: 390px;
            right: -180px;
            top: -155px;
        }

        .login-intro:after {
            width: 310px;
            height: 310px;
            right: -115px;
            bottom: -170px;
        }

        .login-intro-content,
        .login-intro-footer {
            position: relative;
            z-index: 1;
        }

        .login-kicker {
            display: inline-flex;
            align-items: center;
            gap: 9px;
            margin-bottom: 30px;
            color: #dce8f7;
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 1.5px;
            text-transform: uppercase;
        }

        .login-kicker:before {
            display: inline-block;
            width: 25px;
            height: 2px;
            background: #f0c46a;
            content: "";
        }

        .login-intro h1 {
            max-width: 410px;
            margin: 0 0 18px;
            color: #fff;
            font-size: 36px;
            font-weight: 700;
            line-height: 1.2;
            letter-spacing: -.7px;
        }

        .login-intro-lead {
            max-width: 405px;
            margin: 0;
            color: rgba(255,255,255,.78);
            font-size: 15px;
            line-height: 1.8;
        }

        .login-benefits {
            display: grid;
            gap: 18px;
            margin-top: 42px;
        }

        .login-benefit {
            display: flex;
            align-items: flex-start;
            gap: 13px;
            color: rgba(255,255,255,.91);
            font-size: 13px;
            line-height: 1.55;
        }

        .login-benefit-mark {
            display: inline-flex;
            flex: 0 0 26px;
            align-items: center;
            justify-content: center;
            width: 26px;
            height: 26px;
            border: 1px solid rgba(255,255,255,.25);
            border-radius: 8px;
            color: #f5d28a;
            font-size: 14px;
            font-weight: 700;
        }

        .login-intro-footer {
            margin-top: 45px;
            padding-top: 19px;
            border-top: 1px solid rgba(255,255,255,.16);
            color: rgba(255,255,255,.62);
            font-size: 11px;
            letter-spacing: .3px;
        }

        .login-form-panel {
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding: 44px 48px;
            background: #fff;
        }

        .login-form-heading {
            margin-bottom: 29px;
        }

        .login-security-tag {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            margin-bottom: 17px;
            padding: 6px 10px;
            border: 1px solid #dce9f7;
            border-radius: 30px;
            background: #f1f6fc;
            color: #315b87;
            font-size: 10px;
            font-weight: 700;
            letter-spacing: .65px;
            text-transform: uppercase;
        }

        .login-security-dot {
            width: 7px;
            height: 7px;
            border-radius: 50%;
            background: #26966d;
        }

        .login-form-heading h2 {
            margin: 0 0 8px;
            color: #1d2d43;
            font-size: 27px;
            font-weight: 700;
            letter-spacing: -.4px;
        }

        .login-form-heading p {
            margin: 0;
            color: #7b8797;
            font-size: 13px;
            line-height: 1.6;
        }

        .login-field {
            margin-bottom: 19px;
        }

        .login-label {
            display: block;
            margin-bottom: 8px;
            color: #34445a;
            font-size: 12px;
            font-weight: 700;
        }

        .login-input.form-control {
            width: 100%;
            height: 46px;
            padding: 10px 13px;
            border: 1px solid #dce3ec;
            border-radius: 9px;
            background: #fbfcfe;
            color: #243449;
            font-size: 14px;
            box-shadow: none;
            transition: border-color .2s ease, box-shadow .2s ease, background .2s ease;
        }

        .login-input.form-control:focus {
            border-color: #4778ad;
            background: #fff;
            outline: 0;
            box-shadow: 0 0 0 3px rgba(57, 111, 168, .13);
        }

        .login-input.form-control::placeholder {
            color: #a3adba;
        }

        .captcha-row {
            display: flex;
            align-items: center;
            gap: 10px;
            min-height: 58px;
            margin-top: 2px;
            padding: 8px 10px;
            border: 1px solid #e3e8ef;
            border-radius: 10px;
            background: #f8fafc;
        }

        .captcha-image {
            display: block;
            width: 140px;
            max-width: calc(100% - 52px);
            height: 45px;
            object-fit: contain;
            border-radius: 4px;
        }

        .captcha-refresh {
            display: inline-flex;
            flex: 0 0 38px;
            align-items: center;
            justify-content: center;
            width: 38px;
            height: 38px;
            padding: 4px;
            border: 1px solid #dbe3ec;
            border-radius: 8px;
            background: #fff;
            cursor: pointer;
            transition: background .2s ease, border-color .2s ease;
        }

        .captcha-refresh:hover {
            border-color: #9eb6d0;
            background: #eef4fa;
        }

        .captcha-refresh img {
            width: 25px !important;
            height: 25px !important;
            object-fit: contain;
        }

        .login-actions {
            display: grid;
            grid-template-columns: minmax(0, 1.5fr) minmax(0, 1fr);
            gap: 11px;
            margin-top: 26px;
        }

        .login-button {
            min-height: 47px;
            border-radius: 9px !important;
            font-size: 13px !important;
            font-weight: 700 !important;
            letter-spacing: .2px;
            transition: transform .15s ease, box-shadow .2s ease, background .2s ease;
        }

        .login-button:hover {
            transform: translateY(-1px);
        }

        .login-submit {
            border-color: #244d78 !important;
            background: #244d78 !important;
            box-shadow: 0 7px 16px rgba(36, 77, 120, .18);
        }

        .login-submit:hover,
        .login-submit:focus {
            border-color: #193b60 !important;
            background: #193b60 !important;
            box-shadow: 0 9px 20px rgba(36, 77, 120, .24);
        }

        .login-cancel {
            border: 1px solid #dce3ec !important;
            background: #fff !important;
            color: #566579 !important;
        }

        .login-cancel:hover,
        .login-cancel:focus {
            border-color: #c5d1df !important;
            background: #f5f7fa !important;
            color: #34445a !important;
        }

        .login-note {
            margin: 22px 0 0;
            color: #98a2af;
            font-size: 11px;
            line-height: 1.6;
            text-align: center;
        }

        .login-progress-overlay {
            position: fixed;
            z-index: 9999;
            inset: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            background: rgba(19, 36, 57, .42);
            backdrop-filter: blur(3px);
        }

        .login-progress-box {
            display: flex;
            align-items: center;
            gap: 13px;
            padding: 17px 22px;
            border: 1px solid #e4eaf1;
            border-radius: 12px;
            background: #fff;
            color: #34445a;
            font-size: 13px;
            font-weight: 600;
            box-shadow: 0 12px 35px rgba(0,0,0,.16);
        }

        .login-progress-box img {
            width: 32px;
            height: 32px;
        }

        footer #footer2 {
            padding: 15px 18px;
            background: #10233f !important;
        }

        footer #footer2 p {
            margin: 0;
            color: rgba(255,255,255,.78) !important;
            font-size: 11px;
            line-height: 1.5;
        }

        @media (max-width: 767px) {
            .navbar.navbar-dark {
                padding: 10px 15px;
            }

            .navbar .navbar-brand {
                gap: 10px;
            }

            .navbar .navbar-brand img {
                width: 48px;
                height: 48px;
            }

            .navbar .navbar-brand b {
                font-size: 18px !important;
            }

            .login-page-shell {
                padding: 25px 13px 32px;
            }

            .login-layout {
                display: flex;
                flex-direction: column;
                min-height: 0;
                border-radius: 15px;
            }

            .login-intro {
                padding: 29px 25px 24px;
            }

            .login-kicker {
                margin-bottom: 18px;
            }

            .login-intro h1 {
                font-size: 27px;
            }

            .login-intro-lead {
                font-size: 13px;
            }

            .login-benefits {
                gap: 12px;
                margin-top: 23px;
            }

            .login-intro-footer {
                margin-top: 25px;
                padding-top: 13px;
            }

            .login-form-panel {
                padding: 31px 25px 30px;
            }

            .login-form-heading {
                margin-bottom: 22px;
            }

            .login-form-heading h2 {
                font-size: 24px;
            }
        }

        @media (max-width: 420px) {
            .login-actions {
                grid-template-columns: 1fr;
            }

            header .container-fluid {
                padding-right: 12px;
                padding-left: 12px;
            }

            header .footerlinks {
                font-size: 11px;
            }
        }

        @media (prefers-reduced-motion: reduce) {
            .login-input.form-control,
            .captcha-refresh,
            .login-button {
                transition: none;
            }

            .login-button:hover {
                transform: none;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" ScriptMode="Release">
    </asp:ScriptManager>

    <asp:UpdateProgress ID="updProgress" AssociatedUpdatePanelID="UpdatePanel1" runat="server">
        <ProgressTemplate>
            <div class="login-progress-overlay">
                <div class="login-progress-box">
                    <img alt="Processing" src="Imgs/waiting.gif" />
                    <span>Processing your request...</span>
                </div>
            </div>
        </ProgressTemplate>
    </asp:UpdateProgress>

    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
        <ContentTemplate>

            <main class="login-page-shell">
                <div class="login-layout">

                    <section class="login-intro">
                        <div class="login-intro-content">
                            <div class="login-kicker">Public Grievance Cell</div>

                            <h1>A simpler way to manage public grievances.</h1>

                            <p class="login-intro-lead">
                                Access the Public Grievance System to manage submissions,
                                monitor progress and support timely resolution.
                            </p>

                            <div class="login-benefits">
                                <div class="login-benefit">
                                    <span class="login-benefit-mark" aria-hidden="true">&#10003;</span>
                                    <span>Centralised access to grievance information and records</span>
                                </div>
                                <div class="login-benefit">
                                    <span class="login-benefit-mark" aria-hidden="true">&#10003;</span>
                                    <span>Track progress and review action taken on grievances</span>
                                </div>
                                <div class="login-benefit">
                                    <span class="login-benefit-mark" aria-hidden="true">&#10003;</span>
                                    <span>Support accountable and timely grievance redressal</span>
                                </div>
                            </div>
                        </div>

                        <div class="login-intro-footer">
                            Government of Karnataka &nbsp;|&nbsp; Public Grievance System
                        </div>
                    </section>

                    <section class="login-form-panel">
                        <div class="login-form-heading">
                            <div class="login-security-tag">
                                <span class="login-security-dot"></span>
                                Secure sign-in
                            </div>
                            <h2>Welcome back</h2>
                            <p>Enter your registered login credentials to continue.</p>
                        </div>

                        <asp:HiddenField ID="hr" runat="server" />
                        <asp:HiddenField ID="hidCSRF" runat="server" />

                        <div class="login-field">
                            <asp:Label ID="Label1" runat="server"
                                AssociatedControlID="txt_Uname"
                                CssClass="login-label"
                                Text="Login ID / ಲಾಗಿನ್ ಐಡಿ" />

                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1"
                                runat="server"
                                ControlToValidate="txt_Uname"
                                Display="None"
                                ErrorMessage="Enter Username"
                                SetFocusOnError="True"
                                ValidationGroup="VGroup1">
                            </asp:RequiredFieldValidator>

                            <ajaxToolkit:ValidatorCalloutExtender
                                ID="RequiredFieldValidator1_ValidatorCalloutExtender"
                                runat="server"
                                BehaviorID="RequiredFieldValidator1_ValidatorCalloutExtender"
                                TargetControlID="RequiredFieldValidator1">
                            </ajaxToolkit:ValidatorCalloutExtender>

                            <asp:RegularExpressionValidator ID="RegularExpressionValidator1"
                                runat="server"
                                ControlToValidate="txt_Uname"
                                Display="None"
                                ErrorMessage="Special Characters are not allowed."
                                SetFocusOnError="True"
                                ValidationExpression="^[A-Za-z0-9][A-Za-z0-9_]+$"
                                ValidationGroup="VGroup1">
                            </asp:RegularExpressionValidator>

                            <ajaxToolkit:ValidatorCalloutExtender
                                ID="RegularExpressionValidator1_ValidatorCalloutExtender"
                                runat="server"
                                BehaviorID="RegularExpressionValidator1_ValidatorCalloutExtender"
                                TargetControlID="RegularExpressionValidator1">
                            </ajaxToolkit:ValidatorCalloutExtender>

                            <asp:TextBox ID="txt_Uname" runat="server"
                                CssClass="form-control login-input"
                                placeholder="Enter your login ID"
                                AutoCompleteType="Disabled"
                                ValidationGroup="VGroup1" />
                        </div>

                        <div class="login-field">
                            <asp:Label ID="Label2" runat="server"
                                AssociatedControlID="txt_PWD"
                                CssClass="login-label"
                                Text="Password / ಪಾಸ್ವರ್ಡ್" />

                            <asp:TextBox ID="txt_PWD" runat="server"
                                CssClass="form-control login-input"
                                placeholder="Enter your password"
                                TextMode="Password"
                                AutoCompleteType="Disabled"
                                ValidationGroup="VGroup1" />
                        </div>

                        <div class="login-field">
                            <asp:Label ID="Label4" runat="server"
                                AssociatedControlID="txt_Vcode"
                                CssClass="login-label"
                                Text="CAPTCHA Code / ಕ್ಯಾಪ್ಚಾ ಕೋಡ್" />

                            <div class="captcha-row">
                                <asp:Image ID="img_captcha" runat="server"
                                    CssClass="captcha-image"
                                    Width="140" Height="45"
                                    AlternateText="CAPTCHA verification image"
                                    ImageUrl="~/Captcha.aspx" />

                                <asp:ImageButton ID="ImageButton1" runat="server"
                                    CssClass="captcha-refresh"
                                    CausesValidation="False"
                                    ValidationGroup="captcha"
                                    Width="38" Height="38"
                                    AlternateText="Refresh CAPTCHA"
                                    ImageUrl="~/Imgs/refresh.jpg" />
                            </div>

                            <asp:TextBox ID="txt_Vcode" runat="server"
                                CssClass="form-control login-input"
                                placeholder="Enter the code shown above"
                                AutoCompleteType="Disabled"
                                ValidationGroup="VGroup1" />

                            <asp:RequiredFieldValidator ID="RequiredFieldValidator3"
                                runat="server"
                                ErrorMessage="Enter Captcha Code"
                                ControlToValidate="txt_Vcode"
                                Display="None"
                                SetFocusOnError="True"
                                ValidationGroup="VGroup1">
                            </asp:RequiredFieldValidator>

                            <ajaxToolkit:ValidatorCalloutExtender
                                ID="RequiredFieldValidator3_ValidatorCalloutExtender"
                                runat="server"
                                BehaviorID="RequiredFieldValidator3_ValidatorCalloutExtender"
                                TargetControlID="RequiredFieldValidator3">
                            </ajaxToolkit:ValidatorCalloutExtender>
                        </div>

                        <div class="login-actions">
                            <asp:Button ID="cmd_login" runat="server"
                                CssClass="btn btn-primary btn-lg login-button login-submit"
                                Text="Sign in"
                                OnClientClick="Encryptpwd()"
                                OnClick="cmd_login_Click"
                                ValidationGroup="VGroup1" />

                            <asp:Button ID="cmd_cancel" runat="server"
                                CssClass="btn btn-light btn-lg login-button login-cancel"
                                Text="Cancel"
                                OnClick="cmd_cancel_Click"
                                ValidationGroup="VGroup2" />
                        </div>

                        <p class="login-note">
                            This portal is intended for users with registered credentials.
                            Keep your password confidential.
                        </p>
                    </section>

                </div>
            </main>

        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="cmd_login" />
            <asp:PostBackTrigger ControlID="ImageButton1" />
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>
