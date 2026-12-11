<%@ Page Title="Change Password" Language="C#" MasterPageFile="~/PGCStateAdm/StateAdmSite.Master" AutoEventWireup="true" CodeBehind="Password_Change.aspx.cs" Inherits="PGCAPP_New.PGCStateAdm.Password_Change" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script src="../javascripts/SHA.js" type="text/javascript"></script>
    <style type="text/css">
        .password-change-page {
            width: 100%;
            max-width: 760px;
            margin: 0 auto;
            padding: 34px 16px 48px;
        }

        .password-change-card {
            overflow: hidden;
            border: 1px solid #eadfd7;
            border-radius: 15px;
            background: #fff;
            box-shadow: 0 8px 28px rgba(61,35,20,.075);
        }

        .password-change-heading {
            padding: 22px 26px;
            border-bottom: 1px solid #eee2d9;
            background: linear-gradient(120deg, #762b00 0%, #531f00 100%);
            color: #fff;
        }

        .password-change-heading h1 {
            margin: 0;
            color: #fff;
            font-size: 21px;
            font-weight: 750;
            line-height: 1.3;
        }

        .password-change-heading p {
            margin: 6px 0 0;
            color: rgba(255,255,255,.84);
            font-size: 12px;
            line-height: 1.5;
        }

        .password-change-body {
            padding: 26px;
        }

        .password-change-intro {
            margin: 0 0 22px;
            color: #786b62;
            font-size: 13px;
            line-height: 1.6;
        }

        .password-field {
            margin-bottom: 19px;
        }

        .password-field label {
            display: block;
            margin-bottom: 7px;
            color: #49382e;
            font-size: 13px;
            font-weight: 700;
        }

        .password-input-group {
            display: flex;
            align-items: stretch;
        }

        .password-input-group .form-control {
            min-width: 0;
            min-height: 44px;
            border: 1px solid #d9c9be;
            border-radius: 8px 0 0 8px;
            color: #352a24;
            box-shadow: none;
        }

        .password-input-group .form-control:focus {
            position: relative;
            z-index: 1;
            border-color: #a65b31;
            box-shadow: 0 0 0 .2rem rgba(118,43,0,.11);
        }

        .password-visibility {
            min-width: 68px;
            border: 1px solid #d9c9be;
            border-left: 0;
            border-radius: 0 8px 8px 0;
            padding: 0 12px;
            background: #fbf6f2;
            color: #762b00;
            font-size: 12px;
            font-weight: 700;
        }

        .password-visibility:hover,
        .password-visibility:focus {
            background: #f5e9df;
            color: #531f00;
        }

        .password-guidance {
            margin: -3px 0 22px;
            border: 1px solid #eee2d9;
            border-radius: 9px;
            padding: 12px 14px;
            background: #fcf8f5;
            color: #786b62;
            font-size: 12px;
            line-height: 1.6;
        }

        .password-guidance strong {
            color: #65351b;
        }

        .password-change-actions {
            display: flex;
            justify-content: flex-end;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 25px;
        }

        .password-change-actions .btn {
            min-width: 150px;
            min-height: 43px;
            border-radius: 8px;
            padding: 9px 17px;
            font-size: 13px;
            font-weight: 700;
        }

        .password-change-actions .btn-primary {
            border-color: #762b00;
            background: #762b00;
        }

        .password-change-actions .btn-primary:hover,
        .password-change-actions .btn-primary:focus {
            border-color: #531f00;
            background: #531f00;
        }

        .password-change-actions .btn-outline-secondary {
            border-color: #d9c9be;
            color: #5d5048;
            background: #fff;
        }

        .password-change-actions .btn-outline-secondary:hover,
        .password-change-actions .btn-outline-secondary:focus {
            border-color: #b9a394;
            background: #fbf6f2;
            color: #352a24;
        }

        .password-progress-overlay {
            position: fixed;
            z-index: 3000;
            inset: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 16px;
            background: rgba(45,31,23,.28);
        }

        .password-progress-message {
            display: flex;
            align-items: center;
            gap: 12px;
            border: 1px solid #eee2d9;
            border-radius: 11px;
            padding: 15px 19px;
            background: #fff;
            color: #531f00;
            box-shadow: 0 10px 32px rgba(40,24,14,.16);
            font-size: 13px;
            font-weight: 700;
        }

        .password-progress-message img {
            width: 32px;
            height: 32px;
        }

        @media (max-width: 575.98px) {
            .password-change-page {
                padding: 20px 10px 30px;
            }

            .password-change-heading {
                padding: 19px;
            }

            .password-change-body {
                padding: 19px;
            }

            .password-change-actions {
                flex-direction: column-reverse;
            }

            .password-change-actions .btn {
                width: 100%;
            }
        }
    </style>

    <script type="text/javascript">
        function IsValidPwd(pwd) {
            var expr = /^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[#?!@$%^&*-]).{8,}$/;
            return expr.test(pwd);
        }

        function TogglePasswordVisibility(inputId, button) {
            var input = document.getElementById(inputId);
            if (!input) return;

            var showPassword = input.type === "password";
            input.type = showPassword ? "text" : "password";
            button.innerText = showPassword ? "Hide" : "Show";
            button.setAttribute("aria-pressed", showPassword ? "true" : "false");
            button.setAttribute("aria-label", showPassword ? "Hide password" : "Show password");
        }

        function ConfirmToChangePWD() {
            var currentPassword = document.getElementById("<%= txt_currentPWD.ClientID %>");
            var newPassword = document.getElementById("<%= txt_newPWD.ClientID %>");
            var confirmPassword = document.getElementById("<%= txt_confirmPWD.ClientID %>");

            if (!currentPassword || currentPassword.value === "") {
                alert("Enter your current password.");
                if (currentPassword) currentPassword.focus();
                return false;
            }

            if (!newPassword || newPassword.value === "") {
                alert("Enter a new password.");
                if (newPassword) newPassword.focus();
                return false;
            }

            if (!IsValidPwd(newPassword.value)) {
                alert("The new password must contain at least 8 characters, one uppercase letter, one lowercase letter, one digit and one special character (#?!@$%^&*-).");
                newPassword.focus();
                return false;
            }

            if (!confirmPassword || confirmPassword.value === "") {
                alert("Confirm your new password.");
                if (confirmPassword) confirmPassword.focus();
                return false;
            }

            if (!IsValidPwd(confirmPassword.value)) {
                alert("The confirmation password does not meet the password requirements.");
                confirmPassword.focus();
                return false;
            }

            if (currentPassword.value === newPassword.value) {
                alert("The current password and new password cannot be the same.");
                newPassword.focus();
                return false;
            }

            if (newPassword.value !== confirmPassword.value) {
                alert("The new password and confirmation password do not match.");
                confirmPassword.focus();
                return false;
            }

            if (!window.confirm("Are you sure you want to change your password?")) {
                return false;
            }

            // The application stores SHA-512 password hashes. Preserve the
            // existing client-side hashing contract used by Login.aspx.
            currentPassword.value = SHA512(currentPassword.value);
            newPassword.value = SHA512(newPassword.value);
            confirmPassword.value = SHA512(confirmPassword.value);

            return true;
        }
    </script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" ScriptMode="Release" />

    <asp:UpdateProgress ID="updProgress" AssociatedUpdatePanelID="UpdatePanel1" runat="server">
        <ProgressTemplate>
            <div class="password-progress-overlay">
                <div class="password-progress-message">
                    <img alt="" src="../Imgs/waiting.gif" />
                    <span>Updating your password...</span>
                </div>
            </div>
        </ProgressTemplate>
    </asp:UpdateProgress>

    <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
        <ContentTemplate>
            <div class="password-change-page">
                <asp:Panel ID="Panel2" runat="server" CssClass="password-change-card">
                    <div class="password-change-heading">
                        <h1>Change Password</h1>
                        <p>Update your account password securely.</p>
                    </div>

                    <div class="password-change-body">
                        <asp:HiddenField ID="hidCSRF" runat="server" />

                        <p class="password-change-intro">
                            Enter your current password, then choose and confirm a new password.
                        </p>

                        <div class="password-field">
                            <asp:Label ID="Label10" runat="server"
                                AssociatedControlID="txt_currentPWD"
                                Text="Current Password" />
                            <div class="password-input-group">
                                <asp:TextBox ID="txt_currentPWD" runat="server"
                                    CssClass="form-control"
                                    TextMode="Password"
                                    AutoCompleteType="Disabled"
                                    autocomplete="current-password"
                                    ValidationGroup="VGroup3" />
                                <button type="button" class="password-visibility"
                                    aria-label="Show current password"
                                    aria-pressed="false"
                                    onclick="TogglePasswordVisibility('<%= txt_currentPWD.ClientID %>', this);">
                                    Show
                                </button>
                            </div>
                        </div>

                        <div class="password-field">
                            <asp:Label ID="Label17" runat="server"
                                AssociatedControlID="txt_newPWD"
                                Text="New Password" />
                            <div class="password-input-group">
                                <asp:TextBox ID="txt_newPWD" runat="server"
                                    CssClass="form-control"
                                    TextMode="Password"
                                    AutoCompleteType="Disabled"
                                    autocomplete="new-password"
                                    ValidationGroup="VGroup3" />
                                <button type="button" class="password-visibility"
                                    aria-label="Show new password"
                                    aria-pressed="false"
                                    onclick="TogglePasswordVisibility('<%= txt_newPWD.ClientID %>', this);">
                                    Show
                                </button>
                            </div>
                        </div>

                        <div class="password-field">
                            <asp:Label ID="Label1" runat="server"
                                AssociatedControlID="txt_confirmPWD"
                                Text="Confirm New Password" />
                            <div class="password-input-group">
                                <asp:TextBox ID="txt_confirmPWD" runat="server"
                                    CssClass="form-control"
                                    TextMode="Password"
                                    AutoCompleteType="Disabled"
                                    autocomplete="new-password"
                                    ValidationGroup="VGroup3" />
                                <button type="button" class="password-visibility"
                                    aria-label="Show confirmation password"
                                    aria-pressed="false"
                                    onclick="TogglePasswordVisibility('<%= txt_confirmPWD.ClientID %>', this);">
                                    Show
                                </button>
                            </div>
                        </div>

                        <div class="password-guidance">
                            <strong>Password requirements:</strong>
                            At least 8 characters, including one uppercase letter, one lowercase letter,
                            one number and one special character such as #?!@$%^&amp;*-.
                        </div>

                        <div class="password-change-actions">
                            <asp:Button ID="Cmd_Close" runat="server"
                                Text="Close"
                                CssClass="btn btn-outline-secondary"
                                ValidationGroup="VGroup4"
                                OnClick="Cmd_Close_Click" />
                            <asp:Button ID="Cmd_changePWD" runat="server"
                                Text="Change Password"
                                CssClass="btn btn-primary"
                                ValidationGroup="VGroup3"
                                OnClientClick="return ConfirmToChangePWD();"
                                OnClick="Cmd_changePWD_Click" />
                        </div>
                    </div>
                </asp:Panel>
            </div>
        </ContentTemplate>
        <Triggers>
            <asp:PostBackTrigger ControlID="Cmd_changePWD" />
        </Triggers>
    </asp:UpdatePanel>
</asp:Content>
