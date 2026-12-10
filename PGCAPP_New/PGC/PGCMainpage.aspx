<%@ Page Title="PGC Operations Dashboard" Language="C#" MasterPageFile="~/PGC/PGCSite.Master" AutoEventWireup="true" CodeBehind="PGCMainpage.aspx.cs" Inherits="PGCAPP_New.PGC.PGCMainpage" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .pgc-home {
            background: #fbf8f5;
            color: #33251f;
            font-family: "Segoe UI", Arial, sans-serif;
            padding: 30px 0 48px;
        }

        .pgc-home,
        .pgc-home * {
            box-sizing: border-box;
        }

        .pgc-home .pgc-content {
            margin: 0 auto;
            max-width: 1200px;
            padding: 0 24px;
        }

        .pgc-hero {
            align-items: stretch;
            background: linear-gradient(118deg, #552008 0%, #762b00 55%, #a24b19 100%);
            border-radius: 20px;
            box-shadow: 0 16px 38px rgba(78, 35, 13, 0.16);
            color: #fff;
            display: flex;
            justify-content: space-between;
            overflow: hidden;
            padding: 36px 40px;
            position: relative;
        }

        .pgc-hero:after {
            border: 1px solid rgba(255, 255, 255, 0.10);
            border-radius: 50%;
            content: "";
            height: 360px;
            position: absolute;
            right: -115px;
            top: -180px;
            width: 360px;
        }

        .pgc-hero-copy {
            max-width: 650px;
            position: relative;
            z-index: 1;
        }

        .pgc-eyebrow,
        .pgc-section-kicker {
            font-size: 11px;
            font-weight: 700;
            letter-spacing: 1.6px;
            margin: 0 0 12px;
            text-transform: uppercase;
        }

        .pgc-eyebrow {
            color: #f4c7a6;
        }

        .pgc-hero h1 {
            color: #fff;
            font-size: 34px;
            font-weight: 700;
            letter-spacing: -0.5px;
            line-height: 1.2;
            margin: 0 0 12px;
        }

        .pgc-hero-description {
            color: rgba(255, 255, 255, 0.85);
            font-size: 15px;
            line-height: 1.65;
            margin: 0;
            max-width: 590px;
        }

        .pgc-hero-cta {
            align-items: center;
            background: #fff;
            border-radius: 9px;
            color: #762b00 !important;
            display: inline-flex;
            font-size: 14px;
            font-weight: 700;
            gap: 18px;
            margin-top: 24px;
            padding: 12px 16px;
            text-decoration: none !important;
            transition: background 0.18s ease, transform 0.18s ease;
        }

        .pgc-hero-cta:hover {
            background: #fff2e8;
            transform: translateY(-1px);
        }

        .pgc-hero-cta span {
            font-size: 19px;
            line-height: 1;
        }

        .pgc-hero-side {
            align-self: center;
            border-left: 1px solid rgba(255, 255, 255, 0.24);
            margin-left: 36px;
            max-width: 280px;
            min-width: 245px;
            padding: 8px 0 8px 28px;
            position: relative;
            z-index: 1;
        }

        .pgc-hero-side-label {
            color: #f4c7a6;
            display: block;
            font-size: 10px;
            font-weight: 700;
            letter-spacing: 1.5px;
            margin-bottom: 12px;
        }

        .pgc-hero-step {
            align-items: center;
            display: flex;
            gap: 12px;
            margin: 11px 0;
        }

        .pgc-hero-step-number {
            align-items: center;
            background: rgba(255, 255, 255, 0.14);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 9px;
            color: #fff;
            display: inline-flex;
            flex: 0 0 32px;
            font-size: 11px;
            font-weight: 700;
            height: 32px;
            justify-content: center;
        }

        .pgc-hero-step strong {
            color: #fff;
            display: block;
            font-size: 13px;
            font-weight: 700;
        }

        .pgc-hero-step small {
            color: rgba(255, 255, 255, 0.72);
            display: block;
            font-size: 11px;
            margin-top: 2px;
        }

        .pgc-section {
            margin-top: 34px;
        }

        .pgc-section-heading {
            align-items: end;
            display: flex;
            justify-content: space-between;
            margin-bottom: 15px;
        }

        .pgc-section-kicker {
            color: #a24b19;
            margin-bottom: 5px;
        }

        .pgc-section-heading h2 {
            color: #34251f;
            font-size: 21px;
            font-weight: 700;
            margin: 0;
        }

        .pgc-section-description {
            color: #81736b;
            font-size: 12px;
            margin: 0 0 2px 18px;
            text-align: right;
        }

        .pgc-card-grid {
            display: grid;
            gap: 14px;
            grid-template-columns: repeat(4, minmax(0, 1fr));
        }

        .pgc-action-card {
            background: #fff;
            border: 1px solid #eee4dd;
            border-radius: 13px;
            color: #33251f !important;
            display: flex;
            flex-direction: column;
            min-height: 158px;
            padding: 18px 18px 17px;
            position: relative;
            text-decoration: none !important;
            transition: border-color 0.18s ease, box-shadow 0.18s ease, transform 0.18s ease;
        }

        .pgc-action-card:hover {
            border-color: #d9b49d;
            box-shadow: 0 10px 22px rgba(81, 43, 22, 0.08);
            color: #762b00 !important;
            transform: translateY(-3px);
        }

        .pgc-action-card:focus {
            outline: 3px solid rgba(162, 75, 25, 0.28);
            outline-offset: 2px;
        }

        .pgc-card-top {
            align-items: center;
            display: flex;
            justify-content: space-between;
            margin-bottom: 17px;
        }

        .pgc-card-symbol {
            align-items: center;
            background: #fbf0e8;
            border-radius: 11px;
            color: #8a3b0d;
            display: inline-flex;
            font-family: "Segoe UI Symbol", "Segoe UI", Arial, sans-serif;
            font-size: 22px;
            font-weight: 600;
            height: 42px;
            justify-content: center;
            line-height: 1;
            width: 42px;
        }

        .pgc-card-arrow {
            color: #b6a69c;
            font-size: 18px;
            line-height: 1;
        }

        .pgc-card-title {
            color: #352720;
            display: block;
            font-size: 14px;
            font-weight: 700;
            line-height: 1.4;
            margin-bottom: 6px;
            padding-right: 4px;
        }

        .pgc-card-description {
            color: #81736b;
            display: block;
            font-size: 12px;
            line-height: 1.55;
        }

        .pgc-home-note {
            border-top: 1px solid #eadfd7;
            color: #81736b;
            font-size: 12px;
            line-height: 1.6;
            margin-top: 34px;
            padding-top: 17px;
        }

        @media (max-width: 1050px) {
            .pgc-card-grid {
                grid-template-columns: repeat(3, minmax(0, 1fr));
            }
        }

        @media (max-width: 760px) {
            .pgc-home {
                padding-top: 20px;
            }

            .pgc-home .pgc-content {
                padding: 0 16px;
            }

            .pgc-hero {
                display: block;
                padding: 28px 26px;
            }

            .pgc-hero h1 {
                font-size: 29px;
            }

            .pgc-hero-side {
                border-left: 0;
                border-top: 1px solid rgba(255, 255, 255, 0.24);
                margin: 24px 0 0;
                max-width: none;
                min-width: 0;
                padding: 18px 0 0;
            }

            .pgc-hero-side-flow {
                display: grid;
                gap: 10px;
                grid-template-columns: repeat(3, minmax(0, 1fr));
            }

            .pgc-hero-step {
                align-items: flex-start;
                flex-direction: column;
                gap: 7px;
                margin: 0;
            }

            .pgc-section-heading {
                align-items: flex-start;
                flex-direction: column;
                gap: 5px;
            }

            .pgc-section-description {
                margin: 0;
                text-align: left;
            }

            .pgc-card-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        @media (max-width: 480px) {
            .pgc-hero {
                padding: 24px 20px;
            }

            .pgc-hero h1 {
                font-size: 26px;
            }

            .pgc-hero-side-flow {
                grid-template-columns: 1fr;
            }

            .pgc-hero-step {
                align-items: center;
                flex-direction: row;
            }

            .pgc-card-grid {
                grid-template-columns: 1fr;
            }

            .pgc-action-card {
                min-height: 140px;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="pgc-home">
        <asp:HiddenField ID="hidCSRF" runat="server" />
        <main class="pgc-content" aria-label="PGC operations dashboard">
            <section class="pgc-hero" aria-labelledby="pgcDashboardTitle">
                <div class="pgc-hero-copy">
                    <p class="pgc-eyebrow">Public Grievance System</p>
                    <h1 id="pgcDashboardTitle">PGC Operations</h1>
                    <p class="pgc-hero-description">
                        A central workspace for grievance intake, case follow-up, citizen communication and reporting.
                    </p>
                    <a class="pgc-hero-cta" href="~/PGC/PGC_Details.aspx" runat="server">
                        Start a new PGC entry <span aria-hidden="true">&#8594;</span>
                    </a>
                </div>
                <div class="pgc-hero-side" aria-label="PGC workflow overview">
                    <span class="pgc-hero-side-label">WORKSPACE FLOW</span>
                    <div class="pgc-hero-side-flow">
                        <div class="pgc-hero-step">
                            <span class="pgc-hero-step-number">01</span>
                            <span><strong>Record</strong><small>Grievance intake</small></span>
                        </div>
                        <div class="pgc-hero-step">
                            <span class="pgc-hero-step-number">02</span>
                            <span><strong>Follow up</strong><small>Reminders and SMS</small></span>
                        </div>
                        <div class="pgc-hero-step">
                            <span class="pgc-hero-step-number">03</span>
                            <span><strong>Review</strong><small>Reports and pendency</small></span>
                        </div>
                    </div>
                </div>
            </section>

            <section class="pgc-section" aria-labelledby="pgcCaseHeading">
                <div class="pgc-section-heading">
                    <div>
                        <p class="pgc-section-kicker">CORE WORKFLOWS</p>
                        <h2 id="pgcCaseHeading">Grievance handling</h2>
                    </div>
                    <p class="pgc-section-description">Register and manage PGC records.</p>
                </div>
                <div class="pgc-card-grid">
                    <a class="pgc-action-card" href="~/PGC/PGC_Details.aspx" runat="server">
                        <span class="pgc-card-top"><span class="pgc-card-symbol" aria-hidden="true">+</span><span class="pgc-card-arrow" aria-hidden="true">&#8599;</span></span>
                        <span class="pgc-card-title">Add PGC Details</span>
                        <span class="pgc-card-description">Register a new grievance in the PGC system.</span>
                    </a>
                    <a class="pgc-action-card" href="~/PGC/PublicPGC_Details.aspx" runat="server">
                        <span class="pgc-card-top"><span class="pgc-card-symbol" aria-hidden="true">&#9635;</span><span class="pgc-card-arrow" aria-hidden="true">&#8599;</span></span>
                        <span class="pgc-card-title">Public PGC Details</span>
                        <span class="pgc-card-description">Open records submitted through the public PGC channel.</span>
                    </a>
                    <a class="pgc-action-card" href="~/PGC/PGC_Returned_details.aspx" runat="server">
                        <span class="pgc-card-top"><span class="pgc-card-symbol" aria-hidden="true">&#8617;</span><span class="pgc-card-arrow" aria-hidden="true">&#8599;</span></span>
                        <span class="pgc-card-title">PGC Returned Details</span>
                        <span class="pgc-card-description">Review PGC records that have been returned.</span>
                    </a>
                    <a class="pgc-action-card" href="~/PGC/CloseWrongPublicPGC_Details.aspx" runat="server">
                        <span class="pgc-card-top"><span class="pgc-card-symbol" aria-hidden="true">&#215;</span><span class="pgc-card-arrow" aria-hidden="true">&#8599;</span></span>
                        <span class="pgc-card-title">Dispose Wrong Public PGC</span>
                        <span class="pgc-card-description">Handle public PGC applications sent in error.</span>
                    </a>
                </div>
            </section>

            <section class="pgc-section" aria-labelledby="pgcCommunicationHeading">
                <div class="pgc-section-heading">
                    <div>
                        <p class="pgc-section-kicker">FOLLOW-UP &amp; COMMUNICATION</p>
                        <h2 id="pgcCommunicationHeading">SMS and reminders</h2>
                    </div>
                    <p class="pgc-section-description">Manage communication and reminder workflows.</p>
                </div>
                <div class="pgc-card-grid">
                    <a class="pgc-action-card" href="~/PGC/Pendency_SMS_Details.aspx" runat="server">
                        <span class="pgc-card-top"><span class="pgc-card-symbol" aria-hidden="true">&#9993;</span><span class="pgc-card-arrow" aria-hidden="true">&#8599;</span></span>
                        <span class="pgc-card-title">Pendency for SMS</span>
                        <span class="pgc-card-description">View records pending SMS communication.</span>
                    </a>
                    <a class="pgc-action-card" href="~/PGC/PGC_Remainders.aspx" runat="server">
                        <span class="pgc-card-top"><span class="pgc-card-symbol" aria-hidden="true">&#9719;</span><span class="pgc-card-arrow" aria-hidden="true">&#8599;</span></span>
                        <span class="pgc-card-title">PGC Reminder Details</span>
                        <span class="pgc-card-description">Manage PGC reminder details and follow-up.</span>
                    </a>
                    <a class="pgc-action-card" href="~/PGC/ShowPGCRemainder_details.aspx" runat="server">
                        <span class="pgc-card-top"><span class="pgc-card-symbol" aria-hidden="true">&#8635;</span><span class="pgc-card-arrow" aria-hidden="true">&#8599;</span></span>
                        <span class="pgc-card-title">Show Reminders Already Sent</span>
                        <span class="pgc-card-description">Review reminders that have already been sent.</span>
                    </a>
                    <a class="pgc-action-card" href="~/PGCReports/CategoryWise_SMS_Details.aspx" runat="server">
                        <span class="pgc-card-top"><span class="pgc-card-symbol" aria-hidden="true">&#9638;</span><span class="pgc-card-arrow" aria-hidden="true">&#8599;</span></span>
                        <span class="pgc-card-title">Category Wise Pendency for SMS</span>
                        <span class="pgc-card-description">Review SMS pendency grouped by category.</span>
                    </a>
                    <a class="pgc-action-card" href="~/PGC/UpdateOfficer_details.aspx" runat="server">
                        <span class="pgc-card-top"><span class="pgc-card-symbol" aria-hidden="true">&#9742;</span><span class="pgc-card-arrow" aria-hidden="true">&#8599;</span></span>
                        <span class="pgc-card-title">Update Officer Mobile No.</span>
                        <span class="pgc-card-description">Maintain officer mobile numbers for communication.</span>
                    </a>
                    <a class="pgc-action-card" href="~/PGC/SendSMS.aspx" runat="server">
                        <span class="pgc-card-top"><span class="pgc-card-symbol" aria-hidden="true">&#10148;</span><span class="pgc-card-arrow" aria-hidden="true">&#8599;</span></span>
                        <span class="pgc-card-title">Send SMS</span>
                        <span class="pgc-card-description">Open the SMS communication module.</span>
                    </a>
                </div>
            </section>

            <section class="pgc-section" aria-labelledby="pgcReportsHeading">
                <div class="pgc-section-heading">
                    <div>
                        <p class="pgc-section-kicker">MONITORING &amp; INSIGHTS</p>
                        <h2 id="pgcReportsHeading">Reports and reference</h2>
                    </div>
                    <p class="pgc-section-description">Open the available PGC reports and reference lists.</p>
                </div>
                <div class="pgc-card-grid">
                    <a class="pgc-action-card" href="~/PGCReports/AbsReport.aspx" runat="server">
                        <span class="pgc-card-top"><span class="pgc-card-symbol" aria-hidden="true">&#9633;</span><span class="pgc-card-arrow" aria-hidden="true">&#8599;</span></span>
                        <span class="pgc-card-title">Abstract Reports</span>
                        <span class="pgc-card-description">Open the consolidated PGC abstract report.</span>
                    </a>
                    <a class="pgc-action-card" href="~/PGCReports/Telephone_Details.aspx" runat="server">
                        <span class="pgc-card-top"><span class="pgc-card-symbol" aria-hidden="true">&#9742;</span><span class="pgc-card-arrow" aria-hidden="true">&#8599;</span></span>
                        <span class="pgc-card-title">Telephone List</span>
                        <span class="pgc-card-description">Access the available officer telephone details.</span>
                    </a>
                    <a class="pgc-action-card" href="~/PGCReports/From_to_Date_Applications.aspx" runat="server">
                        <span class="pgc-card-top"><span class="pgc-card-symbol" aria-hidden="true">&#128197;</span><span class="pgc-card-arrow" aria-hidden="true">&#8599;</span></span>
                        <span class="pgc-card-title">Applications Between Dates</span>
                        <span class="pgc-card-description">Review applications within a selected date range.</span>
                    </a>
                    <a class="pgc-action-card" href="~/PGCReports/CategoryWise_Rep.aspx" runat="server">
                        <span class="pgc-card-top"><span class="pgc-card-symbol" aria-hidden="true">&#9638;</span><span class="pgc-card-arrow" aria-hidden="true">&#8599;</span></span>
                        <span class="pgc-card-title">Category Wise Reports</span>
                        <span class="pgc-card-description">View report data grouped by category.</span>
                    </a>
                    <a class="pgc-action-card" href="~/PGCReports/Pendency_AllDept_Rep.aspx" runat="server">
                        <span class="pgc-card-top"><span class="pgc-card-symbol" aria-hidden="true">&#8801;</span><span class="pgc-card-arrow" aria-hidden="true">&#8599;</span></span>
                        <span class="pgc-card-title">All Department Reports</span>
                        <span class="pgc-card-description">Review pendency across departments.</span>
                    </a>
                </div>
            </section>

            <p class="pgc-home-note">
                Select a card to open its module. Your department and office details remain available in the information bar above.
            </p>
        </main>
    </div>
</asp:Content>
