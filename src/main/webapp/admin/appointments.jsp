<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.carebridge.dto.AppointmentDTO"%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Manage Appointments | CareBridge</title>


    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }


        body {
            font-family:
                -apple-system,
                BlinkMacSystemFont,
                "Segoe UI",
                Roboto,
                Arial,
                sans-serif;

            background: #f5f7fb;
            color: #172033;
        }


        /* =====================================================
           HEADER
           ===================================================== */

        .header {
            height: 72px;
            background: #ffffff;

            display: flex;
            align-items: center;
            justify-content: space-between;

            padding: 0 42px;

            border-bottom: 1px solid #e8ebf2;

            position: sticky;
            top: 0;
            z-index: 100;
        }


        .brand {
            display: flex;
            align-items: center;
            gap: 12px;

            text-decoration: none;
            color: #172033;
        }


        .brand-icon {
            width: 40px;
            height: 40px;

            border-radius: 12px;

            background: linear-gradient(
                135deg,
                #0ea5e9,
                #2563eb
            );

            color: white;

            display: flex;
            align-items: center;
            justify-content: center;

            font-size: 21px;
            font-weight: 800;
        }


        .brand-text {
            font-size: 21px;
            font-weight: 800;
        }


        .brand-text span {
            color: #2563eb;
        }


        .nav {
            display: flex;
            align-items: center;
            gap: 8px;
        }


        .nav a {
            text-decoration: none;
            color: #64748b;

            padding: 10px 14px;

            border-radius: 9px;

            font-size: 14px;
            font-weight: 600;

            transition: 0.2s;
        }


        .nav a:hover {
            background: #eff6ff;
            color: #2563eb;
        }


        .nav a.active {
            background: #eff6ff;
            color: #2563eb;
        }


        .logout {
            color: #dc2626 !important;
        }


        .logout:hover {
            background: #fef2f2 !important;
            color: #dc2626 !important;
        }


        /* =====================================================
           MAIN
           ===================================================== */

        .main {
            max-width: 1450px;

            margin: 0 auto;

            padding: 36px 42px 60px;
        }


        .top-section {
            display: flex;
            align-items: flex-end;
            justify-content: space-between;

            gap: 20px;

            margin-bottom: 28px;
        }


        .page-title h1 {
            font-size: 30px;
            font-weight: 800;

            color: #172033;

            margin-bottom: 7px;
        }


        .page-title p {
            color: #64748b;
            font-size: 15px;
        }


        .back-btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;

            text-decoration: none;

            background: #ffffff;
            color: #475569;

            border: 1px solid #e2e8f0;

            padding: 11px 17px;

            border-radius: 10px;

            font-size: 14px;
            font-weight: 600;

            transition: 0.2s;
        }


        .back-btn:hover {
            border-color: #bfdbfe;
            color: #2563eb;
            background: #f8fbff;
        }


        /* =====================================================
           STAT CARD
           ===================================================== */

        .stat-card {
            background: #ffffff;

            border: 1px solid #e8ebf2;

            border-radius: 16px;

            padding: 22px 24px;

            margin-bottom: 24px;

            display: flex;
            align-items: center;
            gap: 18px;

            box-shadow:
                0 4px 18px rgba(15, 23, 42, 0.04);
        }


        .stat-icon {
            width: 52px;
            height: 52px;

            border-radius: 14px;

            background: #eff6ff;
            color: #2563eb;

            display: flex;
            align-items: center;
            justify-content: center;

            font-size: 23px;
            font-weight: 800;
        }


        .stat-info small {
            display: block;

            color: #64748b;

            font-size: 13px;

            margin-bottom: 4px;
        }


        .stat-info strong {
            font-size: 25px;
            color: #172033;
        }


        /* =====================================================
           TOOLBAR
           ===================================================== */

        .toolbar {
            background: #ffffff;

            border: 1px solid #e8ebf2;

            border-radius: 16px;

            padding: 18px;

            margin-bottom: 20px;

            display: flex;
            align-items: center;
            justify-content: space-between;

            gap: 15px;

            box-shadow:
                0 4px 18px rgba(15, 23, 42, 0.03);
        }


        .search-box {
            flex: 1;
            max-width: 450px;

            position: relative;
        }


        .search-box input {
            width: 100%;

            padding: 12px 15px 12px 42px;

            border: 1px solid #dbe2ea;

            border-radius: 10px;

            outline: none;

            font-size: 14px;

            color: #172033;

            transition: 0.2s;
        }


        .search-box input:focus {
            border-color: #60a5fa;

            box-shadow:
                0 0 0 3px rgba(37, 99, 235, 0.08);
        }


        .search-icon {
            position: absolute;

            left: 15px;
            top: 50%;

            transform: translateY(-50%);

            color: #94a3b8;

            font-size: 16px;
        }


        .result-text {
            color: #64748b;

            font-size: 13px;
        }


        /* =====================================================
           TABLE CARD
           ===================================================== */

        .table-card {
            background: #ffffff;

            border: 1px solid #e8ebf2;

            border-radius: 16px;

            overflow: hidden;

            box-shadow:
                0 5px 22px rgba(15, 23, 42, 0.04);
        }


        .table-wrapper {
            width: 100%;
            overflow-x: auto;
        }


        table {
            width: 100%;
            min-width: 1050px;

            border-collapse: collapse;
        }


        thead {
            background: #f8fafc;
        }


        th {
            padding: 15px 18px;

            text-align: left;

            color: #64748b;

            font-size: 12px;

            text-transform: uppercase;

            letter-spacing: 0.04em;

            font-weight: 700;

            border-bottom: 1px solid #e8ebf2;
        }


        td {
            padding: 17px 18px;

            border-bottom: 1px solid #eef1f5;

            font-size: 14px;

            color: #334155;

            vertical-align: middle;
        }


        tbody tr {
            transition: 0.2s;
        }


        tbody tr:hover {
            background: #f8fbff;
        }


        tbody tr:last-child td {
            border-bottom: none;
        }


        .appointment-id {
            color: #2563eb;
            font-weight: 700;
        }


        .person {
            display: flex;
            align-items: center;
            gap: 11px;
        }


        .avatar {
            width: 38px;
            height: 38px;

            border-radius: 11px;

            background: linear-gradient(
                135deg,
                #dbeafe,
                #bfdbfe
            );

            color: #1d4ed8;

            display: flex;
            align-items: center;
            justify-content: center;

            font-size: 13px;
            font-weight: 800;

            flex-shrink: 0;
        }


        .person-info strong {
            display: block;

            color: #1e293b;

            font-size: 14px;

            margin-bottom: 2px;
        }


        .person-info span {
            display: block;

            color: #94a3b8;

            font-size: 12px;
        }


        .doctor-avatar {
            background: linear-gradient(
                135deg,
                #dcfce7,
                #bbf7d0
            );

            color: #15803d;
        }


        .specialization {
            color: #64748b;

            font-size: 13px;
        }


        .date {
            font-weight: 650;
            color: #334155;
        }


        .time {
            margin-top: 3px;

            color: #64748b;

            font-size: 12px;
        }


        .reason {
            max-width: 190px;

            color: #64748b;

            font-size: 13px;

            line-height: 1.45;
        }


        /* =====================================================
           STATUS
           ===================================================== */

        .status {
            display: inline-flex;

            align-items: center;
            gap: 6px;

            padding: 6px 10px;

            border-radius: 999px;

            font-size: 11px;

            font-weight: 800;

            letter-spacing: 0.02em;
        }


        .status::before {
            content: "";

            width: 6px;
            height: 6px;

            border-radius: 50%;

            background: currentColor;
        }


        .requested {
            background: #fff7ed;
            color: #c2410c;
        }


        .confirmed {
            background: #ecfdf5;
            color: #15803d;
        }


        .completed {
            background: #eff6ff;
            color: #2563eb;
        }


        .cancelled {
            background: #fef2f2;
            color: #dc2626;
        }


        .rejected {
            background: #fef2f2;
            color: #b91c1c;
        }


        .rescheduled {
            background: #f5f3ff;
            color: #7c3aed;
        }


        .no_show {
            background: #f1f5f9;
            color: #475569;
        }


        /* =====================================================
           EMPTY STATE
           ===================================================== */

        .empty {
            padding: 70px 20px;

            text-align: center;
        }


        .empty-icon {
            width: 62px;
            height: 62px;

            border-radius: 16px;

            background: #eff6ff;

            color: #2563eb;

            margin: 0 auto 15px;

            display: flex;
            align-items: center;
            justify-content: center;

            font-size: 25px;
            font-weight: 800;
        }


        .empty h3 {
            font-size: 18px;

            color: #334155;

            margin-bottom: 7px;
        }


        .empty p {
            color: #94a3b8;

            font-size: 14px;
        }


        /* =====================================================
           RESPONSIVE
           ===================================================== */

        @media (max-width: 1000px) {

            .header {
                padding: 0 20px;
            }

            .nav {
                display: none;
            }

            .main {
                padding: 28px 20px 50px;
            }

            .top-section {
                align-items: flex-start;
                flex-direction: column;
            }

            .back-btn {
                align-self: flex-start;
            }
        }


        @media (max-width: 600px) {

            .header {
                height: 65px;
            }

            .brand-text {
                font-size: 18px;
            }

            .brand-icon {
                width: 36px;
                height: 36px;
            }

            .page-title h1 {
                font-size: 25px;
            }

            .toolbar {
                align-items: stretch;
                flex-direction: column;
            }

            .search-box {
                max-width: none;
            }
        }

    </style>

