<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.carebridge.dto.AppointmentDTO"%>
<%@ page import="com.carebridge.dto.ConsultationDTO"%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta http-equiv="Content-Type"
          content="text/html; charset=UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Clinical Consultation | CareBridge</title>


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
                    #eef7fb 0%,
                    #f8fbfd 50%,
                    #eef5fb 100%
                );

            color: #172b3f;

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
                    #071c32,
                    #0b3556
                );

            display: flex;

            align-items: center;

            justify-content: space-between;

            padding: 0 6%;

            color: white;

            box-shadow:
                0 8px 30px
                rgba(8, 38, 65, 0.16);
        }


        .brand {
            display: flex;

            align-items: center;

            gap: 12px;
        }


        .brand-logo {
            width: 43px;
            height: 43px;

            border-radius: 12px;

            background:
                linear-gradient(
                    135deg,
                    #20d7c5,
                    #4aa8ff
                );

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 18px;

            font-weight: 800;
        }


        .brand-info h2 {
            font-size: 21px;

            letter-spacing: .2px;
        }


        .brand-info span {
            display: block;

            font-size: 11px;

            color: #9eb6cc;

            margin-top: 2px;
        }


        .header-right {
            display: flex;

            align-items: center;

            gap: 15px;
        }


        .portal-text {
            font-size: 13px;

            color: #c6d7e6;
        }


        .back-btn {
            text-decoration: none;

            color: white;

            border:
                1px solid
                rgba(255,255,255,.2);

            padding: 9px 16px;

            border-radius: 9px;

            font-size: 13px;

            transition: .25s;
        }


        .back-btn:hover {
            background:
                rgba(255,255,255,.1);

            border-color: #35d7c6;
        }


        /* =========================
           MAIN
        ========================= */

        main {
            max-width: 1180px;

            margin: auto;

            padding:
                38px 24px 70px;
        }


        .top-back {
            display: inline-flex;

            align-items: center;

            gap: 7px;

            text-decoration: none;

            color: #286888;

            font-size: 14px;

            font-weight: 600;

            margin-bottom: 24px;

            transition: .2s;
        }


        .top-back:hover {
            color: #079d99;

            transform:
                translateX(-3px);
        }


        .page-heading {
            margin-bottom: 27px;
        }


        .page-heading h1 {
            font-size: 32px;

            color: #102a43;

            margin-bottom: 7px;
        }


        .page-heading p {
            color: #728397;

            font-size: 14px;
        }


        /* =========================
           PATIENT / APPOINTMENT HERO
        ========================= */

        .appointment-card {

            background:
                linear-gradient(
                    135deg,
                    #0a2947,
                    #0b4667
                );

            color: white;

            border-radius: 23px;

            padding: 27px 30px;

            display: flex;

            align-items: center;

            justify-content: space-between;

            gap: 25px;

            margin-bottom: 25px;

            box-shadow:
                0 18px 42px
                rgba(9, 56, 86, .18);

            position: relative;

            overflow: hidden;
        }


        .appointment-card::after {

            content: "";

            position: absolute;

            width: 300px;

            height: 300px;

            border-radius: 50%;

            right: -110px;

            top: -150px;

            background:
                rgba(46,214,196,.09);
        }


        .patient-section {

            display: flex;

            align-items: center;

            gap: 18px;

            position: relative;

            z-index: 1;
        }


        .patient-avatar {

            width: 72px;

            height: 72px;

            border-radius: 20px;

            background:
                linear-gradient(
                    135deg,
                    #34d6c4,
                    #4ba7ff
                );

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 25px;

            font-weight: 800;

            box-shadow:
                0 9px 25px
                rgba(0,0,0,.18);
        }


        .patient-info h2 {

            font-size: 23px;

            margin-bottom: 6px;
        }


        .patient-info p {

            color: #b7cfdf;

            font-size: 13px;

            margin-bottom: 8px;
        }


        .patient-id {

            display: inline-block;

            background:
                rgba(255,255,255,.1);

            border-radius: 8px;

            padding: 6px 10px;

            font-size: 11px;

            color: #d4e7f3;
        }


        .appointment-meta {

            position: relative;

            z-index: 1;

            display: flex;

            gap: 10px;

            flex-wrap: wrap;

            justify-content: flex-end;
        }


        .meta-box {

            min-width: 110px;

            padding: 11px 13px;

            border-radius: 11px;

            background:
                rgba(255,255,255,.08);

            border:
                1px solid
                rgba(255,255,255,.08);
        }


        .meta-label {

            color: #9fb9cd;

            font-size: 10px;

            text-transform: uppercase;

            letter-spacing: .7px;

            margin-bottom: 5px;
        }


        .meta-value {

            color: white;

            font-size: 13px;

            font-weight: 700;
        }


        /* =========================
           LAYOUT
        ========================= */

        .workspace {

            display: grid;

            grid-template-columns:
                1fr
                330px;

            gap: 24px;

            align-items: start;
        }


        .card {

            background: white;

            border:
                1px solid #e4edf3;

            border-radius: 20px;

            box-shadow:
                0 10px 30px
                rgba(30,70,95,.07);

            padding: 27px;
        }


        /* =========================
           FORM HEADER
        ========================= */

        .card-header {

            display: flex;

            align-items: center;

            justify-content: space-between;

            margin-bottom: 23px;

            padding-bottom: 17px;

            border-bottom:
                1px solid #edf1f5;
        }


        .card-title {

            color: #132d46;

            font-size: 19px;

            font-weight: 750;
        }


        .card-subtitle {

            color: #8190a0;

            font-size: 12px;

            margin-top: 4px;
        }


        .live-status {

            display: flex;

            align-items: center;

            gap: 7px;

            color: #148d73;

            background: #eaf9f4;

            border:
                1px solid #d3f0e7;

            border-radius: 9px;

            padding: 8px 11px;

            font-size: 11px;

            font-weight: 700;
        }


        .live-dot {

            width: 7px;

            height: 7px;

            border-radius: 50%;

            background: #18b58c;
        }


        /* =========================
           FORM
        ========================= */

        .form-group {

            margin-bottom: 22px;
        }


        .form-group label {

            display: block;

            font-size: 13px;

            color: #2a4055;

            font-weight: 700;

            margin-bottom: 8px;
        }


        .required {

            color: #d9556b;
        }


        textarea {

            width: 100%;

            border:
                1px solid #dbe5ec;

            background: #fbfdff;

            border-radius: 12px;

            padding: 14px 15px;

            font-family:
                "Segoe UI",
                Arial,
                sans-serif;

            font-size: 13px;

            color: #253b50;

            resize: vertical;

            min-height: 125px;

            outline: none;

            transition: .2s;
        }


        textarea:focus {

            border-color: #2bbeb4;

            background: white;

            box-shadow:
                0 0 0 3px
                rgba(43,190,180,.09);
        }


        .textarea-large {

            min-height: 145px;
        }


        .helper {

            color: #8997a6;

            font-size: 11px;

            margin-top: 6px;
        }


        /* =========================
           FORM FOOTER
        ========================= */

        .form-actions {

            display: flex;

            align-items: center;

            justify-content: space-between;

            gap: 15px;

            margin-top: 27px;

            padding-top: 20px;

            border-top:
                1px solid #edf1f5;
        }


        .action-left {

            color: #7d8c9b;

            font-size: 11px;

            line-height: 1.5;
        }


        .action-buttons {

            display: flex;

            gap: 10px;
        }


        .btn {

            border: none;

            text-decoration: none;

            cursor: pointer;

            padding: 12px 19px;

            border-radius: 10px;

            font-size: 13px;

            font-weight: 700;

            transition: .25s;
        }


        .btn-secondary {

            background: #edf5fa;

            color: #286888;

            border:
                1px solid #dbe9f1;
        }


        .btn-secondary:hover {

            background: #e3f0f6;
        }


        .btn-primary {

            color: white;

            background:
                linear-gradient(
                    135deg,
                    #0db8ad,
                    #168bd1
                );

            box-shadow:
                0 7px 18px
                rgba(20,146,185,.18);
        }


        .btn-primary:hover {

            transform:
                translateY(-2px);

            box-shadow:
                0 10px 23px
                rgba(20,146,185,.27);
        }


        /* =========================
           RIGHT SIDEBAR
        ========================= */

        .side-card {

            margin-bottom: 20px;
        }


        .side-title {

            font-size: 16px;

            font-weight: 750;

            color: #16324c;

            margin-bottom: 17px;
        }


        .info-row {

            padding: 13px 0;

            border-bottom:
                1px solid #edf1f5;
        }


        .info-row:last-child {

            border-bottom: none;

            padding-bottom: 0;
        }


        .info-label {

            color: #8a98a6;

            font-size: 10px;

            text-transform: uppercase;

            letter-spacing: .7px;

            font-weight: 700;

            margin-bottom: 5px;
        }


        .info-value {

            color: #294158;

            font-size: 13px;

            font-weight: 600;

            word-break: break-word;
        }


        /* =========================
           CLINICAL FLOW
        ========================= */

        .flow {

            display: flex;

            flex-direction: column;

            gap: 0;
        }


        .flow-item {

            display: flex;

            gap: 12px;

            position: relative;

            padding-bottom: 19px;
        }


        .flow-item:last-child {

            padding-bottom: 0;
        }


        .flow-item:not(:last-child)::before {

            content: "";

            position: absolute;

            width: 1px;

            height: calc(100% - 23px);

            left: 11px;

            top: 24px;

            background: #dce8ef;
        }


        .flow-number {

            width: 23px;

            height: 23px;

            min-width: 23px;

            border-radius: 7px;

            background: #e8f6f7;

            color: #119d99;

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 11px;

            font-weight: 800;

            position: relative;

            z-index: 1;
        }


        .flow-content strong {

            display: block;

            color: #2a4155;

            font-size: 12px;

            margin-bottom: 3px;
        }


        .flow-content span {

            color: #8a98a6;

            font-size: 11px;

            line-height: 1.4;
        }


        /* =========================
           NOTICE
        ========================= */

        .notice {

            background:
                linear-gradient(
                    135deg,
                    #f1faf9,
                    #f5fbff
                );

            border:
                1px solid #dcefed;

            border-radius: 14px;

            padding: 15px;

            margin-top: 18px;
        }


        .notice-title {

            color: #167c79;

            font-size: 12px;

            font-weight: 750;

            margin-bottom: 5px;
        }


        .notice-text {

            color: #708391;

            font-size: 11px;

            line-height: 1.6;
        }


        /* =========================
           SUCCESS / ERROR
        ========================= */

        .alert {

            padding: 13px 15px;

            border-radius: 11px;

            margin-bottom: 20px;

            font-size: 13px;

            font-weight: 600;
        }


        .success {

            background: #eaf9f2;

            color: #147a58;

            border:
                1px solid #d0efdf;
        }


        .error {

            background: #fff0f2;

            color: #b23d55;

            border:
                1px solid #f4d3da;
        }


        /* =========================
           FOOTER
        ========================= */

        footer {

            text-align: center;

            padding: 25px;

            color: #8796a5;

            font-size: 11px;
        }


        /* =========================
           RESPONSIVE
        ========================= */

        @media (max-width: 900px) {

            .workspace {

                grid-template-columns: 1fr;
            }

            .appointment-card {

                align-items: flex-start;

                flex-direction: column;
            }

            .appointment-meta {

                justify-content: flex-start;
            }

        }


        @media (max-width: 600px) {

            header {

                padding: 0 18px;
            }

            .portal-text {

                display: none;
            }

            main {

                padding:
                    30px 16px 55px;
            }

            .page-heading h1 {

                font-size: 26px;
            }

            .appointment-card {

                padding: 22px;

                border-radius: 18px;
            }

            .patient-avatar {

                width: 62px;

                height: 62px;
            }

            .patient-info h2 {

                font-size: 20px;
            }

            .appointment-meta {

                width: 100%;
            }

            .meta-box {

                flex: 1;

                min-width: 95px;
            }

            .card {

                padding: 20px;
            }

            .form-actions {

                align-items: stretch;

                flex-direction: column;
            }

            .action-buttons {

                width: 100%;

                flex-direction: column;
            }

            .btn {

                width: 100%;

                text-align: center;
            }

        }

    </style>

