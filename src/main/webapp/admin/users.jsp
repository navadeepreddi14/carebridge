<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.carebridge.dto.UserDTO" %>

<%
    List<UserDTO> users =
            (List<UserDTO>) request.getAttribute("users");

    int totalUsers =
            users != null ? users.size() : 0;
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Manage Users | CareBridge</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, Helvetica, sans-serif;
            background: #f5f7fb;
            color: #172033;
        }

        /* ================= HEADER ================= */

        .header {
            height: 72px;
            background: #ffffff;
            border-bottom: 1px solid #e5e7eb;

            display: flex;
            align-items: center;
            justify-content: space-between;

            padding: 0 42px;

            position: sticky;
            top: 0;
            z-index: 100;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .brand-icon {
            width: 42px;
            height: 42px;

            background: #0f766e;
            color: white;

            border-radius: 12px;

            display: flex;
            align-items: center;
            justify-content: center;

            font-size: 21px;
            font-weight: bold;
        }

        .brand-name {
            font-size: 22px;
            font-weight: 700;
            color: #102a43;
        }

        .brand-name span {
            color: #0f766e;
        }

        .nav {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .nav a {
            text-decoration: none;
            color: #4b5563;

            padding: 9px 14px;

            border-radius: 8px;

            font-size: 14px;
            font-weight: 600;
        }

        .nav a:hover {
            background: #ecfdf5;
            color: #0f766e;
        }

        .logout {
            background: #fff1f2 !important;
            color: #dc2626 !important;
        }

        .logout:hover {
            background: #fee2e2 !important;
        }


        /* ================= MAIN ================= */

        .main {
            width: 94%;
            max-width: 1400px;
            margin: 38px auto;
        }


        /* ================= PAGE TOP ================= */

        .page-top {
            display: flex;
            align-items: flex-end;
            justify-content: space-between;

            margin-bottom: 28px;
        }

        .page-title h1 {
            font-size: 30px;
            color: #102a43;
            margin-bottom: 7px;
        }

        .page-title p {
            color: #6b7280;
            font-size: 14px;
        }


        /* ================= STAT ================= */

        .stat-card {
            background: white;

            min-width: 190px;

            padding: 17px 22px;

            border-radius: 14px;

            border: 1px solid #e5e7eb;

            box-shadow:
                0 5px 18px rgba(15, 23, 42, 0.05);
        }

        .stat-label {
            color: #6b7280;
            font-size: 13px;
            margin-bottom: 5px;
        }

        .stat-value {
            color: #0f766e;
            font-size: 27px;
            font-weight: 700;
        }


        /* ================= TABLE CARD ================= */

        .table-card {
            background: #ffffff;

            border: 1px solid #e5e7eb;

            border-radius: 16px;

            box-shadow:
                0 8px 30px rgba(15, 23, 42, 0.06);

            overflow: hidden;
        }

        .table-header {
            padding: 20px 24px;

            border-bottom: 1px solid #e5e7eb;

            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .table-header h2 {
            font-size: 17px;
            color: #1f2937;
        }

        .table-header p {
            margin-top: 4px;
            font-size: 13px;
            color: #9ca3af;
        }


        /* ================= TABLE ================= */

        .table-wrapper {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 950px;
        }

        thead {
            background: #f8fafc;
        }

        th {
            padding: 15px 18px;

            text-align: left;

            font-size: 12px;

            text-transform: uppercase;

            letter-spacing: 0.5px;

            color: #64748b;

            font-weight: 700;

            border-bottom: 1px solid #e5e7eb;
        }

        td {
            padding: 16px 18px;

            border-bottom: 1px solid #f0f2f5;

            font-size: 14px;

            color: #374151;

            vertical-align: middle;
        }

        tbody tr {
            transition: 0.2s ease;
        }

        tbody tr:hover {
            background: #f8fffe;
        }

        tbody tr:last-child td {
            border-bottom: none;
        }


        /* ================= USER ================= */

        .user-id {
            color: #0f766e;
            font-weight: 700;
        }

        .user-name {
            display: flex;
            align-items: center;
            gap: 11px;

            font-weight: 600;

            color: #1f2937;
        }

        .avatar {
            width: 38px;
            height: 38px;

            border-radius: 50%;

            background: #e0f2fe;

            color: #0369a1;

            display: flex;
            align-items: center;
            justify-content: center;

            font-size: 14px;
            font-weight: 700;
        }


        /* ================= ROLE ================= */

        .role {
            display: inline-flex;

            padding: 5px 10px;

            border-radius: 20px;

            background: #ecfdf5;

            color: #047857;

            font-size: 11px;

            font-weight: 700;

            letter-spacing: 0.4px;
        }


        /* ================= STATUS ================= */

        .status-active {
            display: inline-flex;

            align-items: center;

            gap: 6px;

            padding: 5px 10px;

            border-radius: 20px;

            background: #dcfce7;

            color: #166534;

            font-size: 11px;

            font-weight: 700;
        }

        .status-active::before {
            content: "";

            width: 7px;
            height: 7px;

            background: #22c55e;

            border-radius: 50%;
        }

        .status-inactive {
            display: inline-flex;

            align-items: center;

            gap: 6px;

            padding: 5px 10px;

            border-radius: 20px;

            background: #fee2e2;

            color: #991b1b;

            font-size: 11px;

            font-weight: 700;
        }

        .status-inactive::before {
            content: "";

            width: 7px;
            height: 7px;

            background: #ef4444;

            border-radius: 50%;
        }


        /* ================= ACTIONS ================= */

        .actions {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .action-btn {
            border: none;

            padding: 8px 12px;

            border-radius: 7px;

            font-size: 12px;

            font-weight: 600;

            cursor: pointer;
        }

        .edit-btn {
            background: #eff6ff;
            color: #1d4ed8;
        }

        .edit-btn:hover {
            background: #dbeafe;
        }

        .delete-btn {
            background: #fff1f2;
            color: #dc2626;
        }

        .delete-btn:hover {
            background: #fee2e2;
        }


        /* ================= EMPTY ================= */

        .empty {
            padding: 70px 20px;
            text-align: center;
        }

        .empty-icon {
            width: 64px;
            height: 64px;

            margin: 0 auto 18px;

            border-radius: 50%;

            background: #ecfdf5;

            color: #0f766e;

            display: flex;
            align-items: center;
            justify-content: center;

            font-size: 25px;
        }

        .empty h3 {
            color: #374151;
            margin-bottom: 7px;
        }

        .empty p {
            color: #9ca3af;
            font-size: 14px;
        }


        /* ================= BACK ================= */

        .bottom {
            margin-top: 22px;
        }

        .back-btn {
            display: inline-flex;

            align-items: center;

            gap: 8px;

            padding: 11px 18px;

            background: #ffffff;

            border: 1px solid #d1d5db;

            color: #374151;

            text-decoration: none;

            border-radius: 8px;

            font-size: 14px;

            font-weight: 600;
        }

        .back-btn:hover {
            border-color: #0f766e;
            color: #0f766e;
            background: #f0fdfa;
        }


        /* ================= FOOTER ================= */

        .footer {
            text-align: center;

            padding: 30px;

            color: #9ca3af;

            font-size: 13px;
        }


        /* ================= RESPONSIVE ================= */

        @media (max-width: 750px) {

            .header {
                padding: 0 18px;
            }

            .brand-name {
                font-size: 19px;
            }

            .nav a:not(.logout) {
                display: none;
            }

            .main {
                width: 95%;
                margin: 25px auto;
            }

            .page-top {
                flex-direction: column;
                align-items: flex-start;
                gap: 18px;
            }

            .stat-card {
                width: 100%;
            }

            .page-title h1 {
                font-size: 25px;
            }
        }

    </style>

</head>


<body>


<!-- ================= HEADER ================= -->

<header class="header">

    <div class="brand">

        <div class="brand-icon">
            +
        </div>

        <div class="brand-name">
            Care<span>Bridge</span>
        </div>

    </div>


    <nav class="nav">

        <a href="<%= request.getContextPath() %>/admin/dashboard">
            Dashboard
        </a>

        <a href="<%= request.getContextPath() %>/admin/doctors">
            Doctors
        </a>

        <a href="<%= request.getContextPath() %>/admin/patients">
            Patients
        </a>

        <a class="logout"
           href="<%= request.getContextPath() %>/logout">
            Logout
        </a>

    </nav>

</header>



<!-- ================= MAIN ================= -->

<main class="main">


    <div class="page-top">

        <div class="page-title">

            <h1>Manage Users</h1>

            <p>
                View and manage all registered CareBridge users.
            </p>

        </div>


        <div class="stat-card">

            <div class="stat-label">
                Total Users
            </div>

            <div class="stat-value">
                <%= totalUsers %>
            </div>

        </div>

    </div>



    <!-- ================= USER TABLE ================= -->

    <div class="table-card">


        <div class="table-header">

            <div>

                <h2>User Directory</h2>

                <p>
                    Registered system users and account status
                </p>

            </div>

        </div>


        <% if (users != null && !users.isEmpty()) { %>


            <div class="table-wrapper">

                <table>

                    <thead>

                        <tr>

                            <th>ID</th>

                            <th>User</th>

                            <th>Email</th>

                            <th>Phone</th>

                            <th>Role</th>

                            <th>Status</th>

                            <th>Actions</th>

                        </tr>

                    </thead>


                    <tbody>


                    <% for (UserDTO user : users) { %>


                        <%
                            String name =
                                    user.getFullName();

                            String firstLetter =
                                    (name != null &&
                                     !name.trim().isEmpty())
                                    ? name.trim()
                                        .substring(0, 1)
                                        .toUpperCase()
                                    : "U";
                        %>


                        <tr>


                            <!-- ID -->

                            <td class="user-id">

                                #<%= user.getUserId() %>

                            </td>


                            <!-- USER -->

                            <td>

                                <div class="user-name">

                                    <div class="avatar">
                                        <%= firstLetter %>
                                    </div>

                                    <span>
                                        <%= name != null
                                            ? name
                                            : "-" %>
                                    </span>

                                </div>

                            </td>


                            <!-- EMAIL -->

                            <td>

                                <%= user.getEmail() != null
                                    ? user.getEmail()
                                    : "-" %>

                            </td>


                            <!-- PHONE -->

                            <td>

                                <%= user.getPhone() != null
                                    ? user.getPhone()
                                    : "-" %>

                            </td>


                            <!-- ROLE -->

                            <td>

                                <span class="role">

                                    <%= user.getRole() != null
                                        ? user.getRole()
                                        : "USER" %>

                                </span>

                            </td>


                            <!-- STATUS -->

                            <td>

                                <% if ("ACTIVE".equalsIgnoreCase(
                                            user.getStatus())) { %>

                                    <span class="status-active">
                                        ACTIVE
                                    </span>

                                <% } else { %>

                                    <span class="status-inactive">
                                        INACTIVE
                                    </span>

                                <% } %>

                            </td>


                            <!-- ACTIONS -->

                            <td>

                                <div class="actions">

                                    <!--
                                        IMPORTANT:
                                        Keep your existing
                                        Update/Delete forms here
                                        if your current users.jsp
                                        already contains them.
                                    -->

                                    <form method="post"
                                          action="<%= request.getContextPath() %>/admin/users"
                                          style="display:inline;">

                                        <input
                                            type="hidden"
                                            name="action"
                                            value="delete">

                                        <input
                                            type="hidden"
                                            name="userId"
                                            value="<%= user.getUserId() %>">

                                        <button
                                            type="submit"
                                            class="action-btn delete-btn"
                                            onclick="return confirm('Are you sure you want to delete this user?');">

                                            Delete

                                        </button>

                                    </form>

                                </div>

                            </td>


                        </tr>


                    <% } %>


                    </tbody>

                </table>

            </div>


        <% } else { %>


            <div class="empty">

                <div class="empty-icon">
                    👤
                </div>

                <h3>No Users Found</h3>

                <p>
                    There are currently no registered users.
                </p>

            </div>


        <% } %>


    </div>



    <!-- BACK -->

    <div class="bottom">

        <a
            class="back-btn"
            href="<%= request.getContextPath() %>/admin/dashboard">

            ← Back to Dashboard

        </a>

    </div>


</main>



<footer class="footer">

    © 2026 CareBridge · Healthcare Administration

</footer>


</body>

</html>