</head>


<body>


<!-- =====================================================
     HEADER
     ===================================================== -->

<header class="header">

    <a href="<%= request.getContextPath() %>/admin/dashboard"
       class="brand">

        <div class="brand-icon">
            +
        </div>

        <div class="brand-text">
            Care<span>Bridge</span>
        </div>

    </a>


    <nav class="nav">

        <a href="<%= request.getContextPath() %>/admin/dashboard">
            Dashboard
        </a>

        <a href="<%= request.getContextPath() %>/admin/users">
            Users
        </a>

        <a href="<%= request.getContextPath() %>/admin/doctors">
            Doctors
        </a>

        <a href="<%= request.getContextPath() %>/admin/patients">
            Patients
        </a>

        <a href="<%= request.getContextPath() %>/admin/appointments"
           class="active">
            Appointments
        </a>

        <a href="<%= request.getContextPath() %>/logout"
           class="logout">
            Logout
        </a>

    </nav>

</header>


<!-- =====================================================
     MAIN
     ===================================================== -->

<main class="main">


    <!-- =================================================
         PAGE HEADER
         ================================================= -->

    <div class="top-section">

        <div class="page-title">

            <h1>Manage Appointments</h1>

            <p>
                View and monitor all patient appointments
                across CareBridge.
            </p>

        </div>


        <a href="<%= request.getContextPath() %>/admin/dashboard"
           class="back-btn">

            ← Back to Dashboard

        </a>

    </div>


    <%
        List<AppointmentDTO> appointments =
                (List<AppointmentDTO>)
                request.getAttribute("appointments");

        int totalAppointments = 0;

        if (appointments != null) {
            totalAppointments = appointments.size();
        }
    %>


    <!-- =================================================
         STAT
         ================================================= -->

    <div class="stat-card">

        <div class="stat-icon">
            📅
        </div>

        <div class="stat-info">

            <small>Total Appointments</small>

            <strong>
                <%= totalAppointments %>
            </strong>

        </div>

    </div>


    <!-- =================================================
         TOOLBAR
         ================================================= -->

    <div class="toolbar">

        <div class="search-box">

            <span class="search-icon">
                🔍
            </span>

            <input
                type="text"
                id="appointmentSearch"
                placeholder="Search patient, doctor, status..."
                onkeyup="searchAppointments()">

        </div>


        <div class="result-text">

            Showing
            <strong id="visibleCount">
                <%= totalAppointments %>
            </strong>
            appointments

        </div>

    </div>


    <!-- =================================================
         TABLE
         ================================================= -->

    <div class="table-card">

        <%
            if (appointments == null ||
                appointments.isEmpty()) {
        %>


            <div class="empty">

                <div class="empty-icon">
                    📅
                </div>

                <h3>No Appointments Found</h3>

                <p>
                    There are currently no appointments
                    available in the system.
                </p>

            </div>


        <%
            } else {
        %>


            <div class="table-wrapper">

                <table id="appointmentsTable">

                    <thead>

                        <tr>

                            <th>ID</th>

                            <th>Patient</th>

                            <th>Doctor</th>

                            <th>Date & Time</th>

                            <th>Reason</th>

                            <th>Status</th>

                        </tr>

                    </thead>


                    <tbody>


                    <%
                        for (AppointmentDTO appointment :
                                appointments) {

                            String patientName =
                                    appointment.getPatientName();

                            String doctorName =
                                    appointment.getDoctorName();

                            String specialization =
                                    appointment
                                    .getDoctorSpecialization();

                            if (patientName == null ||
                                patientName.trim().isEmpty()) {

                                patientName =
                                        "Unknown Patient";
                            }

                            if (doctorName == null ||
                                doctorName.trim().isEmpty()) {

                                doctorName =
                                        "Unknown Doctor";
                            }

                            if (specialization == null ||
                                specialization.trim().isEmpty()) {

                                specialization =
                                        "General";
                            }


                            String patientInitial =
                                    patientName
                                    .substring(0, 1)
                                    .toUpperCase();

                            String doctorInitial =
                                    doctorName
                                    .substring(0, 1)
                                    .toUpperCase();


                            String status =
                                    appointment.getStatus();

                            String statusClass = "";

                            if (status != null) {

                                statusClass =
                                        status.toLowerCase()
                                              .replace("-", "_");
                            }

                    %>


                        <tr class="appointment-row">


                            <!-- ID -->

                            <td>

                                <span class="appointment-id">

                                    #<%= appointment.getAppointmentId() %>

                                </span>

                            </td>


                            <!-- PATIENT -->

                            <td>

                                <div class="person">

                                    <div class="avatar">

                                        <%= patientInitial %>

                                    </div>


                                    <div class="person-info">

                                        <strong>
                                            <%= patientName %>
                                        </strong>

                                        <span>
                                            Patient ID:
                                            <%= appointment.getPatientId() %>
                                        </span>

                                    </div>

                                </div>

                            </td>


                            <!-- DOCTOR -->

                            <td>

                                <div class="person">

                                    <div class="avatar doctor-avatar">

                                        <%= doctorInitial %>

                                    </div>


                                    <div class="person-info">

                                        <strong>
                                            Dr. <%= doctorName %>
                                        </strong>

                                        <span class="specialization">
                                            <%= specialization %>
                                        </span>

                                    </div>

                                </div>

                            </td>


                            <!-- DATE / TIME -->

                            <td>

                                <div class="date">

                                    <%= appointment.getAppointmentDate() %>

                                </div>

                                <div class="time">

                                    <%= appointment.getStartTime() %>
                                    -
                                    <%= appointment.getEndTime() %>

                                </div>

                            </td>


                            <!-- REASON -->

                            <td>

                                <div class="reason">

                                    <%
                                        String reason =
                                                appointment.getReason();

                                        if (reason == null ||
                                            reason.trim().isEmpty()) {
                                    %>

                                        No reason provided

                                    <%
                                        } else {
                                    %>

                                        <%= reason %>

                                    <%
                                        }
                                    %>

                                </div>

                            </td>


                            <!-- STATUS -->

                            <td>

                                <%
                                    if (status != null &&
                                        !status.trim().isEmpty()) {
                                %>

                                    <span class="status <%= statusClass %>">

                                        <%= status %>

                                    </span>

                                <%
                                    } else {
                                %>

                                    <span class="status no_show">
                                        UNKNOWN
                                    </span>

                                <%
                                    }
                                %>

                            </td>


                        </tr>


                    <%
                        }
                    %>


                    </tbody>

                </table>

            </div>


        <%
            }
        %>

    </div>


</main>


<script>

    function searchAppointments() {

        const input =
            document.getElementById("appointmentSearch");

        const filter =
            input.value.toLowerCase().trim();

        const rows =
            document.querySelectorAll(
                ".appointment-row"
            );

        let visible = 0;


        rows.forEach(function(row) {

            const text =
                row.textContent.toLowerCase();

            if (text.includes(filter)) {

                row.style.display = "";

                visible++;

            } else {

                row.style.display = "none";
            }

        });


        document.getElementById(
            "visibleCount"
        ).textContent = visible;
    }

</script>


</body>

</html>