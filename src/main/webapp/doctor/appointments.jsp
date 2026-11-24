
<%@ page import="java.util.List" %>
<%@ page import="com.carebridge.dto.AppointmentDTO" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    List<AppointmentDTO> requestedAppointments =
        (List<AppointmentDTO>) request.getAttribute("requestedAppointments");

    List<AppointmentDTO> confirmedAppointments =
        (List<AppointmentDTO>) request.getAttribute("confirmedAppointments");

    List<AppointmentDTO> completedAppointments =
        (List<AppointmentDTO>) request.getAttribute("completedAppointments");

    int pendingCount = requestedAppointments == null ? 0 : requestedAppointments.size();
    int confirmedCount = confirmedAppointments == null ? 0 : confirmedAppointments.size();
    int completedCount = completedAppointments == null ? 0 : completedAppointments.size();
    int totalCount = pendingCount + confirmedCount + completedCount;

    String contextPath = request.getContextPath();
    String doctorName = "Doctor";

    Object sessionName = session.getAttribute("fullName");
    if (sessionName == null) sessionName = session.getAttribute("doctorName");
    if (sessionName != null && !sessionName.toString().trim().isEmpty()) {
        doctorName = sessionName.toString();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Doctor Appointments | CareBridge</title>

<style>
:root {
    --primary: #5b5ce2;
    --primary-dark: #4142bd;
    --teal: #0d9488;
    --ink: #17233e;
    --muted: #718096;
    --line: #e7ecf5;
    --surface: #ffffff;
    --background: #f4f7fc;
    --shadow: 0 12px 35px rgba(39, 52, 95, .08);
}

* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: "Segoe UI", Arial, sans-serif;
    color: var(--ink);
    background:
        radial-gradient(circle at 5% 5%, rgba(91,92,226,.09), transparent 28%),
        radial-gradient(circle at 95% 25%, rgba(13,148,136,.08), transparent 25%),
        var(--background);
    min-height: 100vh;
}

a {
    text-decoration: none;
    color: inherit;
}

button, a {
    -webkit-tap-highlight-color: transparent;
}

.topbar {
    position: sticky;
    top: 0;
    z-index: 100;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 20px;
    padding: 15px 5%;
    background: rgba(255,255,255,.91);
    border-bottom: 1px solid rgba(226,232,240,.8);
    backdrop-filter: blur(16px);
    box-shadow: 0 4px 20px rgba(24,39,75,.04);
}

.brand {
    display: flex;
    align-items: center;
    gap: 12px;
}