</head>


<body>


<%

    AppointmentDTO appointment =
        (AppointmentDTO)
        request.getAttribute("appointment");


    ConsultationDTO consultation =
        (ConsultationDTO)
        request.getAttribute("consultation");


    String patientName =
        "Patient";


    String patientInitial =
        "P";


    if (appointment != null) {

        if (appointment.getPatientName() != null &&
            !appointment.getPatientName()
                .trim().isEmpty()) {

            patientName =
                appointment.getPatientName();
        }


        patientInitial =
            patientName
                .substring(0, 1)
                .toUpperCase();
    }

%>


<!-- =========================
     HEADER
========================= -->

<header>

    <div class="brand">

        <div class="brand-logo">
            CB
        </div>

        <div class="brand-info">

            <h2>CareBridge</h2>

            <span>
                Healthcare Appointment & Clinical Workflow Platform
            </span>

        </div>

    </div>


    <div class="header-right">

        <span class="portal-text">
            Doctor Portal
        </span>

        <a
            href="<%= request.getContextPath() %>/doctor/appointments"
            class="back-btn">

            Back to Appointments

        </a>

    </div>

</header>



<!-- =========================
     MAIN
========================= -->

<main>


    <a
        href="<%= request.getContextPath() %>/doctor/appointments"
        class="top-back">

        &larr; Back to Appointments

    </a>


    <div class="page-heading">

        <h1>
            Clinical Consultation
        </h1>

        <p>
            Record the patient's symptoms, diagnosis and clinical notes.
        </p>

    </div>



