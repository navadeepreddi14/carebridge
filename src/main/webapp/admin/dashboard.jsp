<%@ page contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>CareBridge - Admin Dashboard</title>


    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, Helvetica, sans-serif;
        }


        body {
            background: #f5f8fc;
            color: #172033;
        }


        /* ================= HEADER ================= */

        header {
            height: 72px;

            background: white;

            border-bottom: 1px solid #e7ebf0;

            display: flex;
            align-items: center;
            justify-content: space-between;

            padding: 0 45px;

            position: sticky;
            top: 0;

            z-index: 100;
        }


        .brand {
            display: flex;
            align-items: center;

            gap: 12px;
        }


        .brand-logo {
            width: 42px;
            height: 42px;

            background: #0b84ff;

            color: white;

            border-radius: 12px;

            display: flex;
            align-items: center;
            justify-content: center;

            font-size: 21px;
            font-weight: bold;
        }


        .brand h1 {
            font-size: 22px;
            color: #132238;
        }


        .brand span {
            color: #0b84ff;
        }


        nav {
            display: flex;
            align-items: center;

            gap: 28px;
        }


        nav a {
            text-decoration: none;

            color: #526071;

            font-size: 14px;

            font-weight: 600;
        }


        nav a:hover {
            color: #0b84ff;
        }


        .logout {
            background: #fff1f1;

            color: #dc3545 !important;

            padding: 10px 17px;

            border-radius: 8px;
        }


        /* ================= MAIN ================= */

        main {
            max-width: 1350px;

            margin: auto;

            padding: 42px 35px 60px;
        }


        .welcome {
            margin-bottom: 30px;
        }


        .welcome h2 {
            font-size: 30px;

            margin-bottom: 8px;

            color: #172033;
        }


        .welcome p {
            color: #718096;

            font-size: 15px;
        }


        /* ================= STATS ================= */

        .stats {
            display: grid;

            grid-template-columns:
                repeat(4, 1fr);

            gap: 20px;

            margin-bottom: 35px;
        }


        .stat-card {
            background: white;

            border: 1px solid #e8edf3;

            border-radius: 16px;

            padding: 24px;

            box-shadow:
                0 5px 20px
                rgba(20, 40, 70, 0.04);

            transition: 0.25s;
        }


        .stat-card:hover {
            transform: translateY(-3px);

            box-shadow:
                0 10px 25px
                rgba(20, 40, 70, 0.08);
        }


        .stat-icon {
            width: 45px;
            height: 45px;

            background: #eaf4ff;

            color: #0b84ff;

            border-radius: 12px;

            display: flex;
            align-items: center;
            justify-content: center;

            font-size: 20px;

            margin-bottom: 18px;
        }


        .stat-card h3 {
            font-size: 25px;

            margin-bottom: 5px;
        }


        .stat-card p {
            color: #788596;

            font-size: 13px;
        }


        /* ================= SECTION ================= */

        .section-title {
            margin-bottom: 18px;
        }


        .section-title h2 {
            font-size: 21px;
        }


        .section-title p {
            color: #7b8794;

            font-size: 14px;

            margin-top: 5px;
        }


        /* ================= MANAGEMENT CARDS ================= */

        .management-grid {
            display: grid;

            grid-template-columns:
                repeat(3, 1fr);

            gap: 20px;
        }


        .management-card {
            background: white;

            border: 1px solid #e6ebf1;

            border-radius: 16px;

            padding: 25px;

            min-height: 190px;

            display: flex;
            flex-direction: column;

            justify-content: space-between;

            transition: 0.25s;
        }


        .management-card:hover {
            transform: translateY(-4px);

            box-shadow:
                0 12px 30px
                rgba(20, 40, 70, 0.08);

            border-color: #cfe5ff;
        }


        .card-top {
            display: flex;

            justify-content: space-between;

            align-items: flex-start;
        }


        .management-icon {
            width: 48px;
            height: 48px;

            background: #edf6ff;

            color: #0b84ff;

            border-radius: 13px;

            display: flex;
            align-items: center;
            justify-content: center;

            font-size: 21px;
        }


        .management-card h3 {
            margin-top: 18px;

            font-size: 17px;

            color: #1d2939;
        }


        .management-card p {
            margin-top: 7px;

            color: #7a8796;

            font-size: 13px;

            line-height: 1.5;
        }


        .manage-btn {
            display: inline-block;

            margin-top: 20px;

            text-decoration: none;

            background: #0b84ff;

            color: white;

            padding: 10px 15px;

            border-radius: 8px;

            font-size: 13px;

            font-weight: 600;

            width: fit-content;
        }


        .manage-btn:hover {
            background: #066ed7;
        }


        .disabled-btn {
            background: #f1f3f6;

            color: #8b96a5;

            cursor: default;
        }


        .disabled-btn:hover {
            background: #f1f3f6;
        }


        /* ================= FOOTER ================= */

        footer {
            background: white;

            border-top: 1px solid #e5e9ef;

            padding: 22px;

            text-align: center;

            color: #7a8796;

            font-size: 13px;
        }


        /* ================= RESPONSIVE ================= */

        @media (max-width: 1000px) {

            .stats {
                grid-template-columns:
                    repeat(2, 1fr);
            }


            .management-grid {
                grid-template-columns:
                    repeat(2, 1fr);
            }
        }


        @media (max-width: 700px) {

            header {
                padding: 0 20px;
            }


            nav {
                gap: 12px;
            }


            nav a:not(.logout) {
                display: none;
            }


            main {
                padding: 30px 20px;
            }


            .stats {
                grid-template-columns: 1fr;
            }


            .management-grid {
                grid-template-columns: 1fr;
            }


            .welcome h2 {
                font-size: 25px;
            }
        }

    </style>

