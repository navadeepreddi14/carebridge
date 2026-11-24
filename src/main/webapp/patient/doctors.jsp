<%@ page import="java.util.List" %>
<%@ page import="com.carebridge.dto.DoctorDTO" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>CareBridge - Find Doctors</title>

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
                    #f5f9ff 0%,
                    #eef7f8 50%,
                    #f8fbff 100%
                );

            color: #172033;
            min-height: 100vh;
        }

        /* =========================
           HEADER
           ========================= */

        header {
            height: 76px;

            display: flex;
            align-items: center;
            justify-content: space-between;

            padding: 0 6%;

            background: rgba(255, 255, 255, 0.92);

            border-bottom: 1px solid #e5ebf3;

            position: sticky;
            top: 0;
            z-index: 1000;

            backdrop-filter: blur(14px);

            box-shadow:
                0 5px 25px rgba(20, 40, 70, 0.05);

            animation: headerDrop 0.7s ease;
        }

        header h1 {
            font-size: 28px;
            font-weight: 800;

            letter-spacing: -0.5px;

            color: #087f8c;
        }

        nav {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        nav a {
            text-decoration: none;

            color: #536174;

            font-size: 14px;
            font-weight: 600;

            padding: 10px 14px;

            border-radius: 10px;

            transition:
                color 0.25s ease,
                background 0.25s ease,
                transform 0.25s ease;
        }

        nav a:hover {
            color: #087f8c;
            background: #eefafa;
            transform: translateY(-2px);
        }

        /* =========================
           MAIN
           ========================= */

        main {
            width: 92%;
            max-width: 1250px;

            margin: 0 auto;

            padding: 55px 0 70px;
        }

        .page-heading {
            text-align: center;

            margin-bottom: 42px;

            animation: fadeUp 0.8s ease;
        }

        .page-badge {
            display: inline-block;

            padding: 8px 15px;

            background: #e4f8f8;

            color: #087f8c;

            border-radius: 50px;

            font-size: 12px;
            font-weight: 800;

            text-transform: uppercase;

            letter-spacing: 1px;

            margin-bottom: 15px;
        }

        .page-heading h2 {
            font-size: clamp(30px, 4vw, 46px);

            line-height: 1.15;

            color: #172033;

            margin-bottom: 13px;
        }

        .page-heading h2 span {
            color: #087f8c;
        }

        .page-heading p {
            max-width: 650px;

            margin: auto;

            color: #68768a;

            font-size: 16px;

            line-height: 1.7;
        }

        /* =========================
           DOCTOR GRID
           ========================= */

        .doctor-grid {
            display: grid;

            grid-template-columns:
                repeat(
                    auto-fit,
                    minmax(300px, 1fr)
                );

            gap: 25px;
        }

        .doctor-card {
            position: relative;

            background: #ffffff;

            border: 1px solid #e5ebf2;

            border-radius: 22px;

            padding: 28px;

            box-shadow:
                0 10px 35px rgba(24, 46, 76, 0.07);

            overflow: hidden;

            transition:
                transform 0.3s ease,
                box-shadow 0.3s ease,
                border-color 0.3s ease;

            animation: cardReveal 0.7s ease both;
        }

        .doctor-card::before {
            content: "";

            position: absolute;

            left: 0;
            top: 0;

            width: 100%;
            height: 4px;

            background:
                linear-gradient(
                    90deg,
                    #087f8c,
                    #23b5bd
                );
        }

        .doctor-card:hover {
            transform: translateY(-8px);

            border-color: #bde4e6;

            box-shadow:
                0 20px 50px rgba(24, 46, 76, 0.13);
        }

        /* =========================
           DOCTOR TOP
           ========================= */

        .doctor-top {
            display: flex;

            align-items: center;

            gap: 17px;

            margin-bottom: 22px;
        }

        .doctor-avatar {
            width: 65px;
            height: 65px;

            flex-shrink: 0;

            border-radius: 18px;

            display: flex;
            align-items: center;
            justify-content: center;

            background:
                linear-gradient(
                    135deg,
                    #087f8c,
                    #26b9bf
                );

            color: white;

            font-size: 23px;
            font-weight: 800;

            box-shadow:
                0 8px 20px rgba(8, 127, 140, 0.22);
        }

        .doctor-title h3 {
            font-size: 20px;

            color: #172033;

            margin-bottom: 6px;
        }

        .specialization {
            color: #087f8c;

            font-size: 13px;

            font-weight: 700;
        }

        /* =========================
           DETAILS
           ========================= */

        .doctor-details {
            display: grid;

            gap: 12px;

            margin-bottom: 24px;
        }

        .detail-row {
            display: flex;

            justify-content: space-between;

            align-items: flex-start;

            gap: 15px;

            padding-bottom: 11px;

            border-bottom: 1px solid #edf1f5;
        }

        .detail-row:last-child {
            border-bottom: none;
            padding-bottom: 0;
        }

        .detail-label {
            color: #7a8798;

            font-size: 13px;

            font-weight: 600;
        }

        .detail-value {
            color: #263449;

            font-size: 13px;

            font-weight: 700;

            text-align: right;

            max-width: 62%;
        }

        .fee {
            color: #087f8c;
            font-size: 15px;
        }

        /* =========================
           AVAILABILITY
           ========================= */

        .availability-status {
            display: inline-flex;

            align-items: center;

            gap: 6px;

            padding: 5px 9px;

            border-radius: 50px;

            background: #e9f9ef;

            color: #18844a;

            font-size: 11px;

            font-weight: 800;
        }

        .status-dot {
            width: 7px;
            height: 7px;

            border-radius: 50%;

            background: #22a95b;

            animation: pulse 1.8s infinite;
        }

        /* =========================
           BUTTON
           ========================= */

        .slot-button {
            display: flex;

            align-items: center;
            justify-content: center;

            width: 100%;

            min-height: 48px;

            text-decoration: none;

            border-radius: 12px;

            background:
                linear-gradient(
                    135deg,
                    #087f8c,
                    #0c9ca5
                );

            color: white;

            font-size: 14px;

            font-weight: 800;

            position: relative;

            overflow: hidden;

            box-shadow:
                0 8px 20px rgba(8, 127, 140, 0.2);

            transition:
                transform 0.25s ease,
                box-shadow 0.25s ease;
        }

        .slot-button::after {
            content: "";

            position: absolute;

            top: 0;
            left: -100%;

            width: 70%;
            height: 100%;

            background:
                linear-gradient(
                    90deg,
                    transparent,
                    rgba(255,255,255,0.3),
                    transparent
                );

            transform: skewX(-20deg);

            transition: left 0.6s ease;
        }

        .slot-button:hover::after {
            left: 130%;
        }

        .slot-button:hover {
            transform: translateY(-3px);

            box-shadow:
                0 13px 28px rgba(8, 127, 140, 0.28);
        }

        /* =========================
           EMPTY STATE
           ========================= */

        .empty-state {
            max-width: 600px;

            margin: 40px auto;

            padding: 55px 30px;

            text-align: center;

            background: white;

            border: 1px solid #e5ebf2;

            border-radius: 22px;

            box-shadow:
                0 10px 35px rgba(24, 46, 76, 0.06);

            animation: fadeUp 0.8s ease;
        }

        .empty-icon {
            width: 75px;
            height: 75px;

            margin: 0 auto 20px;

            border-radius: 50%;

            display: flex;
            align-items: center;
            justify-content: center;

            background: #eefafa;

            color: #087f8c;

            font-size: 30px;
        }

        .empty-state h3 {
            font-size: 22px;

            margin-bottom: 10px;
        }

        .empty-state p {
            color: #748195;

            line-height: 1.6;
        }

        /* =========================
           FOOTER
           ========================= */

        footer {
            text-align: center;

            padding: 25px;

            background: #ffffff;

            border-top: 1px solid #e5ebf2;

            color: #7b8798;

            font-size: 13px;
        }

        /* =========================
           ANIMATIONS
           ========================= */

        @keyframes headerDrop {

            from {
                opacity: 0;
                transform: translateY(-20px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes fadeUp {

            from {
                opacity: 0;
                transform: translateY(25px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes cardReveal {

            from {
                opacity: 0;
                transform: translateY(30px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes pulse {

            0% {
                box-shadow: 0 0 0 0 rgba(34, 169, 91, 0.35);
            }

            70% {
                box-shadow: 0 0 0 7px rgba(34, 169, 91, 0);
            }

            100% {
                box-shadow: 0 0 0 0 rgba(34, 169, 91, 0);
            }
        }

        /* =========================
           RESPONSIVE
           ========================= */

        @media (max-width: 900px) {

            header {
                height: auto;

                padding: 18px 5%;

                flex-direction: column;

                gap: 15px;
            }

            nav {
                flex-wrap: wrap;

                justify-content: center;
            }

            main {
                padding-top: 40px;
            }
        }

        @media (max-width: 600px) {

            nav {
                gap: 3px;
            }

            nav a {
                font-size: 12px;

                padding: 8px 9px;
            }

            .doctor-grid {
                grid-template-columns: 1fr;
            }

            .doctor-card {
                padding: 23px;
            }

            .doctor-top {
                align-items: flex-start;
            }

            .detail-row {
                flex-direction: column;

                gap: 4px;
            }

            .detail-value {
                max-width: 100%;

                text-align: left;
            }
        }

    </style>

</head>

<body>

<header>

    <h1>CareBridge</h1>

    <nav>

        <a href="dashboard.html">
            Dashboard
        </a>

        <a href="profile">
            My Profile
        </a>

        <a href="doctors.html">
            Find Doctors
        </a>

        <a href="appointments">
            My Appointments
        </a>

        <a href="prescriptions">
            Prescriptions
        </a>

        <a href="../logout">
            Logout
        </a>

    </nav>

</header>


<main>

    <div class="page-heading">

        <div class="page-badge">
            CareBridge Healthcare
        </div>

        <h2>
            Find the Right
            <span>Doctor</span>
        </h2>

        <p>
            Explore our available doctors, check their
            qualifications and experience, and book an
            appointment at a convenient time.
        </p>

    </div>


    <%
        List<DoctorDTO> doctors =
            (List<DoctorDTO>)
            request.getAttribute("doctors");

        if (doctors != null &&
            !doctors.isEmpty()) {
    %>

    <div class="doctor-grid">

        <%
            int cardIndex = 0;

            for (DoctorDTO doctor : doctors) {

                cardIndex++;

                String fullName =
                    doctor.getFullName();

                String initials = "DR";

                if (fullName != null &&
                    !fullName.trim().isEmpty()) {

                    String[] parts =
                        fullName.trim().split("\\s+");

                    if (parts.length >= 2) {

                        initials =
                            String.valueOf(
                                parts[0].charAt(0)
                            )
                            +
                            String.valueOf(
                                parts[1].charAt(0)
                            );

                    } else {

                        initials =
                            String.valueOf(
                                parts[0].charAt(0)
                            );
                    }
                }
        %>

        <div class="doctor-card"
             style="animation-delay: <%= cardIndex * 0.08 %>s;">

            <div class="doctor-top">

                <div class="doctor-avatar">
                    <%= initials.toUpperCase() %>
                </div>

                <div class="doctor-title">

                    <h3>
                        Dr. <%= doctor.getFullName() %>
                    </h3>

                    <div class="specialization">
                        <%= doctor.getSpecialization() %>
                    </div>

                </div>

            </div>


            <div class="doctor-details">

                <div class="detail-row">

                    <span class="detail-label">
                        Qualification
                    </span>

                    <span class="detail-value">
                        <%= doctor.getQualification() %>
                    </span>

                </div>


                <div class="detail-row">

                    <span class="detail-label">
                        Experience
                    </span>

                    <span class="detail-value">
                        <%= doctor.getExperienceYears() %>
                        years
                    </span>

                </div>


                <div class="detail-row">

                    <span class="detail-label">
                        Consultation Fee
                    </span>

                    <span class="detail-value fee">
                        Rs.
                        <%= doctor.getConsultationFee() %>
                    </span>

                </div>


                <div class="detail-row">

                    <span class="detail-label">
                        Email
                    </span>

                    <span class="detail-value">
                        <%= doctor.getEmail() %>
                    </span>

                </div>


                <div class="detail-row">

                    <span class="detail-label">
                        Phone
                    </span>

                    <span class="detail-value">
                        <%= doctor.getPhone() %>
                    </span>

                </div>

            </div>


            <div style="margin-bottom: 18px;">

                <span class="availability-status">

                    <span class="status-dot"></span>

                    Available for Appointment

                </span>

            </div>


            <a class="slot-button"
               href="availability?doctorId=<%= doctor.getDoctorId() %>">

                View Available Slots →

            </a>

        </div>

        <%
            }
        %>

    </div>

    <%
        } else {
    %>


    <div class="empty-state">

        <div class="empty-icon">
            +
        </div>

        <h3>
            No Doctors Found
        </h3>

        <p>
            No available doctors match your search.
            Please try another search or check again later.
        </p>

    </div>


    <%
        }
    %>

</main>


<footer>

    <p>
        &copy; 2026 CareBridge.
        Your healthcare, connected.
    </p>

</footer>

</body>

</html>