<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Logout.aspx.cs" Inherits="PGCAPP_New.Logout" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta name="theme-color" content="#762b00" />
    <title>Signed Out | Public Grievance System</title>

    <link href="Content/bootstrap.min.css" rel="stylesheet" />
    <link href="PGC/PGCLoginShell.css" rel="stylesheet" />

    <style type="text/css">
        .logout-page {
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 58vh;
            padding: 42px 16px 54px;
        }

        .logout-card {
            width: 100%;
            max-width: 560px;
            overflow: hidden;
            border: 1px solid #eadfd7;
            border-radius: 16px;
            background: #fff;
            box-shadow: 0 10px 34px rgba(61,35,20,.08);
            text-align: center;
        }

        .logout-card-body {
            padding: 42px 38px 38px;
        }

        .logout-success-mark {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 68px;
            height: 68px;
            margin: 0 auto 20px;
            border: 1px solid #e7d5c8;
            border-radius: 50%;
            background: #fbf4ee;
            color: #762b00;
            font-size: 32px;
            font-weight: 700;
        }

        .logout-card h1 {
            margin: 0;
            color: #531f00;
            font-size: 24px;
            font-weight: 750;
            line-height: 1.3;
        }

        .logout-message {
            margin: 12px 0 0;
            color: #786b62;
            font-size: 14px;
            line-height: 1.7;
        }

        .logout-kannada {
            margin: 8px 0 0;
            color: #8a7669;
            font-size: 13px;
            line-height: 1.7;
        }

        .logout-login-link {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-height: 45px;
            margin-top: 26px;
            border: 1px solid #762b00;
            border-radius: 8px;
            padding: 10px 22px;
            background: #762b00;
            color: #fff !important;
            font-size: 13px;
            font-weight: 700;
            text-decoration: none !important;
            transition: background-color .15s ease, border-color .15s ease;
        }

        .logout-login-link:hover,
        .logout-login-link:focus {
            border-color: #531f00;
            background: #531f00;
            color: #fff !important;
        }

        .logout-security-note {
            margin: 22px 0 0;
            color: #9a887c;
            font-size: 11px;
            line-height: 1.5;
        }

        @media (max-width: 575.98px) {
            .logout-page {
                min-height: 50vh;
                padding: 28px 12px 38px;
            }

            .logout-card-body {
                padding: 32px 22px;
            }

            .logout-card h1 {
                font-size: 21px;
            }

            .logout-login-link {
                width: 100%;
            }
        }
    </style>
</head>
<body class="pgc-shell">
    <a class="pgc-skip-link" href="#mainContent">Skip to main content</a>

    <form id="form1" runat="server" method="post">
        <asp:HiddenField ID="hidCSRF" runat="server" />

        <header class="pgc-masthead">
            <div class="container-fluid pgc-masthead-inner">
                <a class="pgc-brand-link" href="Login.aspx"
                    aria-label="Public Grievance System login">
                    <img class="pgc-brand-logo" src="Imgs/goklogo-new.png"
                        alt="Government of Karnataka emblem" width="68" height="68" />
                    <span class="pgc-brand-copy">
                        <span class="pgc-brand-kicker">Government of Karnataka</span>
                        <span class="pgc-brand-title">Public Grievance System</span>
                        <span class="pgc-brand-subtitle">District Administration Portal</span>
                    </span>
                </a>
            </div>
        </header>

        <main id="mainContent" class="logout-page" tabindex="-1">
            <section class="logout-card" aria-labelledby="logoutHeading">
                <div class="logout-card-body">
                    <div class="logout-success-mark" aria-hidden="true">&#10003;</div>
                    <h1 id="logoutHeading">You have been signed out</h1>
                    <p class="logout-message">
                        Your session has ended successfully. Thank you for using the Public Grievance System.
                    </p>
                    <p class="logout-kannada" lang="kn">
                        &#3240;&#3264;&#3253;&#3265;&#32;&#3247;&#3254;&#3256;&#3277;&#3253;&#3263;&#3247;&#3262;&#3223;&#3263;&#32;&#3250;&#3262;&#3223;&#3277;&#32;&#3220;&#3231;&#3277;&#32;&#3206;&#3223;&#3263;&#3238;&#3277;&#3238;&#3264;&#3248;&#3263;&#46;&#32;&#3246;&#3236;&#3277;&#3236;&#3270;&#32;&#3250;&#3262;&#3223;&#3263;&#3240;&#3277;&#32;&#3246;&#3262;&#3233;&#3250;&#3265;&#32;&#3221;&#3270;&#3251;&#3223;&#3263;&#3240;&#32;&#3244;&#3231;&#3240;&#3277;&#32;&#3221;&#3277;&#3250;&#3263;&#3221;&#3277;&#32;&#3246;&#3262;&#3233;&#3263;&#46;
                    </p>
                    <asp:HyperLink ID="HyperLink2" runat="server"
                        CssClass="logout-login-link"
                        NavigateUrl="~/Login.aspx">
                        Sign in again
                    </asp:HyperLink>
                    <p class="logout-security-note">
                        For your security, close the browser window if you are using a shared computer.
                    </p>
                </div>
            </section>
        </main>

        <footer class="pgc-footer">
            <div class="container-fluid pgc-footer-inner">
                <p>&copy; Public Grievance System</p>
                <p class="pgc-footer-credit">Designed and developed by National Informatics Centre, Bidar.</p>
            </div>
        </footer>
    </form>
</body>
</html>
