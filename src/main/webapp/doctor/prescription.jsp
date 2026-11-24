<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.carebridge.dto.AppointmentDTO" %>
<%@ page import="com.carebridge.dto.ConsultationDTO" %>
<%@ page import="com.carebridge.dto.PrescriptionDTO" %>

<%
    AppointmentDTO appointment =
            (AppointmentDTO) request.getAttribute("appointment");

    ConsultationDTO consultation =
            (ConsultationDTO) request.getAttribute("consultation");

    PrescriptionDTO prescription =
            (PrescriptionDTO) request.getAttribute("prescription");

    String success =
            request.getParameter("success");

    String error =
            request.getParameter("error");
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>CareBridge | Create Prescription</title>

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/css/style.css">

    <style>

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family:
                "Segoe UI",
                Arial,
                sans-serif;

            background:
                linear-gradient(
                    135deg,
                    #f3f8ff 0%,
                    #f8fbff 45%,
                    #eef7f6 100%
                );

            color: #172033;
            min-height: 100vh;
        }

        /* =====================================================
           HEADER
        ===================================================== */

        .top-header {
            background:
                linear-gradient(
                    135deg,
                    #071a33,
                    #0b2e52
                );

            color: white;
            min-height: 76px;

            display: flex;
            align-items: center;
            justify-content: space-between;

            padding: 0 6%;

            box-shadow:
                0 8px 30px rgba(0, 0, 0, 0.12);

            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 13px;
        }

        .brand-icon {
            width: 44px;
            height: 44px;

            border-radius: 13px;

            display: flex;
            align-items: center;
            justify-content: center;

            background:
                linear-gradient(
                    135deg,
                    #22c7b7,
                    #159cdb
                );

            font-size: 23px;

            box-shadow:
                0 7px 20px rgba(34, 199, 183, 0.25);
        }

        .brand-text h1 {
            font-size: 21px;
            font-weight: 800;
            letter-spacing: .2px;
        }

        .brand-text span {
            display: block;
            margin-top: 2px;

            color: #9db5cf;
            font-size: 12px;
        }

        .header-nav {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .nav-btn {
            text-decoration: none;
            color: #dce9f7;

            padding: 10px 17px;

            border-radius: 10px;

            font-size: 14px;
            font-weight: 600;

            transition: .25s;
        }

        .nav-btn:hover {
            background: rgba(255,255,255,.10);
            color: white;
        }

        .logout-btn {
            background: rgba(255,255,255,.10);
            border: 1px solid rgba(255,255,255,.14);
        }

        /* =====================================================
           MAIN
        ===================================================== */

        .page-wrapper {
            width: min(1180px, 92%);
            margin: 42px auto 70px;
        }

        .page-heading {
            margin-bottom: 28px;
        }

        .page-heading .eyebrow {
            color: #168b9c;
            font-size: 12px;
            font-weight: 800;

            letter-spacing: 1.5px;
            text-transform: uppercase;

            margin-bottom: 7px;
        }

        .page-heading h2 {
            font-size: clamp(28px, 4vw, 38px);
            color: #10223b;
            margin-bottom: 8px;
        }

        .page-heading p {
            color: #68778d;
            font-size: 15px;
        }

        /* =====================================================
           ALERTS
        ===================================================== */

        .alert {
            border-radius: 14px;
            padding: 15px 18px;

            margin-bottom: 22px;

            display: flex;
            align-items: center;
            gap: 12px;

            font-size: 14px;
            font-weight: 600;
        }

        .success-alert {
            background: #eaf9f1;
            border: 1px solid #bce9cf;
            color: #187447;
        }

        .error-alert {
            background: #fff0f0;
            border: 1px solid #f1c4c4;
            color: #b32626;
        }

        .alert-icon {
            width: 32px;
            height: 32px;

            border-radius: 50%;

            display: flex;
            align-items: center;
            justify-content: center;

            background: rgba(255,255,255,.75);
        }

        /* =====================================================
           SUMMARY GRID
        ===================================================== */

        .summary-grid {
            display: grid;

            grid-template-columns:
                repeat(3, 1fr);

            gap: 18px;

            margin-bottom: 24px;
        }

        .summary-card {
            background: rgba(255,255,255,.94);

            border: 1px solid #e4ebf3;

            border-radius: 18px;

            padding: 22px;

            box-shadow:
                0 12px 35px rgba(18, 43, 70, .07);

            position: relative;
            overflow: hidden;
        }

        .summary-card::before {
            content: "";

            position: absolute;

            left: 0;
            top: 0;

            width: 100%;
            height: 4px;

            background:
                linear-gradient(
                    90deg,
                    #1db7a7,
                    #159cdb
                );
        }

        .card-label {
            color: #75849a;
            font-size: 12px;

            text-transform: uppercase;
            letter-spacing: .8px;

            font-weight: 800;

            margin-bottom: 9px;
        }

        .card-value {
            color: #12243e;
            font-size: 19px;
            font-weight: 800;
        }

        .card-small {
            color: #738197;
            font-size: 13px;
            margin-top: 5px;
        }

        .status-pill {
            display: inline-flex;
            align-items: center;
            gap: 7px;

            padding: 7px 12px;

            border-radius: 30px;

            background: #eaf9f1;
            color: #17804d;

            font-size: 12px;
            font-weight: 800;
        }

        .status-dot {
            width: 7px;
            height: 7px;

            border-radius: 50%;
            background: #1aaa67;
        }

        /* =====================================================
           SECTION CARD
        ===================================================== */

        .content-card {
            background: rgba(255,255,255,.97);

            border: 1px solid #e3eaf2;

            border-radius: 22px;

            box-shadow:
                0 18px 55px rgba(19, 46, 77, .08);

            margin-bottom: 24px;

            overflow: hidden;
        }

        .section-header {
            padding: 23px 27px;

            border-bottom: 1px solid #edf1f6;

            display: flex;
            justify-content: space-between;
            align-items: center;

            gap: 15px;
        }

        .section-title {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .section-icon {
            width: 42px;
            height: 42px;

            border-radius: 12px;

            display: flex;
            align-items: center;
            justify-content: center;

            background: #eaf8fa;
            color: #108d9c;

            font-size: 19px;
        }

        .section-title h3 {
            font-size: 18px;
            color: #172941;
        }

        .section-title p {
            color: #78879a;
            font-size: 12px;
            margin-top: 3px;
        }

        .section-body {
            padding: 27px;
        }

        /* =====================================================
           CONSULTATION
        ===================================================== */

        .consultation-grid {
            display: grid;

            grid-template-columns:
                repeat(2, 1fr);

            gap: 18px;
        }

        .consultation-box {
            background: #f7faff;

            border: 1px solid #e3ebf5;

            border-radius: 14px;

            padding: 18px;
        }

        .consultation-box.full {
            grid-column: 1 / -1;
        }

        .consultation-label {
            color: #728198;

            font-size: 11px;
            font-weight: 800;

            letter-spacing: .7px;
            text-transform: uppercase;

            margin-bottom: 8px;
        }

        .consultation-value {
            color: #1b2b43;

            font-size: 14px;
            line-height: 1.7;

            white-space: pre-wrap;
        }

        /* =====================================================
           FORM
        ===================================================== */

        .form-group {
            margin-bottom: 22px;
        }

        .form-label {
            display: block;

            color: #243650;

            font-size: 13px;
            font-weight: 800;

            margin-bottom: 9px;
        }

        .form-hint {
            color: #8794a7;
            font-size: 11px;
            font-weight: 500;
            margin-left: 4px;
        }

        .form-control {
            width: 100%;

            border: 1px solid #dbe4ee;

            background: #fbfdff;

            border-radius: 11px;

            padding: 13px 14px;

            font-family: inherit;
            font-size: 14px;

            color: #182840;

            outline: none;

            transition:
                border-color .2s,
                box-shadow .2s,
                background .2s;
        }

        .form-control:focus {
            background: white;

            border-color: #18a8b7;

            box-shadow:
                0 0 0 4px rgba(24,168,183,.10);
        }

        textarea.form-control {
            resize: vertical;
            min-height: 125px;
        }

        /* =====================================================
           MEDICINE HEADER
        ===================================================== */

        .medicine-section-head {
            display: flex;

            align-items: center;
            justify-content: space-between;

            gap: 15px;

            margin-bottom: 18px;
        }

        .medicine-section-head h3 {
            color: #172941;
            font-size: 18px;
        }

        .medicine-section-head p {
            color: #7a899c;
            font-size: 12px;
            margin-top: 4px;
        }

        .add-button {
            border: none;

            background:
                linear-gradient(
                    135deg,
                    #139e90,
                    #1289b7
                );

            color: white;

            padding: 11px 17px;

            border-radius: 10px;

            font-family: inherit;
            font-size: 13px;
            font-weight: 800;

            cursor: pointer;

            box-shadow:
                0 8px 18px rgba(18,145,160,.18);

            transition: .25s;
        }

        .add-button:hover {
            transform: translateY(-2px);

            box-shadow:
                0 12px 24px rgba(18,145,160,.25);
        }

        /* =====================================================
           MEDICINE CARD
        ===================================================== */

        .medicine-box {
            position: relative;

            background:
                linear-gradient(
                    135deg,
                    #fbfdff,
                    #f5faff
                );

            border: 1px solid #dfe8f1;

            border-radius: 17px;

            padding: 23px;

            margin-bottom: 18px;

            transition:
                transform .2s,
                box-shadow .2s,
                border-color .2s;
        }

        .medicine-box:hover {
            border-color: #cbdce9;

            box-shadow:
                0 12px 30px rgba(21,58,88,.07);

            transform: translateY(-1px);
        }

        .medicine-top {
            display: flex;

            justify-content: space-between;
            align-items: center;

            margin-bottom: 20px;
        }

        .medicine-title {
            display: flex;
            align-items: center;
            gap: 11px;
        }

        .medicine-number {
            width: 34px;
            height: 34px;

            border-radius: 10px;

            display: flex;
            align-items: center;
            justify-content: center;

            background: #e5f7f7;
            color: #108b8f;

            font-size: 13px;
            font-weight: 900;
        }

        .medicine-title h4 {
            color: #172b45;
            font-size: 16px;
        }

        .medicine-title span {
            display: block;

            color: #8996a8;
            font-size: 11px;

            margin-top: 2px;
        }

        .remove-button {
            border: 1px solid #f0caca;

            background: #fff5f5;

            color: #c23838;

            padding: 8px 12px;

            border-radius: 9px;

            cursor: pointer;

            font-family: inherit;
            font-size: 11px;
            font-weight: 800;

            transition: .2s;
        }

        .remove-button:hover {
            background: #ffe7e7;
            border-color: #e9a8a8;
        }

        .medicine-grid {
            display: grid;

            grid-template-columns:
                repeat(2, 1fr);

            gap: 17px;
        }

        .medicine-grid .full {
            grid-column: 1 / -1;
        }

        /* =====================================================
           SAVE AREA
        ===================================================== */

        .save-area {
            display: flex;

            justify-content: space-between;
            align-items: center;

            gap: 20px;

            padding: 23px 27px;

            background:
                linear-gradient(
                    135deg,
                    #f6fbff,
                    #f2faf9
                );

            border-top: 1px solid #e4edf4;
        }

        .save-info {
            display: flex;
            align-items: center;
            gap: 10px;

            color: #6f7f92;
            font-size: 12px;
        }

        .save-info-icon {
            width: 32px;
            height: 32px;

            border-radius: 9px;

            display: flex;
            align-items: center;
            justify-content: center;

            background: #e3f6f5;
            color: #108c91;
        }

        .save-button {
            border: none;

            background:
                linear-gradient(
                    135deg,
                    #0e8e8c,
                    #1179b3
                );

            color: white;

            padding: 14px 24px;

            border-radius: 11px;

            font-family: inherit;

            font-size: 14px;
            font-weight: 800;

            cursor: pointer;

            box-shadow:
                0 10px 24px rgba(15,126,145,.22);

            transition: .25s;
        }

        .save-button:hover {
            transform: translateY(-2px);

            box-shadow:
                0 14px 28px rgba(15,126,145,.28);
        }

        /* =====================================================
           BACK BUTTON
        ===================================================== */

        .back-area {
            display: flex;
            justify-content: center;

            margin-top: 25px;
        }

        .back-button {
            display: inline-flex;

            align-items: center;
            gap: 8px;

            text-decoration: none;

            color: #31516f;

            background: white;

            border: 1px solid #dce5ee;

            padding: 11px 17px;

            border-radius: 10px;

            font-size: 13px;
            font-weight: 700;

            transition: .2s;
        }

        .back-button:hover {
            background: #f5f9fc;

            border-color: #cbd9e6;

            transform: translateY(-1px);
        }

        /* =====================================================
           FOOTER
        ===================================================== */

        footer {
            text-align: center;

            padding: 24px;

            color: #7d8ca0;

            font-size: 12px;
        }

        /* =====================================================
           RESPONSIVE
        ===================================================== */

        @media (max-width: 850px) {

            .summary-grid {
                grid-template-columns: 1fr;
            }

            .consultation-grid {
                grid-template-columns: 1fr;
            }

            .medicine-grid {
                grid-template-columns: 1fr;
            }

            .medicine-grid .full {
                grid-column: auto;
            }

            .save-area {
                flex-direction: column;
                align-items: stretch;
            }

            .save-button {
                width: 100%;
            }

        }

        @media (max-width: 650px) {

            .top-header {
                padding: 13px 4%;

                flex-direction: column;

                align-items: flex-start;

                gap: 12px;
            }

            .header-nav {
                width: 100%;
            }

            .nav-btn {
                flex: 1;
                text-align: center;
            }

            .page-wrapper {
                width: 94%;
                margin-top: 28px;
            }

            .section-header,
            .section-body,
            .save-area {
                padding: 19px;
            }

            .medicine-section-head {
                flex-direction: column;
                align-items: stretch;
            }

            .add-button {
                width: 100%;
            }

            .medicine-top {
                align-items: flex-start;
            }

        }

    </style>

</head>

<body>

<!-- =========================================================
     HEADER
========================================================= -->

<header class="top-header">

    <div class="brand">

        <div class="brand-icon">
            ✚
        </div>

        <div class="brand-text">

            <h1>CareBridge</h1>

            <span>Doctor Portal</span>

        </div>

    </div>


    <nav class="header-nav">

        <a
            class="nav-btn"
            href="<%= request.getContextPath() %>/doctor/appointments">
            ← Appointments
        </a>

        <a
            class="nav-btn logout-btn"
            href="<%= request.getContextPath() %>/logout">
            Logout
        </a>

    </nav>

</header>


<!-- =========================================================
     MAIN
========================================================= -->

<main class="page-wrapper">


    <!-- PAGE HEADING -->

    <div class="page-heading">

        <div class="eyebrow">
            Clinical Workflow
        </div>

        <h2>Create Prescription</h2>

        <p>
            Review the consultation and prescribe medicines
            for your patient.
        </p>

    </div>


    <!-- =====================================================
         SUCCESS
    ====================================================== -->

    <% if ("true".equals(success)) { %>

        <div class="alert success-alert">

            <div class="alert-icon">
                ✓
            </div>

            <div>
                Prescription saved successfully.
                The appointment has been completed.
            </div>

        </div>

    <% } %>


    <!-- =====================================================
         ERROR
    ====================================================== -->

    <% if ("true".equals(error)) { %>

        <div class="alert error-alert">

            <div class="alert-icon">
                !
            </div>

            <div>
                Failed to save prescription.
                Please check the details and try again.
            </div>

        </div>

    <% } %>


    <!-- =====================================================
         APPOINTMENT SUMMARY
    ====================================================== -->

    <div class="summary-grid">


        <div class="summary-card">

            <div class="card-label">
                Appointment
            </div>

            <div class="card-value">
                #<%= appointment.getAppointmentId() %>
            </div>

            <div class="card-small">
                Patient ID:
                <%= appointment.getPatientId() %>
            </div>

        </div>


        <div class="summary-card">

            <div class="card-label">
                Appointment Date
            </div>

            <div class="card-value">
                <%= appointment.getAppointmentDate() %>
            </div>

            <div class="card-small">

                <%= appointment.getStartTime() %>
                -
                <%= appointment.getEndTime() %>

            </div>

        </div>


        <div class="summary-card">

            <div class="card-label">
                Current Status
            </div>

            <div class="card-value">

                <span class="status-pill">

                    <span class="status-dot"></span>

                    <%= appointment.getStatus() %>

                </span>

            </div>

            <div class="card-small">
                Consultation ID:
                <%= consultation.getConsultationId() %>
            </div>

        </div>


    </div>


    <!-- =====================================================
         CONSULTATION DETAILS
    ====================================================== -->

    <section class="content-card">

        <div class="section-header">

            <div class="section-title">

                <div class="section-icon">
                    🩺
                </div>

                <div>

                    <h3>Consultation Summary</h3>

                    <p>
                        Review the doctor's clinical findings
                        before creating the prescription.
                    </p>

                </div>

            </div>

        </div>


        <div class="section-body">

            <div class="consultation-grid">


                <div class="consultation-box">

                    <div class="consultation-label">
                        Consultation ID
                    </div>

                    <div class="consultation-value">
                        #<%= consultation.getConsultationId() %>
                    </div>

                </div>


                <div class="consultation-box">

                    <div class="consultation-label">
                        Patient ID
                    </div>

                    <div class="consultation-value">
                        #<%= appointment.getPatientId() %>
                    </div>

                </div>


                <div class="consultation-box">

                    <div class="consultation-label">
                        Symptoms
                    </div>

                    <div class="consultation-value">

                        <%
                            String symptoms =
                                    consultation.getSymptoms();

                            if (symptoms != null &&
                                !symptoms.trim().isEmpty()) {

                                out.print(symptoms);

                            } else {

                                out.print("No symptoms recorded.");

                            }
                        %>

                    </div>

                </div>


                <div class="consultation-box">

                    <div class="consultation-label">
                        Diagnosis
                    </div>

                    <div class="consultation-value">

                        <%
                            String diagnosis =
                                    consultation.getDiagnosis();

                            if (diagnosis != null &&
                                !diagnosis.trim().isEmpty()) {

                                out.print(diagnosis);

                            } else {

                                out.print("No diagnosis recorded.");

                            }
                        %>

                    </div>

                </div>


            </div>

        </div>

    </section>


    <!-- =====================================================
         PRESCRIPTION FORM
    ====================================================== -->

    <form
        method="post"
        action="<%= request.getContextPath() %>/doctor/prescription">


        <!-- Hidden appointment ID -->

        <input
            type="hidden"
            name="appointmentId"
            value="<%= appointment.getAppointmentId() %>">


        <!-- Hidden consultation ID -->

        <input
            type="hidden"
            name="consultationId"
            value="<%= consultation.getConsultationId() %>">


        <!-- Hidden patient ID -->

        <input
            type="hidden"
            name="patientId"
            value="<%= appointment.getPatientId() %>">


        <!-- =================================================
             PRESCRIPTION NOTES
        ================================================== -->

        <section class="content-card">

            <div class="section-header">

                <div class="section-title">

                    <div class="section-icon">
                        📝
                    </div>

                    <div>

                        <h3>Prescription Notes</h3>

                        <p>
                            Add general instructions or
                            additional medical advice.
                        </p>

                    </div>

                </div>

            </div>


            <div class="section-body">

                <div class="form-group">

                    <label
                        class="form-label"
                        for="notes">

                        Doctor's Notes

                        <span class="form-hint">
                            Optional
                        </span>

                    </label>


                    <textarea
                        class="form-control"
                        id="notes"
                        name="notes"
                        rows="5"
                        placeholder="Enter prescription notes, lifestyle advice, follow-up instructions, etc."><%
                            if (prescription != null &&
                                prescription.getNotes() != null) {

                                out.print(
                                    prescription.getNotes()
                                );
                            }
                        %></textarea>

                </div>

            </div>

        </section>


        <!-- =================================================
             MEDICINES
        ================================================== -->

        <section class="content-card">


            <div class="section-header">

                <div class="section-title">

                    <div class="section-icon">
                        💊
                    </div>

                    <div>

                        <h3>Medicines</h3>

                        <p>
                            Add all medicines prescribed
                            during this consultation.
                        </p>

                    </div>

                </div>

            </div>


            <div class="section-body">


                <div class="medicine-section-head">

                    <div>

                        <h3>Prescribed Medicines</h3>

                        <p>
                            Medicine name is required.
                            Other fields are optional.
                        </p>

                    </div>


                    <button
                        type="button"
                        class="add-button"
                        onclick="addMedicine()">

                        + Add Medicine

                    </button>

                </div>


                <!-- MEDICINE CONTAINER -->

                <div id="medicineContainer">


                    <!-- =================================================
                         MEDICINE 1
                    ================================================== -->

                    <div class="medicine-box">


                        <div class="medicine-top">

                            <div class="medicine-title">

                                <div class="medicine-number">
                                    1
                                </div>

                                <div>

                                    <h4>
                                        Medicine 1
                                    </h4>

                                    <span>
                                        Medication details
                                    </span>

                                </div>

                            </div>


                            <button
                                type="button"
                                class="remove-button"
                                onclick="removeMedicine(this)">

                                Remove

                            </button>

                        </div>


                        <div class="medicine-grid">


                            <!-- MEDICINE NAME -->

                            <div class="form-group full">

                                <label class="form-label">

                                    Medicine Name

                                </label>

                                <input
                                    type="text"
                                    class="form-control"
                                    name="medicineName"
                                    placeholder="Example: Paracetamol 500 mg"
                                    required>

                            </div>


                            <!-- DOSAGE -->

                            <div class="form-group">

                                <label class="form-label">

                                    Dosage

                                </label>

                                <input
                                    type="text"
                                    class="form-control"
                                    name="dosage"
                                    placeholder="Example: 500 mg">

                            </div>


                            <!-- FREQUENCY -->

                            <div class="form-group">

                                <label class="form-label">

                                    Frequency

                                </label>

                                <input
                                    type="text"
                                    class="form-control"
                                    name="frequency"
                                    placeholder="Example: 2 times a day">

                            </div>


                            <!-- DURATION -->

                            <div class="form-group">

                                <label class="form-label">

                                    Duration

                                </label>

                                <input
                                    type="text"
                                    class="form-control"
                                    name="duration"
                                    placeholder="Example: 5 days">

                            </div>


                            <!-- INSTRUCTIONS -->

                            <div class="form-group">

                                <label class="form-label">

                                    Instructions

                                </label>

                                <input
                                    type="text"
                                    class="form-control"
                                    name="instructions"
                                    placeholder="Example: Take after food">

                            </div>


                        </div>

                    </div>


                </div>


            </div>


            <!-- SAVE AREA -->

            <div class="save-area">

                <div class="save-info">

                    <div class="save-info-icon">
                        ✓
                    </div>

                    <span>
                        Save the prescription after
                        reviewing all medicine details.
                    </span>

                </div>


                <button
                    type="submit"
                    class="save-button">

                    💾 Save Prescription

                </button>

            </div>


        </section>


    </form>


    <!-- =====================================================
         BACK
    ====================================================== -->

    <div class="back-area">

        <a
            class="back-button"
            href="<%= request.getContextPath() %>/doctor/appointments">

            ← Back to Doctor Appointments

        </a>

    </div>


</main>


<!-- =========================================================
     FOOTER
========================================================= -->

<footer>

    © 2026 CareBridge
    · Healthcare Appointment & Clinical Workflow Platform

</footer>


<!-- =========================================================
     JAVASCRIPT
========================================================= -->

<script>

    let medicineCount = 1;


    function addMedicine() {

        medicineCount++;

        const container =
            document.getElementById(
                "medicineContainer"
            );


        const medicineBox =
            document.createElement("div");


        medicineBox.className =
            "medicine-box";


        medicineBox.innerHTML = `

            <div class="medicine-top">

                <div class="medicine-title">

                    <div class="medicine-number">
                        ${medicineCount}
                    </div>

                    <div>

                        <h4>
                            Medicine ${medicineCount}
                        </h4>

                        <span>
                            Medication details
                        </span>

                    </div>

                </div>


                <button
                    type="button"
                    class="remove-button"
                    onclick="removeMedicine(this)">

                    Remove

                </button>

            </div>


            <div class="medicine-grid">


                <div class="form-group full">

                    <label class="form-label">
                        Medicine Name
                    </label>

                    <input
                        type="text"
                        class="form-control"
                        name="medicineName"
                        placeholder="Example: Paracetamol 500 mg"
                        required>

                </div>


                <div class="form-group">

                    <label class="form-label">
                        Dosage
                    </label>

                    <input
                        type="text"
                        class="form-control"
                        name="dosage"
                        placeholder="Example: 500 mg">

                </div>


                <div class="form-group">

                    <label class="form-label">
                        Frequency
                    </label>

                    <input
                        type="text"
                        class="form-control"
                        name="frequency"
                        placeholder="Example: 2 times a day">

                </div>


                <div class="form-group">

                    <label class="form-label">
                        Duration
                    </label>

                    <input
                        type="text"
                        class="form-control"
                        name="duration"
                        placeholder="Example: 5 days">

                </div>


                <div class="form-group">

                    <label class="form-label">
                        Instructions
                    </label>

                    <input
                        type="text"
                        class="form-control"
                        name="instructions"
                        placeholder="Example: Take after food">

                </div>


            </div>

        `;


        container.appendChild(
            medicineBox
        );

        renumberMedicines();
    }


    function removeMedicine(button) {

        const boxes =
            document.querySelectorAll(
                ".medicine-box"
            );


        if (boxes.length === 1) {

            alert(
                "At least one medicine is required."
            );

            return;
        }


        button
            .closest(".medicine-box")
            .remove();


        renumberMedicines();
    }


    function renumberMedicines() {

        const boxes =
            document.querySelectorAll(
                ".medicine-box"
            );


        boxes.forEach(
            (box, index) => {

                const number =
                    box.querySelector(
                        ".medicine-number"
                    );

                const title =
                    box.querySelector(
                        ".medicine-title h4"
                    );


                if (number) {
                    number.textContent =
                        index + 1;
                }


                if (title) {
                    title.textContent =
                        "Medicine " + (index + 1);
                }

            }
        );


        medicineCount =
            boxes.length;
    }

</script>


</body>

</html>