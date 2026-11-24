<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.carebridge.dto.PrescriptionDTO" %>

<%
    List<PrescriptionDTO> prescriptions =
            (List<PrescriptionDTO>) request.getAttribute("prescriptions");
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>CareBridge - My Prescriptions</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, Helvetica, sans-serif;
            background: #f4f7fb;
            color: #1f2937;
            min-height: 100vh;
        }

        /* ================= HEADER ================= */

        header {
            background: linear-gradient(135deg, #0f172a, #0f766e);
            color: white;
            padding: 20px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 20px;
            flex-wrap: wrap;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.12);
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .brand-icon {
            width: 42px;
            height: 42px;
            background: white;
            color: #0f766e;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            font-weight: bold;
        }

        .brand h1 {
            font-size: 24px;
        }

        .brand span {
            display: block;
            font-size: 12px;
            opacity: 0.8;
            margin-top: 3px;
        }

        nav {
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }

        nav a {
            color: white;
            text-decoration: none;
            padding: 9px 14px;
            border-radius: 8px;
            font-size: 14px;
            transition: 0.3s;
        }

        nav a:hover {
            background: rgba(255, 255, 255, 0.15);
        }

        .logout {
            background: rgba(255, 255, 255, 0.12);
        }

        /* ================= MAIN ================= */

        main {
            width: 90%;
            max-width: 1100px;
            margin: 45px auto;
        }

        .page-heading {
            margin-bottom: 30px;
        }

        .page-heading h2 {
            font-size: 32px;
            color: #0f172a;
            margin-bottom: 8px;
        }

        .page-heading p {
            color: #64748b;
            font-size: 15px;
        }

        /* ================= EMPTY STATE ================= */

        .empty-card {
            background: white;
            padding: 55px 30px;
            border-radius: 18px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(15, 23, 42, 0.08);
        }

        .empty-icon {
            width: 70px;
            height: 70px;
            margin: 0 auto 20px;
            background: #ecfdf5;
            color: #0f766e;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 30px;
        }

        .empty-card h3 {
            margin-bottom: 10px;
            color: #1e293b;
        }

        .empty-card p {
            color: #64748b;
        }

        /* ================= PRESCRIPTION GRID ================= */

        .prescription-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
            gap: 24px;
        }

        .prescription-card {
            background: white;
            border-radius: 18px;
            padding: 25px;
            box-shadow: 0 10px 30px rgba(15, 23, 42, 0.08);
            border: 1px solid #e5e7eb;
            transition: transform 0.3s ease,
                        box-shadow 0.3s ease;
        }

        .prescription-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 16px 35px rgba(15, 23, 42, 0.13);
        }

        .card-top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 22px;
        }

        .prescription-number {
            color: #0f766e;
            font-size: 19px;
            font-weight: bold;
        }

        .prescription-badge {
            background: #ecfdf5;
            color: #047857;
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }

        .details {
            display: grid;
            gap: 14px;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            gap: 20px;
            padding-bottom: 12px;
            border-bottom: 1px solid #f1f5f9;
        }

        .detail-label {
            color: #64748b;
            font-size: 13px;
        }

        .detail-value {
            color: #1e293b;
            font-size: 14px;
            font-weight: 600;
            text-align: right;
        }

        .notes {
            margin-top: 18px;
            padding: 15px;
            background: #f8fafc;
            border-radius: 12px;
        }

        .notes-title {
            font-size: 13px;
            color: #64748b;
            margin-bottom: 6px;
            font-weight: bold;
        }

        .notes-text {
            color: #334155;
            font-size: 14px;
            line-height: 1.6;
        }

        /* ================= BUTTON ================= */

        .medicine-btn {
            display: block;
            width: 100%;
            margin-top: 22px;
            padding: 12px 18px;
            background: linear-gradient(135deg, #0f766e, #0d9488);
            color: white;
            text-align: center;
            text-decoration: none;
            border-radius: 10px;
            font-size: 14px;
            font-weight: bold;
            transition: 0.3s;
        }

        .medicine-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(15, 118, 110, 0.25);
        }

        /* ================= BACK BUTTON ================= */

        .back-section {
            margin-top: 35px;
        }

        .back-btn {
            display: inline-block;
            padding: 11px 18px;
            border: 1px solid #cbd5e1;
            border-radius: 9px;
            text-decoration: none;
            color: #334155;
            background: white;
            transition: 0.3s;
        }

        .back-btn:hover {
            background: #f8fafc;
            transform: translateY(-2px);
        }

        /* ================= FOOTER ================= */

        footer {
            text-align: center;
            padding: 30px 20px;
            color: #64748b;
            font-size: 13px;
            margin-top: 50px;
        }

        /* ================= MOBILE ================= */

        @media (max-width: 700px) {

            header {
                padding: 18px 5%;
            }

            nav {
                width: 100%;
            }

            nav a {
                font-size: 13px;
                padding: 8px 10px;
            }

            main {
                width: 92%;
                margin: 30px auto;
            }

            .page-heading h2 {
                font-size: 27px;
            }

            .prescription-grid {
                grid-template-columns: 1fr;
            }

            .detail-row {
                flex-direction: column;
                gap: 5px;
            }

            .detail-value {
                text-align: left;
            }
        }

    </style>