.brand-icon {
    width: 45px;
    height: 45px;
    border-radius: 15px;
    display: grid;
    place-items: center;
    color: white;
    font-size: 24px;
    background: linear-gradient(135deg, #7778ff, #494acb);
    box-shadow: 0 7px 18px rgba(91,92,226,.28);
}

.brand-name {
    font-size: 21px;
    font-weight: 800;
    letter-spacing: -.6px;
}

.brand-name span {
    color: var(--primary);
}

.brand-subtitle {
    font-size: 11px;
    color: var(--muted);
    margin-top: 3px;
}

.nav-links {
    display: flex;
    align-items: center;
    gap: 9px;
}

.nav-link {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 7px;
    padding: 11px 15px;
    border-radius: 11px;
    color: #526078;
    font-size: 13px;
    font-weight: 700;
    transition: .25s ease;
}

.nav-link:hover {
    color: var(--primary);
    background: #f0f0ff;
    transform: translateY(-2px);
}

.nav-link.active {
    color: var(--primary);
    background: #eeeeff;
}

.nav-link.availability {
    color: #087d72;
    background: #e5faf5;
}

.nav-link.availability:hover {
    background: #d0f5eb;
}

.nav-link.logout {
    color: #d9485f;
    background: #fff0f2;
}

.nav-link.logout:hover {
    background: #ffe0e5;
}

.container {
    width: min(1200px, 92%);
    margin: 0 auto;
    padding: 35px 0 55px;
}

.hero {
    position: relative;
    overflow: hidden;
    padding: 36px;
    border-radius: 25px;
    color: white;
    background: linear-gradient(120deg, #4546c8 0%, #6869ec 52%, #8585fa 100%);
    box-shadow: 0 18px 40px rgba(82,83,210,.2);
    animation: fadeUp .65s ease both;
}

.hero::before,
.hero::after {
    content: "";
    position: absolute;
    border-radius: 50%;
    pointer-events: none;
}

.hero::before {
    width: 270px;
    height: 270px;
    right: 7%;
    top: -160px;
    border: 35px solid rgba(255,255,255,.10);
}

.hero::after {
    width: 180px;
    height: 180px;
    right: -35px;
    bottom: -120px;
    background: rgba(255,255,255,.10);
}

.hero-content {
    position: relative;
    z-index: 1;
}

.eyebrow {
    display: inline-block;
    padding: 7px 12px;
    border: 1px solid rgba(255,255,255,.25);
    border-radius: 20px;
    background: rgba(255,255,255,.12);
    font-size: 11px;
    font-weight: 800;
    letter-spacing: 1.3px;
    text-transform: uppercase;
}

.hero h1 {
    margin-top: 17px;
    font-size: clamp(27px, 4vw, 39px);
    line-height: 1.2;
    letter-spacing: -1px;
}

.hero p {
    margin-top: 12px;
    max-width: 570px;
    color: rgba(255,255,255,.86);
    line-height: 1.7;
    font-size: 14px;
}

.hero-bottom {
    margin-top: 22px;
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 10px;
}

.hero-pill {
    padding: 9px 13px;
    border-radius: 10px;
    background: rgba(255,255,255,.15);
    border: 1px solid rgba(255,255,255,.13);
    font-size: 12px;
    font-weight: 700;
}

.stats-grid {
    display: grid;
    grid-template-columns: repeat(4, minmax(0, 1fr));
    gap: 18px;
    margin: 25px 0 32px;
}

.stat-card {
    position: relative;
    overflow: hidden;
    padding: 23px;
    background: var(--surface);
    border: 1px solid rgba(225,231,243,.9);
    border-radius: 19px;
    box-shadow: var(--shadow);
    transition: transform .25s ease, box-shadow .25s ease;
    animation: fadeUp .6s ease both;
}

.stat-card:nth-child(2) { animation-delay: .08s; }
.stat-card:nth-child(3) { animation-delay: .16s; }
.stat-card:nth-child(4) { animation-delay: .24s; }

.stat-card:hover {
    transform: translateY(-6px);
    box-shadow: 0 18px 38px rgba(39,52,95,.13);
}

.stat-card::after {
    content: "";
    position: absolute;
    width: 95px;
    height: 95px;
    border-radius: 50%;
    right: -42px;
    top: -42px;
    background: var(--soft);
}

.stat-top {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 10px;
}

.stat-label {
    color: var(--muted);
    font-size: 12px;
    font-weight: 700;
}

.stat-icon {
    position: relative;
    z-index: 1;
    display: grid;
    place-items: center;
    width: 43px;
    height: 43px;
    border-radius: 14px;
    background: var(--soft);
    font-size: 21px;
}

.stat-number {
    margin-top: 17px;
    font-size: 34px;
    font-weight: 800;
    letter-spacing: -1px;
    color: var(--ink);
}

.stat-caption {
    margin-top: 5px;
    color: var(--muted);
    font-size: 11px;
}

.stat-total { --soft: #eeeeff; }
.stat-pending { --soft: #fff4df; }
.stat-confirmed { --soft: #e0f8ef; }
.stat-completed { --soft: #e5efff; }

.stat-total .stat-number { color: #5859d6; }
.stat-pending .stat-number { color: #d28a15; }
.stat-confirmed .stat-number { color: #0d9478; }
.stat-completed .stat-number { color: #3375d6; }

.section {
    margin-top: 25px;
    background: white;
    border: 1px solid var(--line);
    border-radius: 21px;
    box-shadow: var(--shadow);
    overflow: hidden;
    animation: fadeUp .65s ease both;
}

.section-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 15px;
    padding: 23px 25px;
    border-bottom: 1px solid var(--line);
    background: linear-gradient(110deg, #fff, #fafbff);
}

.section-heading {
    display: flex;
    align-items: center;
    gap: 13px;
}

.section-icon {
    display: grid;
    place-items: center;
    width: 43px;
    height: 43px;
    border-radius: 14px;
    background: #eeeeff;
    font-size: 21px;
}

.pending-section .section-icon { background: #fff4df; }
.confirmed-section .section-icon { background: #e0f8ef; }
.completed-section .section-icon { background: #e5efff; }

.section-title {
    font-size: 17px;
    font-weight: 800;
}

.section-subtitle {
    margin-top: 5px;
    font-size: 12px;
    color: var(--muted);
}

.count-badge {
    min-width: 34px;
    padding: 8px 11px;
    text-align: center;
    border-radius: 10px;
    background: #eeeeff;
    color: #5556d3;
    font-size: 12px;
    font-weight: 800;
}

.pending-section .count-badge {
    color: #a66a08;
    background: #fff2d9;
}

.confirmed-section .count-badge {
    color: #087d65;
    background: #ddf7ec;
}

.completed-section .count-badge {
    color: #2864bf;
    background: #e4efff;
}

.appointment-list {
    display: grid;
    gap: 15px;
    padding: 22px;
}

.appointment-card {
    padding: 22px;
    border: 1px solid #e8edf5;
    border-radius: 17px;
    background: #fff;
    transition: .25s ease;
}

.appointment-card:hover {
    border-color: #c9caff;
    box-shadow: 0 10px 25px rgba(48,58,100,.07);
    transform: translateY(-3px);
}

.appointment-top {
    display: flex;
    align-items: flex-start;
    justify-content: space-between;
    gap: 15px;
}

.patient-info {
    display: flex;
    align-items: center;
    gap: 13px;
    min-width: 0;
}

.patient-avatar {
    width: 49px;
    height: 49px;
    flex-shrink: 0;
    display: grid;
    place-items: center;
    border-radius: 16px;
    color: white;
    background: linear-gradient(135deg, #7778f7, #4d4ed0);
    font-size: 21px;
    font-weight: 800;
}

.patient-name {
    font-size: 15px;
    font-weight: 800;
    overflow-wrap: anywhere;
}

.patient-id {
    margin-top: 5px;
    color: var(--muted);
    font-size: 11px;
}

.status {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    padding: 8px 11px;
    border-radius: 20px;
    font-size: 10px;
    font-weight: 800;
    letter-spacing: .3px;
    white-space: nowrap;
}

.status-requested {
    color: #a86b0a;
    background: #fff3dc;
}

.status-confirmed {
    color: #087e66;
    background: #def8ee;
}

.status-completed {
    color: #2864bf;
    background: #e5efff;
}

.appointment-details {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 12px;
    margin-top: 22px;
}

.detail {
    padding: 14px;
    border-radius: 12px;
    background: #f7f9fd;
    min-width: 0;
}

.detail-label {
    color: var(--muted);
    font-size: 10px;
    font-weight: 800;
    text-transform: uppercase;
    letter-spacing: .7px;
}

.detail-value {
    margin-top: 7px;
    font-size: 12px;
    font-weight: 700;
    line-height: 1.5;
    overflow-wrap: anywhere;
}

.reason {
    margin-top: 13px;
    padding: 14px 16px;
    border-radius: 12px;
    background: #f8f8ff;
    border-left: 3px solid #7778ed;
}

.reason-title {
    font-size: 11px;
    font-weight: 800;
    color: #5657ca;
}

.reason-text {
    margin-top: 6px;
    font-size: 12px;
    line-height: 1.7;
    color: #5b667a;
    overflow-wrap: anywhere;
}

.appointment-actions {
    display: flex;
    align-items: center;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 12px;
    margin-top: 18px;
    padding-top: 16px;
    border-top: 1px solid #edf0f6;
}

.patient-link {
    display: inline-flex;
    align-items: center;
    gap: 7px;
    padding: 10px 13px;
    border-radius: 10px;
    color: #5253ce;
    background: #f0f0ff;
    font-size: 12px;
    font-weight: 800;
    transition: .2s;
}

.patient-link:hover {
    background: #e1e2ff;
    transform: translateY(-1px);
}

.action-buttons {
    display: flex;
    flex-wrap: wrap;
    gap: 9px;
}

.action-form {
    display: inline-flex;
    margin: 0;
}

.btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 7px;
    padding: 10px 14px;
    border: 0;
    border-radius: 10px;
    font-family: inherit;
    font-size: 12px;
    font-weight: 800;
    cursor: pointer;
    transition: .22s ease;
}

.btn:hover {
    transform: translateY(-2px);
    filter: brightness(.97);
}

.btn-confirm {
    color: white;
    background: linear-gradient(135deg, #13ae8a, #07856c);
    box-shadow: 0 5px 12px rgba(13,148,110,.15);
}

.btn-reject {
    color: #cf4054;
    background: #fff0f2;
}

.btn-consult {
    color: white;
    background: linear-gradient(135deg, #6263e9, #4748c8);
    box-shadow: 0 5px 12px rgba(91,92,226,.17);
}

.btn:focus-visible,
.nav-link:focus-visible,
.patient-link:focus-visible {
    outline: 3px solid rgba(91,92,226,.35);
    outline-offset: 3px;
}

.empty {
    padding: 42px 20px;
    text-align: center;
}

.empty-icon {
    display: grid;
    place-items: center;
    width: 67px;
    height: 67px;
    margin: 0 auto 16px;
    border-radius: 22px;
    background: #f0f0ff;
    font-size: 30px;
}

.empty h3 {
    font-size: 16px;
}

.empty p {
    margin-top: 8px;
    color: var(--muted);
    font-size: 12px;
    line-height: 1.7;
}

.availability-callout {
    display: flex;
    align-items: center;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 15px;
    margin-top: 28px;
    padding: 22px 25px;
    border: 1px solid #d8eee8;
    border-radius: 18px;
    background: linear-gradient(110deg, #edfcf7, #f7fffc);
}

.callout-title {
    font-size: 14px;
    font-weight: 800;
    color: #166b60;
}

.callout-text {
    margin-top: 6px;
    color: #5e837d;
    font-size: 12px;
    line-height: 1.6;
}

.availability-button {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 12px 16px;
    border-radius: 11px;
    color: white;
    background: linear-gradient(135deg, #0d9d88, #08786c);
    font-size: 12px;
    font-weight: 800;
    transition: .2s;
}

.availability-button:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 18px rgba(13,148,136,.18);
}

.footer {
    padding: 24px 15px;
    text-align: center;
    color: #8994a7;
    font-size: 11px;
    line-height: 1.8;
}

.footer strong {
    color: #5556d0;
}

@keyframes fadeUp {
    from { opacity: 0; transform: translateY(16px); }
    to { opacity: 1; transform: translateY(0); }
}

@media (max-width: 900px) {
    .stats-grid {
        grid-template-columns: repeat(2, minmax(0, 1fr));
    }

    .topbar {
        padding: 13px 4%;
        align-items: flex-start;
    }

    .nav-links {
        flex-wrap: wrap;
        justify-content: flex-end;
    }

    .nav-link {
        padding: 9px 10px;
        font-size: 11px;
    }
}

@media (max-width: 600px) {
    .topbar {
        flex-direction: column;
        align-items: stretch;
        gap: 13px;
    }

    .nav-links {
        justify-content: flex-start;
    }

    .container {
        width: 94%;
        padding-top: 20px;
    }

    .hero {
        padding: 25px 21px;
        border-radius: 20px;
    }

    .stats-grid {
        gap: 11px;
        margin: 17px 0 25px;
    }

    .stat-card {
        padding: 16px;
        border-radius: 15px;
    }

    .stat-number {
        font-size: 29px;
    }

    .stat-icon {
        width: 35px;
        height: 35px;
        font-size: 17px;
    }

    .section-header {
        padding: 17px;
    }

    .appointment-list {
        padding: 12px;
    }

    .appointment-card {
        padding: 15px;
    }

    .appointment-top {
        align-items: flex-start;
    }

    .patient-avatar {
        width: 42px;
        height: 42px;
        border-radius: 13px;
    }

    .appointment-details {
        grid-template-columns: 1fr;
        gap: 8px;
        margin-top: 16px;
    }

    .detail {
        padding: 12px;
    }

    .appointment-actions {
        align-items: stretch;
        flex-direction: column;
    }

    .action-buttons {
        width: 100%;
    }

    .action-form {
        flex: 1;
    }

    .action-form .btn {
        width: 100%;
    }

    .availability-callout {
        padding: 18px;
    }
}

@media (prefers-reduced-motion: reduce) {
    *, *::before, *::after {
        animation-duration: .01ms !important;
        animation-iteration-count: 1 !important;
        scroll-behavior: auto !important;
        transition-duration: .01ms !important;
    }
}
</style>
</head>

<body>

<header class="topbar">
    <a class="brand" href="<%= contextPath %>/doctor/appointments">
        <div class="brand-icon">✚</div>
        <div>
            <div class="brand-name">Care<span>Bridge</span></div>
            <div class="brand-subtitle">Healthcare Workflow Platform</div>
        </div>
    </a>

    <nav class="nav-links" aria-label="Doctor navigation">
        <a class="nav-link active"
           href="<%= contextPath %>/doctor/appointments">
            📅 Appointments
        </a>

        <a class="nav-link availability"
           href="<%= contextPath %>/doctor/availability">
            🗓️ Manage Availability
        </a>

        <a class="nav-link logout"
           href="<%= contextPath %>/logout">
            ↪ Logout
        </a>
    </nav>
</header>

<main class="container">

    <section class="hero">
        <div class="hero-content">
            <span class="eyebrow">Doctor Dashboard</span>

            <h1>Welcome back, <%= doctorName %> 👋</h1>

            <p>
                Manage your appointments, respond to patient requests,
                and continue consultations from one simple dashboard.
            </p>

            <div class="hero-bottom">
                <span class="hero-pill">📋 Appointment Management</span>
                <span class="hero-pill">💙 Patient Care</span>
                <span class="hero-pill">🔒 CareBridge Portal</span>
            </div>
        </div>
    </section>

    <section class="stats-grid" aria-label="Appointment statistics">

        <div class="stat-card stat-total">
            <div class="stat-top">
                <span class="stat-label">Total Appointments</span>
                <span class="stat-icon">📊</span>
            </div>
            <div class="stat-number"><%= totalCount %></div>
            <div class="stat-caption">Appointments in the loaded lists</div>
        </div>

        <div class="stat-card stat-pending">
            <div class="stat-top">
                <span class="stat-label">Pending Requests</span>
                <span class="stat-icon">⏳</span>
            </div>
            <div class="stat-number"><%= pendingCount %></div>
            <div class="stat-caption">Waiting for your response</div>
        </div>

        <div class="stat-card stat-confirmed">
            <div class="stat-top">
                <span class="stat-label">Confirmed</span>
                <span class="stat-icon">✓</span>
            </div>
            <div class="stat-number"><%= confirmedCount %></div>
            <div class="stat-caption">Appointments awaiting consultation</div>
        </div>

        <div class="stat-card stat-completed">
            <div class="stat-top">
                <span class="stat-label">Completed</span>
                <span class="stat-icon">🏆</span>
            </div>
            <div class="stat-number"><%= completedCount %></div>
            <div class="stat-caption">Completed patient appointments</div>
        </div>

    </section>

    <!-- PENDING APPOINTMENTS -->
    <section class="section pending-section">
        <div class="section-header">
            <div class="section-heading">
                <div class="section-icon">⏳</div>
                <div>
                    <div class="section-title">Pending Requests</div>
                    <div class="section-subtitle">
                        Review and respond to appointment requests
                    </div>
                </div>
            </div>
            <span class="count-badge"><%= pendingCount %></span>
        </div>

        <% if (requestedAppointments == null || requestedAppointments.isEmpty()) { %>
            <div class="empty">
                <div class="empty-icon">📭</div>
                <h3>No pending requests</h3>
                <p>New patient appointment requests will appear here.</p>
            </div>
        <% } else { %>
            <div class="appointment-list">
                <% for (AppointmentDTO appointment : requestedAppointments) { %>
                    <article class="appointment-card">
                        <div class="appointment-top">
                            <div class="patient-info">
                                <div class="patient-avatar">👤</div>
                                <div>
                                    <div class="patient-name">
                                        Patient #<%= appointment.getPatientId() %>
                                    </div>
                                    <div class="patient-id">
                                        Appointment #<%= appointment.getAppointmentId() %>
                                    </div>
                                </div>
                            </div>

                            <span class="status status-requested">● Pending</span>
                        </div>

                        <div class="appointment-details">
                            <div class="detail">
                                <div class="detail-label">📅 Appointment Date</div>
                                <div class="detail-value"><%= appointment.getAppointmentDate() %></div>
                            </div>

                            <div class="detail">
                                <div class="detail-label">🕒 Time</div>
                                <div class="detail-value">
                                    <%= appointment.getStartTime() %>
                                    – <%= appointment.getEndTime() %>
                                </div>
                            </div>

                            <div class="detail">
                                <div class="detail-label">🆔 Appointment ID</div>
                                <div class="detail-value">#<%= appointment.getAppointmentId() %></div>
                            </div>
                        </div>

                        <div class="reason">
                            <div class="reason-title">Patient's Reason</div>
                            <div class="reason-text">
                                <%= appointment.getReason() == null
                                    || appointment.getReason().trim().isEmpty()
                                    ? "No reason provided."
                                    : appointment.getReason() %>
                            </div>
                        </div>

                        <div class="appointment-actions">
                            <a class="patient-link"
                               href="<%= contextPath %>/doctor/patient-details?patientId=<%= appointment.getPatientId() %>">
                                👤 View Patient Details
                            </a>

                            <div class="action-buttons">
                                <form class="action-form"
                                      action="<%= contextPath %>/doctor/confirm-appointment"
                                      method="post"
                                      onsubmit="return confirm('Confirm this appointment?');">
                                    <input type="hidden" name="appointmentId"
                                           value="<%= appointment.getAppointmentId() %>">
                                    <button class="btn btn-confirm" type="submit">
                                        ✓ Confirm
                                    </button>
                                </form>

                                <form class="action-form"
                                      action="<%= contextPath %>/doctor/reject-appointment"
                                      method="post"
                                      onsubmit="return confirm('Reject this appointment request?');">
                                    <input type="hidden" name="appointmentId"
                                           value="<%= appointment.getAppointmentId() %>">
                                    <button class="btn btn-reject" type="submit">
                                        ✕ Reject
                                    </button>
                                </form>
                            </div>
                        </div>
                    </article>
                <% } %>
            </div>
        <% } %>
    </section>

    <!-- CONFIRMED APPOINTMENTS -->
    <section class="section confirmed-section">
        <div class="section-header">
            <div class="section-heading">
                <div class="section-icon">✓</div>
                <div>
                    <div class="section-title">Confirmed Appointments</div>
                    <div class="section-subtitle">
                        Appointments ready for consultation
                    </div>
                </div>
            </div>
            <span class="count-badge"><%= confirmedCount %></span>
        </div>

        <% if (confirmedAppointments == null || confirmedAppointments.isEmpty()) { %>
            <div class="empty">
                <div class="empty-icon">🗓️</div>
                <h3>No confirmed appointments</h3>
                <p>Confirmed patient appointments will appear here.</p>
            </div>
        <% } else { %>
            <div class="appointment-list">
                <% for (AppointmentDTO appointment : confirmedAppointments) { %>
                    <article class="appointment-card">
                        <div class="appointment-top">
                            <div class="patient-info">
                                <div class="patient-avatar">👤</div>
                                <div>
                                    <div class="patient-name">
                                        Patient #<%= appointment.getPatientId() %>
                                    </div>
                                    <div class="patient-id">
                                        Appointment #<%= appointment.getAppointmentId() %>
                                    </div>
                                </div>
                            </div>

                            <span class="status status-confirmed">● Confirmed</span>
                        </div>

                        <div class="appointment-details">
                            <div class="detail">
                                <div class="detail-label">📅 Appointment Date</div>
                                <div class="detail-value"><%= appointment.getAppointmentDate() %></div>
                            </div>

                            <div class="detail">
                                <div class="detail-label">🕒 Time</div>
                                <div class="detail-value">
                                    <%= appointment.getStartTime() %>
                                    – <%= appointment.getEndTime() %>
                                </div>
                            </div>

                            <div class="detail">
                                <div class="detail-label">🆔 Appointment ID</div>
                                <div class="detail-value">#<%= appointment.getAppointmentId() %></div>
                            </div>
                        </div>

                        <div class="reason">
                            <div class="reason-title">Patient's Reason</div>
                            <div class="reason-text">
                                <%= appointment.getReason() == null
                                    || appointment.getReason().trim().isEmpty()
                                    ? "No reason provided."
                                    : appointment.getReason() %>
                            </div>
                        </div>

                        <div class="appointment-actions">
                            <a class="patient-link"
                               href="<%= contextPath %>/doctor/patient-details?patientId=<%= appointment.getPatientId() %>">
                                👤 View Patient Details
                            </a>

                            <div class="action-buttons">
                                <a class="btn btn-consult"
                                   href="<%= contextPath %>/doctor/consultation?appointmentId=<%= appointment.getAppointmentId() %>">
                                    🩺 Start Consultation →
                                </a>
                            </div>
                        </div>
                    </article>
                <% } %>
            </div>
        <% } %>
    </section>

    <!-- COMPLETED APPOINTMENTS -->
    <section class="section completed-section">
        <div class="section-header">
            <div class="section-heading">
                <div class="section-icon">🏆</div>
                <div>
                    <div class="section-title">Completed Appointments</div>
                    <div class="section-subtitle">
                        Patient appointments whose consultations are completed
                    </div>
                </div>
            </div>
            <span class="count-badge"><%= completedCount %></span>
        </div>

        <% if (completedAppointments == null || completedAppointments.isEmpty()) { %>
            <div class="empty">
                <div class="empty-icon">✨</div>
                <h3>No completed appointments to display</h3>
                <p>Completed consultations will appear here when the backend supplies the completed appointment list.</p>
            </div>
        <% } else { %>
            <div class="appointment-list">
                <% for (AppointmentDTO appointment : completedAppointments) { %>
                    <article class="appointment-card">
                        <div class="appointment-top">
                            <div class="patient-info">
                                <div class="patient-avatar">👤</div>
                                <div>
                                    <div class="patient-name">
                                        Patient #<%= appointment.getPatientId() %>
                                    </div>
                                    <div class="patient-id">
                                        Appointment #<%= appointment.getAppointmentId() %>
                                    </div>
                                </div>
                            </div>

                            <span class="status status-completed">✓ Completed</span>
                        </div>

                        <div class="appointment-details">
                            <div class="detail">
                                <div class="detail-label">📅 Appointment Date</div>
                                <div class="detail-value"><%= appointment.getAppointmentDate() %></div>
                            </div>

                            <div class="detail">
                                <div class="detail-label">🕒 Time</div>
                                <div class="detail-value">
                                    <%= appointment.getStartTime() %>
                                    – <%= appointment.getEndTime() %>
                                </div>
                            </div>

                            <div class="detail">
                                <div class="detail-label">🆔 Appointment ID</div>
                                <div class="detail-value">#<%= appointment.getAppointmentId() %></div>
                            </div>
                        </div>

                        <div class="reason">
                            <div class="reason-title">Patient's Reason</div>
                            <div class="reason-text">
                                <%= appointment.getReason() == null
                                    || appointment.getReason().trim().isEmpty()
                                    ? "No reason provided."
                                    : appointment.getReason() %>
                            </div>
                        </div>

                        <div class="appointment-actions">
                            <a class="patient-link"
                               href="<%= contextPath %>/doctor/patient-details?patientId=<%= appointment.getPatientId() %>">
                                👤 View Patient Details
                            </a>
                        </div>
                    </article>
                <% } %>
            </div>
        <% } %>
    </section>

    <section class="availability-callout">
        <div>
            <div class="callout-title">🗓️ Manage Your Availability</div>
            <div class="callout-text">
                Keep your available dates and time slots up to date for patients.
            </div>
        </div>

        <a class="availability-button"
           href="<%= contextPath %>/doctor/availability">
            Manage Availability →
        </a>
    </section>

</main>

<footer class="footer">
    <div>© 2026 <strong>CareBridge</strong> | Healthcare Appointment &amp; Clinical Workflow Platform</div>
    <div>Connecting doctors and patients through better healthcare.</div>
</footer>

</body>
</html>
