<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SessionExpires.aspx.cs" Inherits="PGCAPP_New.SessionExpires" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta name="theme-color" content="#762b00" />
    <title>Session Expired | Public Grievance System</title>

    <style type="text/css">
        :root {
            color-scheme: light;
            --pgc-brown: #762b00;
            --pgc-dark-brown: #531f00;
            --pgc-text: #33251f;
            --pgc-muted: #78685f;
            --pgc-border: #eadfd7;
            --pgc-page: #faf7f4;
        }

        * {
            box-sizing: border-box;
        }

        html,
        body {
            min-height: 100%;
            margin: 0;
        }

        body {
            display: flex;
            min-height: 100vh;
            flex-direction: column;
            background:
                radial-gradient(circle at 8% 15%, rgba(118, 43, 0, .08), transparent 28%),
                radial-gradient(circle at 92% 88%, rgba(83, 31, 0, .06), transparent 26%),
                var(--pgc-page);
            color: var(--pgc-text);
            font-family: "Segoe UI", Arial, sans-serif;
        }

        .site-header {
            display: flex;
            min-height: 88px;
            align-items: center;
            padding: 13px max(22px, calc((100% - 1160px) / 2));
            background: linear-gradient(110deg, var(--pgc-brown), #8b3b0c);
            box-shadow: 0 3px 14px rgba(83, 31, 0, .17);
        }

        .site-brand {
            display: inline-flex;
            align-items: center;
            gap: 15px;
            color: #fff;
            text-decoration: none;
        }

        .site-brand img {
            display: block;
            width: 58px;
            height: 58px;
            padding: 5px;
            border-radius: 12px;
            background: #fff;
            object-fit: contain;
        }

        .site-brand-title {
            display: block;
            font-size: 22px;
            font-weight: 700;
            letter-spacing: .1px;
            line-height: 1.25;
        }

        .site-brand-caption {
            display: block;
            margin-top: 4px;
            color: rgba(255, 255, 255, .82);
            font-size: 11px;
            font-weight: 600;
            letter-spacing: .75px;
            text-transform: uppercase;
        }

        .page-content {
            display: flex;
            flex: 1 0 auto;
            align-items: center;
            justify-content: center;
            width: 100%;
            padding: 54px 20px 62px;
        }

        .session-card {
            width: 100%;
            max-width: 570px;
            overflow: hidden;
            border: 1px solid var(--pgc-border);
            border-radius: 18px;
            background: #fff;
            box-shadow: 0 20px 52px rgba(83, 31, 0, .11);
            text-align: center;
        }

        .session-card-content {
            padding: 48px 48px 43px;
        }

        .session-status {
            display: inline-flex;
            width: 82px;
            height: 82px;
            align-items: center;
            justify-content: center;
            margin-bottom: 23px;
            border: 1px solid #f0d8cb;
            border-radius: 50%;
            background: #fff5ef;
        }

        .session-status img {
            display: block;
            width: 48px;
            height: 48px;
            object-fit: contain;
        }

        .session-eyebrow {
            margin: 0 0 10px;
            color: var(--pgc-brown);
            font-size: 11px;
            font-weight: 800;
            letter-spacing: 1.1px;
            text-transform: uppercase;
        }

        .session-title {
            margin: 0;
            color: var(--pgc-dark-brown);
            font-size: 29px;
            font-weight: 750;
            letter-spacing: -.55px;
            line-height: 1.25;
        }

        .session-message {
            max-width: 430px;
            margin: 17px auto 0;
            color: var(--pgc-muted);
            font-size: 14px;
            line-height: 1.75;
        }

        .session-note {
            margin: 12px 0 0;
            color: #9a8c83;
            font-size: 12px;
            line-height: 1.6;
        }

        .session-actions {
            margin-top: 30px;
        }

        .session-login-button {
            display: inline-flex;
            min-width: 190px;
            min-height: 48px;
            align-items: center;
            justify-content: center;
            padding: 12px 24px;
            border: 1px solid var(--pgc-brown);
            border-radius: 9px;
            background: var(--pgc-brown);
            box-shadow: 0 7px 16px rgba(118, 43, 0, .18);
            color: #fff !important;
            font-size: 13px;
            font-weight: 700;
            letter-spacing: .2px;
            text-decoration: none !important;
            transition: transform .15s ease, background .2s ease, box-shadow .2s ease;
        }

        .session-login-button:hover,
        .session-login-button:focus {
            transform: translateY(-1px);
            border-color: var(--pgc-dark-brown);
            background: var(--pgc-dark-brown);
            box-shadow: 0 9px 20px rgba(83, 31, 0, .23);
            color: #fff !important;
            outline: none;
        }

        .session-login-button:focus-visible {
            outline: 3px solid rgba(118, 43, 0, .25);
            outline-offset: 3px;
        }

        .site-footer {
            flex-shrink: 0;
            padding: 14px 20px;
            background: var(--pgc-dark-brown);
            color: rgba(255, 255, 255, .82);
            font-size: 11px;
            line-height: 1.6;
            text-align: center;
        }

        .site-footer p {
            margin: 0;
        }

        @media (max-width: 600px) {
            .site-header {
                min-height: 76px;
                padding: 10px 16px;
            }

            .site-brand {
                gap: 11px;
            }

            .site-brand img {
                width: 49px;
                height: 49px;
            }

            .site-brand-title {
                font-size: 18px;
            }

            .site-brand-caption {
                font-size: 9px;
                letter-spacing: .55px;
            }

            .page-content {
                padding: 34px 14px 40px;
            }

            .session-card {
                border-radius: 15px;
            }

            .session-card-content {
                padding: 38px 24px 34px;
            }

            .session-status {
                width: 72px;
                height: 72px;
                margin-bottom: 20px;
            }

            .session-status img {
                width: 42px;
                height: 42px;
            }

            .session-title {
                font-size: 25px;
            }

            .session-message {
                font-size: 13px;
            }

            .session-login-button {
                width: 100%;
                max-width: 290px;
            }
        }

        @media (prefers-reduced-motion: reduce) {
            .session-login-button {
                transition: none;
            }

            .session-login-button:hover,
            .session-login-button:focus {
                transform: none;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <header class="site-header">
            <a class="site-brand" href="Login.aspx" aria-label="Public Grievance System home">
                <img src="Imgs/goklogo-new.png" alt="Government of Karnataka emblem" />
                <span>
                    <span class="site-brand-title">Public Grievance System</span>
                    <span class="site-brand-caption">Government of Karnataka</span>
                </span>
            </a>
        </header>

        <main class="page-content">
            <section class="session-card" aria-labelledby="sessionTitle">
                <div class="session-card-content">
                    <div class="session-status">
                        <img src="Imgs/Alert.png" alt="" aria-hidden="true" />
                    </div>

                    <p class="session-eyebrow">Session status</p>
                    <h1 id="sessionTitle" class="session-title">Your session has expired</h1>

                    <p class="session-message">
                        Your PGC session was closed because it remained inactive for an extended
                        period, or because an invalid page access attempt was detected.
                    </p>
                    <p class="session-note">
                        For your security, please sign in again to continue using the portal.
                    </p>

                    <div class="session-actions">
                        <asp:HyperLink ID="HyperLink2" runat="server"
                            CssClass="session-login-button"
                            NavigateUrl="~/Login.aspx">Return to Login</asp:HyperLink>
                    </div>
                </div>
            </section>
        </main>

        <footer class="site-footer">
            <p>&copy; Public Grievance System. Designed and Developed by National Informatics Centre, Bidar.</p>
        </footer>
    </form>
</body>
</html>
