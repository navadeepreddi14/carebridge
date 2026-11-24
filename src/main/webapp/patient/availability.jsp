<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.carebridge.dto.AvailabilityDTO"%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>CareBridge | Doctor Availability</title>

    <link rel="preconnect"
          href="https://fonts.googleapis.com">

    <link rel="preconnect"
          href="https://fonts.gstatic.com"
          crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap"
          rel="stylesheet">


    <style>

        /* ==============================
           RESET
        ============================== */

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }


        body {
            font-family: "Inter", sans-serif;

            background:
                linear-gradient(
                    135deg,
                    #f4f9ff,
                    #f8fbff,
                    #eefaf7
                );

            color: #172033;

            min-height: 100vh;
        }


        a {
            text-decoration: none;
        }


        /* ==============================
           SIDEBAR
        ============================== */

        .sidebar {

            position: fixed;

            left: 0;
            top: 0;
            bottom: 0;

            width: 250px;

            background:
                linear-gradient(
                    180deg,
                    #071d35,
                    #0b3150,
                    #064653
                );

            color: white;

            padding: 25px 17px;

            z-index: 1000;

            display: flex;
            flex-direction: column;
        }


        /* ==============================
           BRAND
        ============================== */

        .brand {

            display: flex;

            align-items: center;

            gap: 12px;

            padding: 5px 10px 30px;
        }


        .brand-logo {

            width: 44px;
            height: 44px;

            border-radius: 14px;

            background:
                linear-gradient(
                    135deg,
                    #20c8ff,
                    #087cf0
                );

            display: flex;

            justify-content: center;

            align-items: center;

            font-size: 25px;

            font-weight: 800;
        }


        .brand-name {

            font-size: 20px;

            font-weight: 800;
        }


        .brand-name span {

            color: #32c9ff;
        }


        .brand-subtitle {

            font-size: 9px;

            color: #91aabd;

            margin-top: 4px;

            letter-spacing: 1px;

            text-transform: uppercase;
        }


        /* ==============================
           MENU
        ============================== */

        .menu-title {

            font-size: 10px;

            color: #7795aa;

            letter-spacing: 1.3px;

            text-transform: uppercase;

            padding: 0 12px;

            margin-bottom: 10px;
        }


        .menu {

            display: flex;

            flex-direction: column;

            gap: 5px;
        }


        .menu a {

            display: flex;

            align-items: center;

            gap: 12px;

            padding: 12px;

            border-radius: 11px;

            color: #c5d5e2;

            font-size: 13px;

            font-weight: 500;

            transition: .25s;
        }


        .menu a:hover {

            background:
                rgba(255,255,255,.08);

            color: white;

            transform:
                translateX(4px);
        }


        .menu a.active {

            background:
                linear-gradient(
                    90deg,
                    rgba(24,166,245,.25),
                    rgba(24,166,245,.05)
                );

            color: white;

            box-shadow:
                inset 3px 0 #20c7ff;
        }


        .menu-icon {

            width: 32px;
            height: 32px;

            border-radius: 9px;

            background:
                rgba(255,255,255,.06);

            display: flex;

            justify-content: center;

            align-items: center;

            font-size: 16px;
        }


        /* ==============================
           SIDEBAR BOTTOM
        ============================== */

        .sidebar-bottom {

            margin-top: auto;
        }


        .help-box {

            background:
                rgba(255,255,255,.06);

            border:
                1px solid
                rgba(255,255,255,.08);

            border-radius: 14px;

            padding: 16px;
        }


        .help-box h4 {

            font-size: 12px;

            margin-bottom: 6px;
        }


        .help-box p {

            color: #91aabd;

            font-size: 10px;

            line-height: 1.5;

            margin-bottom: 12px;
        }


        .help-button {

            display: block;

            text-align: center;

            padding: 9px;

            border-radius: 8px;

            background: #10a9ec;

            color: white;

            font-size: 10px;

            font-weight: 700;
        }


        /* ==============================
           MAIN
        ============================== */

        .main {

            margin-left: 250px;

            min-height: 100vh;
        }


        /* ==============================
           TOPBAR
        ============================== */

        .topbar {

            height: 74px;

            background:
                rgba(255,255,255,.92);

            backdrop-filter:
                blur(15px);

            border-bottom:
                1px solid #e5ecf2;

            position: sticky;

            top: 0;

            z-index: 900;

            display: flex;

            justify-content: space-between;

            align-items: center;

            padding: 0 35px;
        }


        .top-title h3 {

            font-size: 16px;
        }


        .top-title p {

            font-size: 10px;

            color: #8795a5;

            margin-top: 4px;
        }


        .patient-mini {

            display: flex;

            align-items: center;

            gap: 10px;
        }


        .avatar {

            width: 40px;
            height: 40px;

            border-radius: 50%;

            background:
                linear-gradient(
                    135deg,
                    #087cf0,
                    #14c9a5
                );

            color: white;

            display: flex;

            justify-content: center;

            align-items: center;

            font-size: 12px;

            font-weight: 800;
        }


        .patient-mini strong {

            display: block;

            font-size: 12px;
        }


        .patient-mini span {

            display: block;

            color: #8a96a4;

            font-size: 9px;

            margin-top: 3px;
        }


        /* ==============================
           CONTENT
        ============================== */

        .content {

            padding: 34px;

            max-width: 1400px;

            margin: auto;
        }


        /* ==============================
           PAGE HEADER
        ============================== */

        .page-header {

            margin-bottom: 25px;
        }


        .page-header h1 {

            font-size: 27px;

            letter-spacing: -.6px;
        }


        .page-header p {

            color: #8794a4;

            font-size: 11px;

            margin-top: 7px;
        }


        /* ==============================
           DOCTOR CARD
        ============================== */

        .doctor-card {

            background:
                linear-gradient(
                    120deg,
                    #063b63,
                    #087e9b,
                    #079e91
                );

            color: white;

            border-radius: 21px;

            padding: 25px;

            display: flex;

            align-items: center;

            justify-content: space-between;

            margin-bottom: 25px;

            position: relative;

            overflow: hidden;

            box-shadow:
                0 18px 40px
                rgba(5,80,115,.18);
        }


        .doctor-card::after {

            content: "";

            position: absolute;

            width: 220px;
            height: 220px;

            border-radius: 50%;

            right: -70px;
            top: -90px;

            background:
                rgba(255,255,255,.07);
        }


        .doctor-left {

            display: flex;

            align-items: center;

            gap: 17px;

            position: relative;

            z-index: 2;
        }


        .doctor-big-avatar {

            width: 70px;
            height: 70px;

            border-radius: 19px;

            background:
                rgba(255,255,255,.13);

            border:
                1px solid
                rgba(255,255,255,.18);

            display: flex;

            justify-content: center;

            align-items: center;

            font-size: 32px;
        }


        .doctor-details h2 {

            font-size: 18px;

            margin-bottom: 5px;
        }


        .doctor-details p {

            color: #cce9ef;

            font-size: 10px;
        }


        .doctor-right {

            position: relative;

            z-index: 2;
        }


        .available-now {

            display: inline-flex;

            align-items: center;

            gap: 7px;

            padding: 8px 12px;

            background:
                rgba(255,255,255,.1);

            border:
                1px solid
                rgba(255,255,255,.13);

            border-radius: 20px;

            font-size: 9px;

            font-weight: 700;
        }


        .available-dot {

            width: 7px;
            height: 7px;

            border-radius: 50%;

            background: #55f0bd;

            box-shadow:
                0 0 0 5px
                rgba(85,240,189,.1);
        }


        /* ==============================
           FILTER
        ============================== */

        .filter-panel {

            background: white;

            border:
                1px solid #e4ebf2;

            border-radius: 17px;

            padding: 20px;

            margin-bottom: 22px;

            display: flex;

            justify-content: space-between;

            align-items: end;

            gap: 15px;

            box-shadow:
                0 8px 25px
                rgba(20,60,100,.04);
        }


        .filter-group {

            display: flex;

            flex-direction: column;

            gap: 6px;

            flex: 1;
        }


        .filter-group label {

            font-size: 9px;

            font-weight: 700;

            color: #5e6c7b;
        }


        .filter-group input {

            border:
                1px solid #dfe7ee;

            border-radius: 9px;

            padding: 10px 12px;

            font-family: inherit;

            font-size: 10px;

            outline: none;
        }


        .filter-group input:focus {

            border-color:
                #48b7e8;

            box-shadow:
                0 0 0 3px
                rgba(72,183,232,.1);
        }


        .filter-button {

            border: none;

            background:
                linear-gradient(
                    135deg,
                    #087fd8,
                    #08a48e
                );

            color: white;

            padding: 11px 20px;

            border-radius: 9px;

            font-family: inherit;

            font-size: 10px;

            font-weight: 700;

            cursor: pointer;

            transition: .25s;
        }


        .filter-button:hover {

            transform:
                translateY(-2px);

            box-shadow:
                0 8px 18px
                rgba(8,127,216,.2);
        }


        /* ==============================
           SECTION HEADER
        ============================== */

        .section-header {

            display: flex;

            justify-content: space-between;

            align-items: center;

            margin-bottom: 15px;
        }


        .section-header h2 {

            font-size: 17px;
        }


        .section-header p {

            color: #8794a4;

            font-size: 9px;

            margin-top: 4px;
        }


        /* ==============================
           AVAILABILITY GRID
        ============================== */

        .availability-grid {

            display: grid;

            grid-template-columns:
                repeat(3, 1fr);

            gap: 17px;
        }


        .availability-card {

            background: white;

            border:
                1px solid #e4ebf2;

            border-radius: 17px;

            padding: 19px;

            transition: .3s;

            position: relative;

            overflow: hidden;
        }


        .availability-card:hover {

            transform:
                translateY(-5px);

            box-shadow:
                0 15px 30px
                rgba(20,60,100,.08);

            border-color:
                #cbe6f5;
        }


        .date-header {

            display: flex;

            justify-content: space-between;

            align-items: center;

            margin-bottom: 15px;
        }


        .date-day {

            font-size: 19px;

            font-weight: 800;

            color: #17334d;
        }


        .date-month {

            color: #7d8a98;

            font-size: 9px;

            margin-top: 2px;
        }


        .available-badge {

            padding: 6px 9px;

            border-radius: 20px;

            background: #def8ef;

            color: #087d61;

            font-size: 8px;

            font-weight: 800;
        }


        .unavailable-badge {

            background: #fff0f2;

            color: #d13e55;

            padding: 6px 9px;

            border-radius: 20px;

            font-size: 8px;

            font-weight: 800;
        }


        /* ==============================
           TIME
        ============================== */

        .time-box {

            background:
                #f7fafc;

            border:
                1px solid #edf2f6;

            border-radius: 12px;

            padding: 13px;

            margin-bottom: 13px;
        }


        .time-label {

            color: #8b97a5;

            font-size: 8px;

            text-transform: uppercase;

            letter-spacing: .5px;

            margin-bottom: 6px;
        }


        .time {

            color: #24384c;

            font-size: 14px;

            font-weight: 700;
        }


        /* ==============================
           REASON
        ============================== */

        .reason {

            color: #8b97a5;

            font-size: 9px;

            min-height: 35px;

            margin-bottom: 13px;

            line-height: 1.5;
        }


        /* ==============================
           BOOK BUTTON
        ============================== */

        .book-button {

            display: block;

            width: 100%;

            text-align: center;

            background:
                linear-gradient(
                    135deg,
                    #087fd8,
                    #08a48e
                );

            color: white;

            border-radius: 9px;

            padding: 10px;

            font-size: 9px;

            font-weight: 700;

            transition: .25s;
        }


        .book-button:hover {

            transform:
                translateY(-2px);

            box-shadow:
                0 8px 18px
                rgba(8,127,216,.2);
        }


        /* ==============================
           UNAVAILABLE
        ============================== */

        .unavailable-card {

            opacity: .72;
        }


        .disabled-button {

            display: block;

            width: 100%;

            text-align: center;

            background: #edf1f4;

            color: #87929d;

            border-radius: 9px;

            padding: 10px;

            font-size: 9px;

            font-weight: 700;

            cursor: not-allowed;
        }


        /* ==============================
           EMPTY STATE
        ============================== */

        .empty-state {

            background: white;

            border:
                1px solid #e4ebf2;

            border-radius: 18px;

            padding: 65px 20px;

            text-align: center;

            box-shadow:
                0 8px 25px
                rgba(20,60,100,.04);
        }


        .empty-icon {

            width: 70px;
            height: 70px;

            margin: auto;

            border-radius: 22px;

            background: #eaf6ff;

            display: flex;

            justify-content: center;

            align-items: center;

            font-size: 30px;
        }


        .empty-state h3 {

            font-size: 15px;

            margin-top: 17px;
        }


        .empty-state p {

            color: #8c98a5;

            font-size: 10px;

            margin-top: 6px;
        }


        /* ==============================
           FOOTER
        ============================== */

        .footer {

            text-align: center;

            color: #9aa5b1;

            font-size: 9px;

            padding: 30px 0 10px;
        }


        /* ==============================
           RESPONSIVE
        ============================== */

        @media(max-width:1100px) {

            .sidebar {
                width: 220px;
            }

            .main {
                margin-left: 220px;
            }

            .availability-grid {
                grid-template-columns:
                    repeat(2, 1fr);
            }
        }


        @media(max-width:800px) {

            .sidebar {

                width: 70px;

                padding:
                    18px 9px;
            }


            .brand {

                justify-content: center;
            }


            .brand-name,
            .brand-subtitle,
            .menu-title,
            .menu a span,
            .help-box {

                display: none;
            }


            .menu a {

                justify-content: center;
            }


            .menu-icon {

                width: 38px;
                height: 38px;
            }


            .main {

                margin-left: 70px;
            }


            .content {

                padding: 25px 18px;
            }


            .doctor-card {

                align-items: flex-start;

                gap: 15px;

                flex-direction: column;
            }


            .filter-panel {

                align-items: stretch;

                flex-direction: column;
            }


            .filter-group input {

                width: 100%;
            }
        }


        @media(max-width:550px) {

            .availability-grid {

                grid-template-columns: 1fr;
            }


            .patient-mini span {

                display: none;
            }


            .doctor-details h2 {

                font-size: 15px;
            }


            .page-header h1 {

                font-size: 22px;
            }


            .topbar {

                padding: 0 18px;
            }


            .content {

                padding: 20px 12px;
            }
        }

    </style>

