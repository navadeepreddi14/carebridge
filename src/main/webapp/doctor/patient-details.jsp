<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.carebridge.dto.PatientDTO"%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta http-equiv="Content-Type"
          content="text/html; charset=UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Patient Details | CareBridge</title>


    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family:
                "Segoe UI",
                Arial,
                sans-serif;

            background:
                linear-gradient(
                    135deg,
                    #eef7ff,
                    #f8fbff
                );

            color: #172033;

            min-height: 100vh;
        }


        /* =========================
           HEADER
        ========================= */

        header {

            height: 76px;

            background:
                linear-gradient(
                    135deg,
                    #071b33,
                    #0b3155
                );

            color: white;

            display: flex;

            align-items: center;

            justify-content: space-between;

            padding: 0 6%;

            box-shadow:
                0 8px 25px
                rgba(0, 35, 70, 0.15);
        }


        .brand {

            display: flex;

            align-items: center;

            gap: 12px;
        }


        .brand-logo {

            width: 42px;

            height: 42px;

            border-radius: 12px;

            background:
                linear-gradient(
                    135deg,
                    #20d6c7,
                    #4aa9ff
                );

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 19px;

            font-weight: 800;

            color: white;
        }


        .brand-text h2 {

            font-size: 21px;

            letter-spacing: 0.3px;
        }


        .brand-text span {

            font-size: 11px;

            color: #9db6cf;

            display: block;

            margin-top: 2px;
        }


        .header-right {

            display: flex;

            align-items: center;

            gap: 18px;
        }


        .portal-label {

            font-size: 13px;

            color: #c5d7e8;
        }


        .logout {

            text-decoration: none;

            color: white;

            padding: 10px 18px;

            border: 1px solid
                rgba(255,255,255,0.2);

            border-radius: 10px;

            font-size: 13px;

            transition: 0.25s;
        }


        .logout:hover {

            background: rgba(255,255,255,0.1);

            border-color: #38d6c7;
        }


        /* =========================
           MAIN
        ========================= */

        main {

            max-width: 1180px;

            margin: 0 auto;

            padding: 42px 24px 70px;
        }


        .back-link {

            display: inline-flex;

            align-items: center;

            gap: 8px;

            text-decoration: none;

            color: #24658f;

            font-size: 14px;

            font-weight: 600;

            margin-bottom: 25px;

            transition: 0.2s;
        }


        .back-link:hover {

            color: #0a9c99;

            transform: translateX(-3px);
        }


        .page-heading {

            margin-bottom: 28px;
        }


        .page-heading h1 {

            font-size: 32px;

            color: #10263f;

            margin-bottom: 8px;
        }


        .page-heading p {

            color: #718096;

            font-size: 14px;
        }


        /* =========================
           PATIENT HERO CARD
        ========================= */

        .patient-hero {

            background:
                linear-gradient(
                    135deg,
                    #0a2845,
                    #0b4263
                );

            border-radius: 24px;

            padding: 30px;

            color: white;

            display: flex;

            align-items: center;

            justify-content: space-between;

            gap: 25px;

            box-shadow:
                0 18px 45px
                rgba(12, 59, 91, 0.18);

            margin-bottom: 25px;

            position: relative;

            overflow: hidden;
        }


        .patient-hero::after {

            content: "";

            position: absolute;

            width: 280px;

            height: 280px;

            border-radius: 50%;

            background:
                rgba(56, 214, 199, 0.09);

            right: -90px;

            top: -110px;
        }


        .patient-main {

            display: flex;

            align-items: center;

            gap: 20px;

            position: relative;

            z-index: 1;
        }


        .patient-avatar {

            width: 82px;

            height: 82px;

            border-radius: 22px;

            background:
                linear-gradient(
                    135deg,
                    #35d6c7,
                    #55a9ff
                );

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 28px;

            font-weight: 800;

            box-shadow:
                0 10px 25px
                rgba(0,0,0,0.18);
        }


        .patient-name h2 {

            font-size: 25px;

            margin-bottom: 7px;
        }


        .patient-name p {

            color: #b9d1e3;

            font-size: 14px;

            margin-bottom: 8px;
        }


        .patient-id {

            display: inline-block;

            padding: 6px 11px;

            border-radius: 8px;

            background:
                rgba(255,255,255,0.1);

            color: #d7edf8;

            font-size: 12px;

            font-weight: 600;
        }


        .patient-status {

            position: relative;

            z-index: 1;

            display: flex;

            align-items: center;

            gap: 9px;

            padding: 11px 15px;

            border-radius: 12px;

            background:
                rgba(255,255,255,0.09);

            font-size: 13px;

            color: #d7edf8;
        }


        .status-dot {

            width: 9px;

            height: 9px;

            background: #32d49a;

            border-radius: 50%;

            box-shadow:
                0 0 0 4px
                rgba(50,212,154,0.15);
        }


        /* =========================
           CONTENT GRID
        ========================= */

        .content-grid {

            display: grid;

            grid-template-columns:
                1.5fr
                1fr;

            gap: 24px;

            margin-bottom: 25px;
        }


        .card {

            background: white;

            border-radius: 20px;

            border: 1px solid #e6edf5;

            box-shadow:
                0 10px 30px
                rgba(24, 55, 85, 0.07);

            padding: 26px;
        }


        .card-header {

            display: flex;

            align-items: center;

            justify-content: space-between;

            margin-bottom: 22px;

            padding-bottom: 16px;

            border-bottom:
                1px solid #edf1f6;
        }


        .card-title {

            font-size: 18px;

            font-weight: 700;

            color: #142b44;
        }


        .card-subtitle {

            font-size: 12px;

            color: #8493a5;

            margin-top: 4px;
        }


        .section-label {

            font-size: 11px;

            color: #7c8b9d;

            text-transform: uppercase;

            letter-spacing: 0.8px;

            font-weight: 700;

            margin-bottom: 6px;
        }


        .section-value {

            font-size: 15px;

            color: #20364d;

            font-weight: 600;

            word-break: break-word;
        }


        /* =========================
           PERSONAL INFORMATION
        ========================= */

        .info-grid {

            display: grid;

            grid-template-columns:
                repeat(2, 1fr);

            gap: 20px;
        }


        .info-item {

            padding: 15px;

            border-radius: 13px;

            background: #f7fafc;

            border: 1px solid #edf2f7;

            transition: 0.2s;
        }


        .info-item:hover {

            transform: translateY(-2px);

            border-color: #cce6ee;

            box-shadow:
                0 6px 18px
                rgba(24, 55, 85, 0.05);
        }


        /* =========================
           HEALTH INFORMATION
        ========================= */

        .health-grid {

            display: grid;

            grid-template-columns:
                repeat(2, 1fr);

            gap: 15px;
        }


        .health-box {

            padding: 18px;

            border-radius: 14px;

            background:
                linear-gradient(
                    135deg,
                    #f7fbff,
                    #f1f9fa
                );

            border:
                1px solid #e4eef3;
        }


        .health-label {

            color: #8090a1;

            font-size: 11px;

            text-transform: uppercase;

            letter-spacing: 0.7px;

            font-weight: 700;

            margin-bottom: 8px;
        }


        .health-value {

            color: #16344f;

            font-size: 16px;

            font-weight: 700;
        }


        .blood-value {

            color: #d94c68;

            font-size: 20px;

            font-weight: 800;
        }


        /* =========================
           ADDRESS
        ========================= */

        .address-card {

            margin-bottom: 25px;
        }


        .address-box {

            background: #f8fafc;

            border: 1px solid #e8eef4;

            border-radius: 14px;

            padding: 18px;

            color: #40566b;

            font-size: 14px;

            line-height: 1.7;
        }


        /* =========================
           DOCTOR ACTIONS
        ========================= */

        .actions {

            display: flex;

            gap: 12px;

            flex-wrap: wrap;
        }


        .action-btn {

            text-decoration: none;

            padding: 12px 18px;

            border-radius: 11px;

            font-size: 13px;

            font-weight: 700;

            transition: 0.25s;

            display: inline-flex;

            align-items: center;

            justify-content: center;
        }


        .primary-btn {

            background:
                linear-gradient(
                    135deg,
                    #10b8ae,
                    #168ed2
                );

            color: white;

            box-shadow:
                0 7px 18px
                rgba(22,142,210,0.18);
        }


        .primary-btn:hover {

            transform: translateY(-2px);

            box-shadow:
                0 10px 24px
                rgba(22,142,210,0.25);
        }


        .secondary-btn {

            background: #eef6fb;

            color: #24658f;

            border: 1px solid #d8e8f2;
        }


        .secondary-btn:hover {

            background: #e2f2f7;

            transform: translateY(-2px);
        }


        /* =========================
           NO PATIENT
        ========================= */

        .empty-card {

            background: white;

            border-radius: 22px;

            padding: 70px 25px;

            text-align: center;

            border: 1px solid #e5edf5;

            box-shadow:
                0 10px 30px
                rgba(24, 55, 85, 0.07);
        }


        .empty-icon {

            width: 70px;

            height: 70px;

            margin: 0 auto 18px;

            border-radius: 20px;

            background: #eef6fb;

            display: flex;

            align-items: center;

            justify-content: center;

            color: #3786ad;

            font-size: 25px;

            font-weight: 800;
        }


        .empty-card h2 {

            color: #18334c;

            margin-bottom: 8px;

            font-size: 22px;
        }


        .empty-card p {

            color: #8090a1;

            font-size: 14px;

            margin-bottom: 22px;
        }


        /* =========================
           FOOTER
        ========================= */

        footer {

            text-align: center;

            padding: 25px;

            color: #8795a5;

            font-size: 12px;
        }


        /* =========================
           RESPONSIVE
        ========================= */

        @media (max-width: 850px) {

            .content-grid {

                grid-template-columns: 1fr;
            }

            .patient-hero {

                align-items: flex-start;

                flex-direction: column;
            }

            .patient-status {

                align-self: flex-start;
            }

        }


        @media (max-width: 600px) {

            header {

                padding: 0 18px;
            }

            .portal-label {

                display: none;
            }

            main {

                padding:
                    30px 16px 50px;
            }

            .page-heading h1 {

                font-size: 26px;
            }

            .patient-hero {

                padding: 23px;

                border-radius: 19px;
            }

            .patient-main {

                align-items: flex-start;
            }

            .patient-avatar {

                width: 65px;

                height: 65px;

                border-radius: 17px;
            }

            .patient-name h2 {

                font-size: 20px;
            }

            .info-grid,
            .health-grid {

                grid-template-columns: 1fr;
            }

            .card {

                padding: 20px;
            }

            .actions {

                flex-direction: column;
            }

            .action-btn {

                width: 100%;
            }

        }

    </style>