<%
    String success =
        request.getParameter("success");

    String error =
        request.getParameter("error");
%>


<%
    if ("true".equals(success)) {
%>

    <div class="alert success">

        Consultation saved successfully.

    </div>

<%
    }
%>


<%
    if ("true".equals(error)) {
%>

    <div class="alert error">

        Unable to save the consultation.
        Please try again.

    </div>

<%
    }
%>



<%
    if (appointment != null) {
%>


    <!-- =========================
         APPOINTMENT HEADER
    ========================= -->

    <section class="appointment-card">


        <div class="patient-section">

            <div class="patient-avatar">

                <%= patientInitial %>

            </div>


            <div class="patient-info">

                <h2>
                    <%= patientName %>
                </h2>

                <p>
                    Clinical consultation workspace
                </p>

                <span class="patient-id">

                    Patient ID:
                    #<%= appointment.getPatientId() %>

                    &nbsp;&nbsp; | &nbsp;&nbsp;

                    Appointment:
                    #<%= appointment.getAppointmentId() %>

                </span>

            </div>

        </div>



        <div class="appointment-meta">


            <div class="meta-box">

                <div class="meta-label">
                    Date
                </div>

                <div class="meta-value">

                    <%= appointment.getAppointmentDate() %>

                </div>

            </div>


            <div class="meta-box">

                <div class="meta-label">
                    Start
                </div>

                <div class="meta-value">

                    <%= appointment.getStartTime() %>

                </div>

            </div>


            <div class="meta-box">

                <div class="meta-label">
                    End
                </div>

                <div class="meta-value">

                    <%= appointment.getEndTime() %>

                </div>

            </div>


        </div>


    </section>



    <!-- =========================
         WORKSPACE
    ========================= -->

    <div class="workspace">


        <!-- =====================
             CONSULTATION FORM
        ===================== -->

        <section class="card">


            <div class="card-header">

                <div>

                    <div class="card-title">

                        Consultation Record

                    </div>

                    <div class="card-subtitle">

                        Enter clinical findings and doctor's assessment

                    </div>

                </div>


                <div class="live-status">

                    <span class="live-dot"></span>

                    Consultation

                </div>

            </div>



            <!-- =====================
                 FORM
            ===================== -->

            <form
                action="<%= request.getContextPath() %>/doctor/consultation"
                method="post">


                <input
                    type="hidden"
                    name="appointmentId"
                    value="<%= appointment.getAppointmentId() %>">


                <input
                    type="hidden"
                    name="patientId"
                    value="<%= appointment.getPatientId() %>">



                <!-- SYMPTOMS -->

                <div class="form-group">

                    <label>

                        Patient Symptoms
                        <span class="required">*</span>

                    </label>


                    <textarea
                        name="symptoms"
                        placeholder="Describe the patient's symptoms, complaints and observed symptoms..."
                        required><%= consultation != null &&
                        consultation.getSymptoms() != null
                        ? consultation.getSymptoms()
                        : "" %></textarea>


                    <div class="helper">

                        Include duration, severity and important observations where applicable.

                    </div>

                </div>



                <!-- DIAGNOSIS -->

                <div class="form-group">

                    <label>

                        Diagnosis
                        <span class="required">*</span>

                    </label>


                    <textarea
                        name="diagnosis"
                        placeholder="Enter the clinical diagnosis or assessment..."
                        required><%= consultation != null &&
                        consultation.getDiagnosis() != null
                        ? consultation.getDiagnosis()
                        : "" %></textarea>


                    <div class="helper">

                        Record the doctor's clinical assessment.

                    </div>

                </div>



                <!-- NOTES -->

                <div class="form-group">

                    <label>

                        Consultation Notes

                    </label>


                    <textarea
                        class="textarea-large"
                        name="consultationNotes"
                        placeholder="Add treatment notes, recommendations, follow-up instructions or additional clinical observations..."><%= consultation != null &&
                        consultation.getConsultationNotes() != null
                        ? consultation.getConsultationNotes()
                        : "" %></textarea>


                    <div class="helper">

                        These notes will become part of the patient's clinical record.

                    </div>

                </div>



                <!-- ACTIONS -->

                <div class="form-actions">


                    <div class="action-left">

                        Review all information before saving.
                        <br>
                        The consultation will be linked to this appointment.

                    </div>


                    <div class="action-buttons">


                        <a
                            href="<%= request.getContextPath() %>/doctor/appointments"
                            class="btn btn-secondary">

                            Cancel

                        </a>


                        <button
                            type="submit"
                            class="btn btn-primary">

                            Save Consultation

                        </button>


                    </div>


                </div>


            </form>


        </section>



        <!-- =====================
             SIDEBAR
        ===================== -->

        <aside>


            <!-- APPOINTMENT INFO -->

            <section class="card side-card">

                <div class="side-title">

                    Appointment Information

                </div>


                <div class="info-row">

                    <div class="info-label">
                        Appointment ID
                    </div>

                    <div class="info-value">
                        #<%= appointment.getAppointmentId() %>
                    </div>

                </div>


                <div class="info-row">

                    <div class="info-label">
                        Patient ID
                    </div>

                    <div class="info-value">
                        #<%= appointment.getPatientId() %>
                    </div>

                </div>


                <div class="info-row">

                    <div class="info-label">
                        Appointment Date
                    </div>

                    <div class="info-value">
                        <%= appointment.getAppointmentDate() %>
                    </div>

                </div>


                <div class="info-row">

                    <div class="info-label">
                        Time
                    </div>

                    <div class="info-value">

                        <%= appointment.getStartTime() %>
                        -
                        <%= appointment.getEndTime() %>

                    </div>

                </div>


                <div class="info-row">

                    <div class="info-label">
                        Reason
                    </div>

                    <div class="info-value">

<%
    String reason =
        appointment.getReason();

    if (reason == null ||
        reason.trim().isEmpty()) {
%>

                        No reason provided.

<%
    } else {
%>

                        <%= reason %>

<%
    }
%>

                    </div>

                </div>

            </section>



            <!-- CLINICAL FLOW -->

            <section class="card side-card">

                <div class="side-title">

                    Clinical Workflow

                </div>


                <div class="flow">


                    <div class="flow-item">

                        <div class="flow-number">
                            1
                        </div>

                        <div class="flow-content">

                            <strong>
                                Review Patient
                            </strong>

                            <span>
                                Check patient information and appointment details.
                            </span>

                        </div>

                    </div>



                    <div class="flow-item">

                        <div class="flow-number">
                            2
                        </div>

                        <div class="flow-content">

                            <strong>
                                Record Symptoms
                            </strong>

                            <span>
                                Document the patient's current complaints.
                            </span>

                        </div>

                    </div>



                    <div class="flow-item">

                        <div class="flow-number">
                            3
                        </div>

                        <div class="flow-content">

                            <strong>
                                Enter Diagnosis
                            </strong>

                            <span>
                                Add the clinical assessment.
                            </span>

                        </div>

                    </div>



                    <div class="flow-item">

                        <div class="flow-number">
                            4
                        </div>

                        <div class="flow-content">

                            <strong>
                                Save Consultation
                            </strong>

                            <span>
                                Store the consultation in the clinical record.
                            </span>

                        </div>

                    </div>


                </div>


                <div class="notice">

                    <div class="notice-title">

                        Next Step

                    </div>

                    <div class="notice-text">

                        After saving the consultation,
                        you can continue with the prescription workflow
                        for this patient.

                    </div>

                </div>


            </section>


        </aside>


    </div>


<%
    } else {
%>


    <!-- =========================
         APPOINTMENT NOT FOUND
    ========================= -->

    <section class="card"
             style="text-align:center;padding:70px 25px;">

        <div style="
            width:70px;
            height:70px;
            margin:0 auto 18px;
            border-radius:20px;
            background:#eef6fb;
            display:flex;
            align-items:center;
            justify-content:center;
            color:#3485a8;
            font-size:25px;
            font-weight:800;
        ">

            !

        </div>


        <h2 style="
            color:#17334c;
            margin-bottom:8px;
        ">

            Appointment Not Found

        </h2>


        <p style="
            color:#81909e;
            font-size:14px;
            margin-bottom:22px;
        ">

            The requested appointment could not be found.

        </p>


        <a
            href="<%= request.getContextPath() %>/doctor/appointments"
            class="btn btn-primary">

            Back to Appointments

        </a>

    </section>


<%
    }
%>


</main>



<footer>

    CareBridge &middot;
    Healthcare Appointment & Clinical Workflow Platform
    &middot; 2026

</footer>


</body>

</html>