</head>


<body>


<!-- ================= HEADER ================= -->

<header>

    <div class="brand">

        <div class="brand-logo">
            +
        </div>

        <h1>
            Care<span>Bridge</span>
        </h1>

    </div>


    <nav>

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


        <a href="<%= request.getContextPath() %>/admin/appointments">
            Appointments
        </a>


        <a class="logout"
           href="<%= request.getContextPath() %>/logout">

            Logout

        </a>

    </nav>

</header>



<!-- ================= MAIN ================= -->

<main>


    <!-- WELCOME -->

    <div class="welcome">

        <h2>
            Admin Dashboard
        </h2>

        <p>
            Welcome back. Manage and monitor the CareBridge healthcare platform.
        </p>

    </div>



    <!-- ================= STATS ================= -->

    <div class="stats">


        <div class="stat-card">

            <div class="stat-icon">
                👥
            </div>

            <h3>
                Users
            </h3>

            <p>
                Manage registered platform users
            </p>

        </div>



        <div class="stat-card">

            <div class="stat-icon">
                🩺
            </div>

            <h3>
                Doctors
            </h3>

            <p>
                Manage doctors and specialists
            </p>

        </div>



        <div class="stat-card">

            <div class="stat-icon">
                🧑‍⚕️
            </div>

            <h3>
                Patients
            </h3>

            <p>
                Manage patient records
            </p>

        </div>



        <div class="stat-card">

            <div class="stat-icon">
                📅
            </div>

            <h3>
                Appointments
            </h3>

            <p>
                Monitor appointment workflow
            </p>

        </div>


    </div>



    <!-- ================= MANAGEMENT ================= -->

    <div class="section-title">

        <h2>
            Platform Management
        </h2>

        <p>
            Access and manage different areas of CareBridge.
        </p>

    </div>



    <div class="management-grid">


        <!-- ================= USERS ================= -->

        <div class="management-card">

            <div>

                <div class="card-top">

                    <div class="management-icon">
                        👥
                    </div>

                </div>


                <h3>
                    User Management
                </h3>


                <p>
                    View, update and manage all registered users.
                </p>

            </div>


            <a class="manage-btn"
               href="<%= request.getContextPath() %>/admin/users">

                Manage Users →

            </a>

        </div>



        <!-- ================= DOCTORS ================= -->

        <div class="management-card">

            <div>

                <div class="card-top">

                    <div class="management-icon">
                        🩺
                    </div>

                </div>


                <h3>
                    Doctor Management
                </h3>


                <p>
                    Manage doctors, specialization and professional details.
                </p>

            </div>


            <a class="manage-btn"
               href="<%= request.getContextPath() %>/admin/doctors">

                Manage Doctors →

            </a>

        </div>



        <!-- ================= PATIENTS ================= -->

        <div class="management-card">

            <div>

                <div class="card-top">

                    <div class="management-icon">
                        🧑‍⚕️
                    </div>

                </div>


                <h3>
                    Patient Management
                </h3>


                <p>
                    View and manage registered patient information.
                </p>

            </div>


            <a class="manage-btn"
               href="<%= request.getContextPath() %>/admin/patients">

                Manage Patients →

            </a>

        </div>



        <!-- ================= DEPARTMENTS ================= -->

        <div class="management-card">

            <div>

                <div class="card-top">

                    <div class="management-icon">
                        🏥
                    </div>

                </div>


                <h3>
                    Department Management
                </h3>


                <p>
                    Manage hospital departments and specialties.
                </p>

            </div>


            <a class="manage-btn disabled-btn"
               href="#">

                Coming Soon

            </a>

        </div>



        <!-- ================= APPOINTMENTS ================= -->

        <div class="management-card">

            <div>

                <div class="card-top">

                    <div class="management-icon">
                        📅
                    </div>

                </div>


                <h3>
                    Appointment Management
                </h3>


                <p>
                    Monitor appointment requests, confirmations and status.
                </p>

            </div>


            <!-- WORKING APPOINTMENT LINK -->

            <a class="manage-btn"
               href="<%= request.getContextPath() %>/admin/appointments">

                Manage Appointments →

            </a>

        </div>



        <!-- ================= AVAILABILITY ================= -->

        <div class="management-card">

            <div>

                <div class="card-top">

                    <div class="management-icon">
                        🕒
                    </div>

                </div>


                <h3>
                    Doctor Availability
                </h3>


                <p>
                    Manage doctor schedules, availability and leave.
                </p>

            </div>


            <a class="manage-btn disabled-btn"
               href="#">

                Coming Soon

            </a>

        </div>



        <!-- ================= CONSULTATIONS ================= -->

        <div class="management-card">

            <div>

                <div class="card-top">

                    <div class="management-icon">
                        📋
                    </div>

                </div>


                <h3>
                    Consultations
                </h3>


                <p>
                    View clinical consultation records and history.
                </p>

            </div>


            <a class="manage-btn disabled-btn"
               href="#">

                Coming Soon

            </a>

        </div>



        <!-- ================= PRESCRIPTIONS ================= -->

        <div class="management-card">

            <div>

                <div class="card-top">

                    <div class="management-icon">
                        💊
                    </div>

                </div>


                <h3>
                    Prescriptions
                </h3>


                <p>
                    View and manage prescription information.
                </p>

            </div>


            <a class="manage-btn disabled-btn"
               href="#">

                Coming Soon

            </a>

        </div>



        <!-- ================= REPORTS ================= -->

        <div class="management-card">

            <div>

                <div class="card-top">

                    <div class="management-icon">
                        📊
                    </div>

                </div>


                <h3>
                    Reports & Analytics
                </h3>


                <p>
                    Monitor healthcare platform activity and reports.
                </p>

            </div>


            <a class="manage-btn disabled-btn"
               href="#">

                Coming Soon

            </a>

        </div>


    </div>


</main>



<!-- ================= FOOTER ================= -->

<footer>

    © 2026 CareBridge ·
    Healthcare Appointment & Clinical Workflow Platform

</footer>


</body>

</html>