</head>

<body>

<!-- ================= HEADER ================= -->

<header>

    <div class="brand">

        <div class="brand-icon">
            +
        </div>

        <div>
            <h1>CareBridge</h1>
            <span>Patient Healthcare Portal</span>
        </div>

    </div>

    <nav>

        <a href="<%= request.getContextPath() %>/patient/dashboard.html">
            Dashboard
        </a>

        <a href="<%= request.getContextPath() %>/patient/appointments">
            My Appointments
        </a>

        <a class="logout"
           href="<%= request.getContextPath() %>/logout">
            Logout
        </a>

    </nav>

</header>


<!-- ================= MAIN ================= -->

<main>

    <div class="page-heading">

        <h2>My Prescriptions</h2>

        <p>
            View your prescriptions and prescribed medicines.
        </p>

    </div>


    <%
        if (prescriptions == null || prescriptions.isEmpty()) {
    %>

        <!-- ================= EMPTY ================= -->

        <div class="empty-card">

            <div class="empty-icon">
                +
            </div>

            <h3>No Prescriptions Found</h3>

            <p>
                You don't have any prescriptions available yet.
            </p>

        </div>

    <%
        } else {
    %>

        <!-- ================= PRESCRIPTIONS ================= -->

        <div class="prescription-grid">

            <%
                for (PrescriptionDTO prescription : prescriptions) {
            %>

                <div class="prescription-card">

                    <div class="card-top">

                        <div class="prescription-number">

                            Prescription #<%= prescription.getPrescriptionId() %>

                        </div>

                        <div class="prescription-badge">

                            ACTIVE

                        </div>

                    </div>


                    <div class="details">

                        <div class="detail-row">

                            <div class="detail-label">
                                Consultation ID
                            </div>

                            <div class="detail-value">
                                <%= prescription.getConsultationId() %>
                            </div>

                        </div>


                        <div class="detail-row">

                            <div class="detail-label">
                                Doctor ID
                            </div>

                            <div class="detail-value">
                                <%= prescription.getDoctorId() %>
                            </div>

                        </div>


                        <div class="detail-row">

                            <div class="detail-label">
                                Prescription Date
                            </div>

                            <div class="detail-value">
                                <%= prescription.getPrescriptionDate() %>
                            </div>

                        </div>

                    </div>


                    <!-- ================= NOTES ================= -->

                    <div class="notes">

                        <div class="notes-title">
                            Doctor's Notes
                        </div>

                        <div class="notes-text">

                            <%
                                if (prescription.getNotes() != null
                                        && !prescription.getNotes().trim().isEmpty()) {
                            %>

                                <%= prescription.getNotes() %>

                            <%
                                } else {
                            %>

                                No notes provided.

                            <%
                                }
                            %>

                        </div>

                    </div>


                    <!-- ================= MEDICINES ================= -->

                    <a class="medicine-btn"
                       href="<%= request.getContextPath() %>/patient/prescription-items?prescriptionId=<%= prescription.getPrescriptionId() %>">

                        View Prescribed Medicines →

                    </a>

                </div>

            <%
                }
            %>

        </div>

    <%
        }
    %>


    <!-- ================= BACK ================= -->

    <div class="back-section">

        <a class="back-btn"
           href="<%= request.getContextPath() %>/patient/dashboard.html">

            ← Back to Dashboard

        </a>

    </div>

</main>


<!-- ================= FOOTER ================= -->

<footer>

    © 2026 CareBridge · Patient Healthcare Portal

</footer>


</body>

</html>