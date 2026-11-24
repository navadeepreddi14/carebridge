<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.carebridge.dto.AppointmentDTO"%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>My Appointments</title>

    <style>

        body {
            font-family: Arial, sans-serif;
            background-color: #f4f7fb;
            margin: 0;
            padding: 30px;
        }

        .container {
            max-width: 1200px;
            margin: auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.08);
        }

        h1 {
            color: #123b5d;
            margin-bottom: 25px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background-color: #123b5d;
            color: white;
            padding: 14px;
            text-align: left;
        }

        td {
            padding: 13px;
            border-bottom: 1px solid #ddd;
        }

        tr:hover {
            background-color: #f7fbff;
        }

        .status {
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }

        .requested {
            background-color: #fff3cd;
            color: #856404;
        }

        .confirmed {
            background-color: #d4edda;
            color: #155724;
        }

        .completed {
            background-color: #cce5ff;
            color: #004085;
        }

        .cancelled,
        .rejected {
            background-color: #f8d7da;
            color: #721c24;
        }

        .rescheduled {
            background-color: #e2d9f3;
            color: #563d7c;
        }

        .no-show {
            background-color: #e5e5e5;
            color: #555;
        }

        .cancel-btn {
            background-color: #dc3545;
            color: white;
            border: none;
            padding: 7px 12px;
            border-radius: 6px;
            cursor: pointer;
        }

        .cancel-btn:hover {
            background-color: #b02a37;
        }

        .no-action {
            color: #888;
        }

        .back-btn {
            display: inline-block;
            margin-top: 25px;
            background-color: #087fd8;
            color: white;
            text-decoration: none;
            padding: 10px 18px;
            border-radius: 7px;
        }

        .empty {
            text-align: center;
            padding: 40px;
            color: #777;
        }

    </style>

</head>


<body>


<div class="container">


    <h1>
        My Appointments
    </h1>


    <%

        List<AppointmentDTO> appointments =
            (List<AppointmentDTO>) request.getAttribute("appointments");

    %>


    <%

        if (appointments != null && !appointments.isEmpty()) {

    %>


    <table>


        <thead>

            <tr>

                <th>
                    Appointment ID
                </th>

                <th>
                    Doctor ID
                </th>

                <th>
                    Date
                </th>

                <th>
                    Time
                </th>

                <th>
                    Reason
                </th>

                <th>
                    Status
                </th>

                <th>
                    Action
                </th>

            </tr>

        </thead>


        <tbody>


        <%

            for (AppointmentDTO appointment : appointments) {

                String status = appointment.getStatus();

                String statusClass = "";

                if ("REQUESTED".equalsIgnoreCase(status)) {

                    statusClass = "requested";

                } else if ("CONFIRMED".equalsIgnoreCase(status)) {

                    statusClass = "confirmed";

                } else if ("COMPLETED".equalsIgnoreCase(status)) {

                    statusClass = "completed";

                } else if ("CANCELLED".equalsIgnoreCase(status)) {

                    statusClass = "cancelled";

                } else if ("REJECTED".equalsIgnoreCase(status)) {

                    statusClass = "rejected";

                } else if ("RESCHEDULED".equalsIgnoreCase(status)) {

                    statusClass = "rescheduled";

                } else if ("NO_SHOW".equalsIgnoreCase(status)) {

                    statusClass = "no-show";
                }

        %>


            <tr>


                <td>

                    #<%= appointment.getAppointmentId() %>

                </td>


                <td>

                    <%= appointment.getDoctorId() %>

                </td>


                <td>

                    <%= appointment.getAppointmentDate() %>

                </td>


                <td>

                    <%= appointment.getAppointmentTime() %>

                </td>


                <td>

                    <%= appointment.getReason() != null
                        ? appointment.getReason()
                        : "General Consultation" %>

                </td>


                <td>

                    <span class="status <%= statusClass %>">

                        <%= status %>

                    </span>

                </td>


                <td>


                    <%

                        if ("REQUESTED".equalsIgnoreCase(status)
                            || "CONFIRMED".equalsIgnoreCase(status)) {

                    %>


                    <form
                        action="<%= request.getContextPath() %>/patient/appointments"
                        method="post"
                        onsubmit="return confirm('Are you sure you want to cancel this appointment?');">


                        <input
                            type="hidden"
                            name="action"
                            value="cancel">


                        <input
                            type="hidden"
                            name="appointmentId"
                            value="<%= appointment.getAppointmentId() %>">


                        <button
                            type="submit"
                            class="cancel-btn">

                            Cancel

                        </button>


                    </form>


                    <%

                        } else {

                    %>


                        <span class="no-action">
                            No Action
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


    <%

        } else {

    %>


        <div class="empty">

            <h2>
                No Appointments Found
            </h2>

            <p>
                You haven't booked any appointments yet.
            </p>

        </div>


    <%

        }

    %>


    <a
        href="<%= request.getContextPath() %>/patient/dashboard.html"
        class="back-btn">

        ← Back to Dashboard

    </a>


</div>


</body>

</html>