</head>


<body>


<!-- =========================
     HEADER
========================= -->

<header>

    <div class="brand">

        <div class="brand-logo">
            CB
        </div>

        <div class="brand-text">

            <h2>CareBridge</h2>

            <span>
                Healthcare Appointment & Clinical Workflow Platform
            </span>

        </div>

    </div>


    <div class="header-right">

        <span class="portal-label">
            Doctor Portal
        </span>

        <a
            href="<%= request.getContextPath() %>/doctor/appointments"
            class="logout">

            Back to Appointments

        </a>

    </div>

</header>



<!-- =========================
     MAIN
========================= -->

<main>


<%
    PatientDTO patient =
        (PatientDTO) request.getAttribute("patient");
%>


<%
    if (patient != null) {

        String fullName = patient.getFullName();

        if (fullName == null ||
            fullName.trim().isEmpty()) {

            fullName = "Patient";
        }


        String initials = "P";

        String[] nameParts =
            fullName.trim().split("\\s+");

        if (nameParts.length >= 2) {

            initials =
                (nameParts[0].substring(0, 1)
                + nameParts[nameParts.length - 1]
                    .substring(0, 1))
                .toUpperCase();

        } else if (fullName.length() > 0) {

            initials =
                fullName.substring(0, 1)
                    .toUpperCase();
        }


        String email = patient.getEmail();

        if (email == null ||
            email.trim().isEmpty()) {

            email = "Not provided";
        }


        String phone = patient.getPhone();

        if (phone == null ||
            phone.trim().isEmpty()) {

            phone = "Not provided";
        }


        String dob = patient.getDateOfBirth();

        if (dob == null ||
            dob.trim().isEmpty()) {

            dob = "Not provided";
        }


        String gender = patient.getGender();

        if (gender == null ||
            gender.trim().isEmpty()) {

            gender = "Not provided";
        }


        String bloodGroup =
            patient.getBloodGroup();

        if (bloodGroup == null ||
            bloodGroup.trim().isEmpty()) {

            bloodGroup = "Not provided";
        }


        String address =
            patient.getAddress();

        if (address == null ||
            address.trim().isEmpty()) {

            address = "Address not provided";
        }
%>


    <!-- BACK -->

    <a
        href="<%= request.getContextPath() %>/doctor/appointments"
        class="back-link">

        &larr; Back to Appointments

    </a>



    <!-- PAGE HEADING -->

    <div class="page-heading">

        <h1>Patient Details</h1>

        <p>
            View complete patient information and health profile.
        </p>

    </div>



    <!-- PATIENT HERO -->

    <section class="patient-hero">

        <div class="patient-main">

            <div class="patient-avatar">
                <%= initials %>
            </div>


            <div class="patient-name">

                <h2>
                    <%= fullName %>
                </h2>

                <p>
                    Patient profile and clinical information
                </p>

                <span class="patient-id">

                    Patient ID:
                    #<%= patient.getPatientId() %>

                </span>

            </div>

        </div>


        <div class="patient-status">

            <span class="status-dot"></span>

            Patient Profile Active

        </div>

    </section>



    <!-- CONTENT GRID -->

    <div class="content-grid">


        <!-- PERSONAL INFORMATION -->

        <section class="card">

            <div class="card-header">

                <div>

                    <div class="card-title">
                        Personal Information
                    </div>

                    <div class="card-subtitle">
                        Basic patient contact details
                    </div>

                </div>

            </div>


            <div class="info-grid">


                <div class="info-item">

                    <div class="section-label">
                        Full Name
                    </div>

                    <div class="section-value">
                        <%= fullName %>
                    </div>

                </div>


                <div class="info-item">

                    <div class="section-label">
                        Patient ID
                    </div>

                    <div class="section-value">
                        #<%= patient.getPatientId() %>
                    </div>

                </div>


                <div class="info-item">

                    <div class="section-label">
                        Email Address
                    </div>

                    <div class="section-value">
                        <%= email %>
                    </div>

                </div>


                <div class="info-item">

                    <div class="section-label">
                        Phone Number
                    </div>

                    <div class="section-value">
                        <%= phone %>
                    </div>

                </div>


            </div>

        </section>



        <!-- HEALTH INFORMATION -->

        <section class="card">

            <div class="card-header">

                <div>

                    <div class="card-title">
                        Health Information
                    </div>

                    <div class="card-subtitle">
                        Important patient details
                    </div>

                </div>

            </div>


            <div class="health-grid">


                <div class="health-box">

                    <div class="health-label">
                        Date of Birth
                    </div>

                    <div class="health-value">
                        <%= dob %>
                    </div>

                </div>


                <div class="health-box">

                    <div class="health-label">
                        Gender
                    </div>

                    <div class="health-value">
                        <%= gender %>
                    </div>

                </div>


                <div class="health-box">

                    <div class="health-label">
                        Blood Group
                    </div>

                    <div class="blood-value">
                        <%= bloodGroup %>
                    </div>

                </div>


                <div class="health-box">

                    <div class="health-label">
                        User ID
                    </div>

                    <div class="health-value">
                        #<%= patient.getUserId() %>
                    </div>

                </div>


            </div>

        </section>


    </div>



    <!-- ADDRESS -->

    <section class="card address-card">

        <div class="card-header">

            <div>

                <div class="card-title">
                    Address
                </div>

                <div class="card-subtitle">
                    Patient residential information
                </div>

            </div>

        </div>


        <div class="address-box">

            <%= address %>

        </div>

    </section>



    <!-- ACTIONS -->

    <section class="card">

        <div class="card-header">

            <div>

                <div class="card-title">
                    Doctor Actions
                </div>

                <div class="card-subtitle">
                    Continue with patient care
                </div>

            </div>

        </div>


        <div class="actions">

            <a
                href="<%= request.getContextPath() %>/doctor/appointments"
                class="action-btn secondary-btn">

                &larr; Back to Appointments

            </a>

        </div>

    </section>


<%
    } else {
%>


    <!-- PATIENT NOT FOUND -->

    <div class="empty-card">

        <div class="empty-icon">
            !
        </div>

        <h2>
            Patient Not Found
        </h2>

        <p>
            The requested patient information could not be found.
        </p>

        <a
            href="<%= request.getContextPath() %>/doctor/appointments"
            class="action-btn primary-btn">

            Back to Appointments

        </a>

    </div>


<%
    }
%>


</main>



<!-- =========================
     FOOTER
========================= -->

<footer>

    CareBridge &middot;
    Healthcare Appointment & Clinical Workflow Platform
    &middot; 2026

</footer>


</body>

</html>