</head>


<body>


    <!-- ==============================
         SIDEBAR
    ============================== -->

    <aside class="sidebar">

        <div class="brand">

            <div class="brand-logo">
                +
            </div>

            <div>

                <div class="brand-name">
                    Care<span>Bridge</span>
                </div>

                <div class="brand-subtitle">
                    Patient Portal
                </div>

            </div>

        </div>


        <div class="menu-title">
            Patient Menu
        </div>


        <nav class="menu">

            <a href="<%= request.getContextPath() %>/patient/dashboard.html">

                <div class="menu-icon">
                    🏠
                </div>

                <span>
                    Dashboard
                </span>

            </a>


            <a href="<%= request.getContextPath() %>/patient/profile">

                <div class="menu-icon">
                    👤
                </div>

                <span>
                    My Profile
                </span>

            </a>


            <a href="<%= request.getContextPath() %>/patient/doctors">

                <div class="menu-icon">
                    🩺
                </div>

                <span>
                    Find Doctors
                </span>

            </a>


            <a href="<%= request.getContextPath() %>/patient/availability"
               class="active">

                <div class="menu-icon">
                    📅
                </div>

                <span>
                    Book Appointment
                </span>

            </a>


            <a href="<%= request.getContextPath() %>/patient/appointments">

                <div class="menu-icon">
                    📋
                </div>

                <span>
                    My Appointments
                </span>

            </a>


            <a href="<%= request.getContextPath() %>/patient/prescriptions">

                <div class="menu-icon">
                    💊
                </div>

                <span>
                    Prescriptions
                </span>

            </a>

        </nav>


        <div class="sidebar-bottom">

            <div class="help-box">

                <h4>
                    Need Help?
                </h4>

                <p>
                    Our healthcare support team is available to assist you.
                </p>

                <a href="#" class="help-button">
                    Contact Support
                </a>

            </div>

        </div>

    </aside>



    <!-- ==============================
         MAIN
    ============================== -->

    <main class="main">


        <!-- TOPBAR -->

        <header class="topbar">

            <div class="top-title">

                <h3>
                    Doctor Availability
                </h3>

                <p>
                    Choose a convenient time for your consultation
                </p>

            </div>


            <div class="patient-mini">

                <div class="avatar">
                    NR
                </div>

                <div>

                    <strong>
                        Patient
                    </strong>

                    <span>
                        Patient Account
                    </span>

                </div>

            </div>

        </header>



        <!-- CONTENT -->

        <div class="content">


            <!-- PAGE HEADER -->

            <div class="page-header">

                <h1>
                    Doctor Availability
                </h1>

                <p>
                    Select an available date and time to book your appointment.
                </p>

            </div>



            <!-- ==============================
                 DOCTOR INFORMATION
            ============================== -->

            <%

                String doctorName =
                    (String) request.getAttribute("doctorName");

                String specialization =
                    (String) request.getAttribute("specialization");

                if (doctorName == null ||
                    doctorName.trim().isEmpty()) {

                    doctorName = "Doctor";
                }

                if (specialization == null ||
                    specialization.trim().isEmpty()) {

                    specialization = "Healthcare Specialist";
                }

            %>


            <div class="doctor-card">


                <div class="doctor-left">

                    <div class="doctor-big-avatar">
                        🩺
                    </div>


                    <div class="doctor-details">

                        <h2>
                            Dr. <%= doctorName %>
                        </h2>

                        <p>
                            <%= specialization %>
                        </p>

                    </div>

                </div>


                <div class="doctor-right">

                    <div class="available-now">

                        <span class="available-dot"></span>

                        Availability Schedule

                    </div>

                </div>

            </div>



            <!-- ==============================
                 DATE FILTER
            ============================== -->

            <form
                action="<%= request.getContextPath() %>/patient/availability"
                method="get"
                class="filter-panel">


                <div class="filter-group">

                    <label>
                        Select Date
                    </label>

                    <input
                        type="date"
                        name="date"
                        value="<%= request.getAttribute("selectedDate") != null
                                ? request.getAttribute("selectedDate")
                                : "" %>">

                </div>


                <input
                    type="hidden"
                    name="doctorId"
                    value="<%= request.getAttribute("doctorId") != null
                            ? request.getAttribute("doctorId")
                            : "" %>">


                <button
                    type="submit"
                    class="filter-button">

                    Check Availability

                </button>

            </form>



            <!-- ==============================
                 SECTION HEADER
            ============================== -->

            <div class="section-header">

                <div>

                    <h2>
                        Available Time Slots
                    </h2>

                    <p>
                        Choose one of the available consultation slots below.
                    </p>

                </div>

            </div>



            <!-- ==============================
                 AVAILABILITY
            ============================== -->

            <%

                List<AvailabilityDTO> availabilities =
                    (List<AvailabilityDTO>)
                    request.getAttribute("availabilities");


                if (availabilities == null ||
                    availabilities.isEmpty()) {

            %>


                <!-- EMPTY STATE -->

                <div class="empty-state">

                    <div class="empty-icon">
                        📅
                    </div>

                    <h3>
                        No Availability Found
                    </h3>

                    <p>
                        This doctor currently has no available schedule
                        for the selected date.
                    </p>

                </div>


            <%

                } else {

            %>


                <!-- AVAILABILITY GRID -->

                <div class="availability-grid">


                <%

                    for (AvailabilityDTO item :
                         availabilities) {


                        String status =
                            item.getStatus();


                        boolean isAvailable =
                            "AVAILABLE".equalsIgnoreCase(status);

                %>


                    <!-- AVAILABILITY CARD -->

                    <div class="availability-card
                        <%= !isAvailable
                            ? "unavailable-card"
                            : "" %>">


                        <!-- DATE -->

                        <div class="date-header">

                            <div>

                                <div class="date-day">

                                    <%= item.getAvailableDate() %>

                                </div>

                                <div class="date-month">

                                    Consultation Date

                                </div>

                            </div>


                            <%

                                if (isAvailable) {

                            %>

                                <span class="available-badge">

                                    AVAILABLE

                                </span>

                            <%

                                } else {

                            %>

                                <span class="unavailable-badge">

                                    <%= status %>

                                </span>

                            <%

                                }

                            %>

                        </div>



                        <!-- TIME -->

                        <div class="time-box">

                            <div class="time-label">

                                Available Time

                            </div>

                            <div class="time">

                                <%= item.getStartTime() %>

                                -

                                <%= item.getEndTime() %>

                            </div>

                        </div>



                        <!-- REASON -->

                        <div class="reason">

                            <%

                                if (item.getReason() != null &&
                                    !item.getReason().trim().isEmpty()) {

                            %>

                                <%= item.getReason() %>

                            <%

                                } else {

                            %>

                                Doctor consultation slot available.

                            <%

                                }

                            %>

                        </div>



                        <!-- BOOK BUTTON -->

                        <%

                            if (isAvailable) {

                        %>


                            <a
                                href="<%= request.getContextPath() %>/patient/book-appointment.html?availabilityId=<%= item.getAvailabilityId() %>&doctorId=<%= item.getDoctorId() %>"
                                class="book-button">

                                Select This Slot →

                            </a>


                        <%

                            } else {

                        %>


                            <div class="disabled-button">

                                Not Available

                            </div>


                        <%

                            }

                        %>


                    </div>


                <%

                    }

                %>


                </div>


            <%

                }

            %>



            <!-- FOOTER -->

            <div class="footer">

                CareBridge Healthcare Platform
                ·
                Secure Patient Portal
                ·
                © 2026 CareBridge

            </div>


        </div>

    </main>


</body>

</html>