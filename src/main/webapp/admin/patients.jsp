<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.carebridge.dto.PatientDTO" %>

<%
    List<PatientDTO> patients =
            (List<PatientDTO>) request.getAttribute("patients");

    int totalPatients =
            patients != null ? patients.size() : 0;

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

    <title>Manage Patients | CareBridge</title>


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


        /* =========================
           HEADER
        ========================= */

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
            gap: 10px;
        }


        .nav a {
            text-decoration: none;
            color: #4b5563;

            padding: 9px 15px;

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


        /* =========================
           MAIN
        ========================= */

        .main {
            width: 94%;
            max-width: 1450px;

            margin: 38px auto;
        }


        /* =========================
           PAGE TOP
        ========================= */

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


        /* =========================
           STAT CARD
        ========================= */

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


        /* =========================
           MESSAGE
        ========================= */

        .message {
            padding: 14px 18px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-size: 14px;
            font-weight: 600;
        }


        .success-message {
            background: #ecfdf5;
            color: #047857;
            border: 1px solid #a7f3d0;
        }


        .error-message {
            background: #fff1f2;
            color: #be123c;
            border: 1px solid #fecdd3;
        }


        /* =========================
           TABLE CARD
        ========================= */

        .table-card {
            background: #ffffff;

            border: 1px solid #e5e7eb;

            border-radius: 16px;

            box-shadow:
                0 8px 30px rgba(15, 23, 42, 0.06);

            overflow: hidden;
        }


        /* =========================
           TABLE HEADER
        ========================= */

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


        /* =========================
           TABLE
        ========================= */

        .table-wrapper {
            overflow-x: auto;
        }


        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 1250px;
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
            padding: 17px 18px;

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


        /* =========================
           PATIENT ID
        ========================= */

        .patient-id {
            color: #0f766e;
            font-weight: 700;
        }


        /* =========================
           PATIENT NAME
        ========================= */

        .patient-name {
            display: flex;
            align-items: center;
            gap: 11px;

            font-weight: 600;

            color: #1f2937;
        }


        .avatar {
            width: 36px;
            height: 36px;

            border-radius: 50%;

            background: #dff8f5;

            color: #0f766e;

            display: flex;
            align-items: center;
            justify-content: center;

            font-size: 14px;
            font-weight: 700;
        }


        /* =========================
           EMAIL
        ========================= */

        .email {
            color: #475569;
        }


        /* =========================
           BLOOD GROUP
        ========================= */

        .blood {
            display: inline-flex;

            align-items: center;
            justify-content: center;

            min-width: 43px;

            padding: 5px 9px;

            border-radius: 7px;

            background: #fff1f2;

            color: #be123c;

            font-size: 12px;

            font-weight: 700;
        }


        /* =========================
           GENDER
        ========================= */

        .gender {
            color: #475569;
        }


        /* =========================
           ADDRESS
        ========================= */

        .address {
            max-width: 180px;

            color: #64748b;

            white-space: nowrap;

            overflow: hidden;

            text-overflow: ellipsis;
        }


        /* =========================
           ACTIONS
        ========================= */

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

            transition: 0.2s;
        }


        .update-btn {
            background: #eff6ff;
            color: #2563eb;
        }


        .update-btn:hover {
            background: #dbeafe;
        }


        .delete-btn {
            background: #fff1f2;
            color: #dc2626;
        }


        .delete-btn:hover {
            background: #fee2e2;
        }


        /* =========================
           MODAL
        ========================= */

        .modal {
            display: none;

            position: fixed;

            inset: 0;

            background: rgba(15, 23, 42, 0.55);

            z-index: 1000;

            align-items: center;

            justify-content: center;

            padding: 20px;
        }


        .modal-content {
            width: 100%;
            max-width: 650px;

            background: white;

            border-radius: 16px;

            box-shadow:
                0 20px 60px rgba(15, 23, 42, 0.25);

            overflow: hidden;

            max-height: 90vh;

            overflow-y: auto;
        }


        .modal-header {
            padding: 20px 24px;

            border-bottom: 1px solid #e5e7eb;

            display: flex;

            justify-content: space-between;

            align-items: center;
        }


        .modal-header h2 {
            font-size: 19px;
            color: #102a43;
        }


        .close-btn {
            border: none;

            background: #f1f5f9;

            width: 34px;
            height: 34px;

            border-radius: 50%;

            cursor: pointer;

            font-size: 18px;

            color: #64748b;
        }


        .close-btn:hover {
            background: #e2e8f0;
        }


        .form {
            padding: 24px;
        }


        .form-grid {
            display: grid;

            grid-template-columns: 1fr 1fr;

            gap: 18px;
        }


        .form-group {
            display: flex;

            flex-direction: column;

            gap: 7px;
        }


        .form-group.full {
            grid-column: 1 / -1;
        }


        .form-group label {
            font-size: 13px;

            font-weight: 600;

            color: #374151;
        }


        .form-group input,
        .form-group select,
        .form-group textarea {

            width: 100%;

            padding: 11px 12px;

            border: 1px solid #d1d5db;

            border-radius: 8px;

            outline: none;

            font-size: 14px;

            color: #1f2937;

            background: white;
        }


        .form-group textarea {
            min-height: 85px;

            resize: vertical;
        }


        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {

            border-color: #0f766e;

            box-shadow:
                0 0 0 3px rgba(15, 118, 110, 0.10);
        }


        .modal-footer {

            padding: 18px 24px;

            border-top: 1px solid #e5e7eb;

            display: flex;

            justify-content: flex-end;

            gap: 10px;
        }


        .cancel-btn {

            padding: 10px 18px;

            border: 1px solid #d1d5db;

            background: white;

            color: #374151;

            border-radius: 8px;

            cursor: pointer;

            font-weight: 600;
        }


        .save-btn {

            padding: 10px 20px;

            border: none;

            background: #0f766e;

            color: white;

            border-radius: 8px;

            cursor: pointer;

            font-weight: 600;
        }


        .save-btn:hover {
            background: #115e59;
        }


        /* =========================
           DELETE MODAL
        ========================= */

        .delete-modal-content {
            width: 100%;

            max-width: 430px;

            background: white;

            border-radius: 16px;

            padding: 30px;

            text-align: center;

            box-shadow:
                0 20px 60px rgba(15, 23, 42, 0.25);
        }


        .delete-icon {

            width: 60px;
            height: 60px;

            margin: 0 auto 18px;

            border-radius: 50%;

            background: #fff1f2;

            color: #dc2626;

            display: flex;

            align-items: center;

            justify-content: center;

            font-size: 26px;
        }


        .delete-modal-content h2 {
            font-size: 20px;

            color: #1f2937;

            margin-bottom: 8px;
        }


        .delete-modal-content p {

            color: #6b7280;

            font-size: 14px;

            line-height: 1.6;

            margin-bottom: 22px;
        }


        .delete-actions {

            display: flex;

            justify-content: center;

            gap: 10px;
        }


        .delete-confirm {

            border: none;

            padding: 10px 20px;

            border-radius: 8px;

            background: #dc2626;

            color: white;

            font-weight: 600;

            cursor: pointer;
        }


        .delete-confirm:hover {
            background: #b91c1c;
        }


        /* =========================
           EMPTY STATE
        ========================= */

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


        /* =========================
           BACK BUTTON
        ========================= */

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


        /* =========================
           FOOTER
        ========================= */

        .footer {

            text-align: center;

            padding: 30px;

            color: #9ca3af;

            font-size: 13px;
        }


        /* =========================
           RESPONSIVE
        ========================= */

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


            .form-grid {
                grid-template-columns: 1fr;
            }


            .form-group.full {
                grid-column: auto;
            }

        }

    </style>

</head>


<body>


<!-- =========================
     HEADER
========================= -->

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

        <a href="<%= request.getContextPath() %>/admin/users">
            Users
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


<!-- =========================
     MAIN
========================= -->

<main class="main">


    <!-- PAGE TOP -->

    <div class="page-top">

        <div class="page-title">

            <h1>
                Manage Patients
            </h1>

            <p>
                View, update and manage all registered patients.
            </p>

        </div>


        <div class="stat-card">

            <div class="stat-label">
                Total Patients
            </div>

            <div class="stat-value">
                <%= totalPatients %>
            </div>

        </div>

    </div>


    <!-- =========================
         SUCCESS / ERROR MESSAGE
    ========================= -->

    <% if ("updated".equals(success)) { %>

        <div class="message success-message">
            Patient updated successfully.
        </div>

    <% } %>


    <% if ("deleted".equals(success)) { %>

        <div class="message success-message">
            Patient deleted successfully.
        </div>

    <% } %>


    <% if ("update".equals(error)) { %>

        <div class="message error-message">
            Patient update failed. Please try again.
        </div>

    <% } %>


    <% if ("delete".equals(error)) { %>

        <div class="message error-message">
            Patient deletion failed. Please try again.
        </div>

    <% } %>


    <!-- =========================
         TABLE CARD
    ========================= -->

    <div class="table-card">


        <div class="table-header">

            <div>

                <h2>
                    Patient Directory
                </h2>

                <p>
                    Registered patient information
                </p>

            </div>

        </div>


        <% if (patients != null && !patients.isEmpty()) { %>


            <div class="table-wrapper">

                <table>

                    <thead>

                        <tr>

                            <th>ID</th>

                            <th>Patient</th>

                            <th>Email</th>

                            <th>Phone</th>

                            <th>Date of Birth</th>

                            <th>Gender</th>

                            <th>Blood</th>

                            <th>Address</th>

                            <th>Actions</th>

                        </tr>

                    </thead>


                    <tbody>


                    <% for (PatientDTO patient : patients) { %>


                        <%

                            String name =
                                    patient.getFullName();

                            String firstLetter =
                                    (name != null &&
                                     !name.trim().isEmpty())

                                    ? name.trim()
                                        .substring(0, 1)
                                        .toUpperCase()

                                    : "P";

                        %>


                        <tr>


                            <!-- ID -->

                            <td class="patient-id">

                                #<%= patient.getPatientId() %>

                            </td>


                            <!-- PATIENT -->

                            <td>

                                <div class="patient-name">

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

                            <td class="email">

                                <%= patient.getEmail() != null
                                        ? patient.getEmail()
                                        : "-" %>

                            </td>


                            <!-- PHONE -->

                            <td>

                                <%= patient.getPhone() != null
                                        ? patient.getPhone()
                                        : "-" %>

                            </td>


                            <!-- DOB -->

                            <td>

                                <%= patient.getDateOfBirth() != null
                                        ? patient.getDateOfBirth()
                                        : "-" %>

                            </td>


                            <!-- GENDER -->

                            <td class="gender">

                                <%= patient.getGender() != null
                                        ? patient.getGender()
                                        : "-" %>

                            </td>


                            <!-- BLOOD -->

                            <td>

                                <% if (patient.getBloodGroup() != null &&
                                       !patient.getBloodGroup()
                                               .trim()
                                               .isEmpty()) { %>

                                    <span class="blood">

                                        <%= patient.getBloodGroup() %>

                                    </span>

                                <% } else { %>

                                    -

                                <% } %>

                            </td>


                            <!-- ADDRESS -->

                            <td class="address"
                                title="<%= patient.getAddress() != null
                                        ? patient.getAddress()
                                        : "" %>">

                                <%= patient.getAddress() != null
                                        ? patient.getAddress()
                                        : "-" %>

                            </td>


                            <!-- ACTIONS -->

                            <td>

                                <div class="actions">


                                    <!-- UPDATE -->

                                    <button
                                        type="button"
                                        class="action-btn update-btn"
                                        onclick="openUpdateModal(
                                            '<%= patient.getPatientId() %>',
                                            '<%= patient.getUserId() %>',
                                            '<%= patient.getFullName() != null ? patient.getFullName().replace("'", "&#39;") : "" %>',
                                            '<%= patient.getEmail() != null ? patient.getEmail().replace("'", "&#39;") : "" %>',
                                            '<%= patient.getPhone() != null ? patient.getPhone().replace("'", "&#39;") : "" %>',
                                            '<%= patient.getDateOfBirth() != null ? patient.getDateOfBirth() : "" %>',
                                            '<%= patient.getGender() != null ? patient.getGender() : "" %>',
                                            '<%= patient.getBloodGroup() != null ? patient.getBloodGroup() : "" %>',
                                            '<%= patient.getAddress() != null ? patient.getAddress().replace("'", "&#39;") : "" %>'
                                        )">

                                        ✏️ Update

                                    </button>


                                    <!-- DELETE -->

                                    <button
                                        type="button"
                                        class="action-btn delete-btn"
                                        onclick="openDeleteModal(
                                            '<%= patient.getPatientId() %>',
                                            '<%= patient.getFullName() != null ? patient.getFullName().replace("'", "&#39;") : "this patient" %>'
                                        )">

                                        🗑️ Delete

                                    </button>


                                </div>

                            </td>


                        </tr>


                    <% } %>


                    </tbody>

                </table>

            </div>


        <% } else { %>


            <!-- EMPTY -->

            <div class="empty">

                <div class="empty-icon">
                    👤
                </div>

                <h3>
                    No Patients Found
                </h3>

                <p>
                    There are currently no registered patients.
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


<!-- =====================================================
     UPDATE MODAL
===================================================== -->

<div id="updateModal"
     class="modal">


    <div class="modal-content">


        <div class="modal-header">

            <h2>
                Update Patient
            </h2>

            <button
                type="button"
                class="close-btn"
                onclick="closeUpdateModal()">

                ×

            </button>

        </div>


        <form
            class="form"
            method="post"
            action="<%= request.getContextPath() %>/admin/patients">


            <input
                type="hidden"
                name="action"
                value="update">


            <input
                type="hidden"
                id="updatePatientId"
                name="patientId">


            <input
                type="hidden"
                id="updateUserId"
                name="userId">


            <div class="form-grid">


                <!-- FULL NAME -->

                <div class="form-group">

                    <label>
                        Full Name
                    </label>

                    <input
                        type="text"
                        id="updateFullName"
                        name="fullName"
                        required>

                </div>


                <!-- EMAIL -->

                <div class="form-group">

                    <label>
                        Email
                    </label>

                    <input
                        type="email"
                        id="updateEmail"
                        name="email"
                        required>

                </div>


                <!-- PHONE -->

                <div class="form-group">

                    <label>
                        Phone
                    </label>

                    <input
                        type="text"
                        id="updatePhone"
                        name="phone"
                        required>

                </div>


                <!-- DATE OF BIRTH -->

                <div class="form-group">

                    <label>
                        Date of Birth
                    </label>

                    <input
                        type="date"
                        id="updateDateOfBirth"
                        name="dateOfBirth">

                </div>


                <!-- GENDER -->

                <div class="form-group">

                    <label>
                        Gender
                    </label>

                    <select
                        id="updateGender"
                        name="gender">

                        <option value="">
                            Select Gender
                        </option>

                        <option value="Male">
                            Male
                        </option>

                        <option value="Female">
                            Female
                        </option>

                        <option value="Other">
                            Other
                        </option>

                    </select>

                </div>


                <!-- BLOOD GROUP -->

                <div class="form-group">

                    <label>
                        Blood Group
                    </label>

                    <select
                        id="updateBloodGroup"
                        name="bloodGroup">

                        <option value="">
                            Select Blood Group
                        </option>

                        <option value="A+">A+</option>
                        <option value="A-">A-</option>
                        <option value="B+">B+</option>
                        <option value="B-">B-</option>
                        <option value="AB+">AB+</option>
                        <option value="AB-">AB-</option>
                        <option value="O+">O+</option>
                        <option value="O-">O-</option>

                    </select>

                </div>


                <!-- ADDRESS -->

                <div class="form-group full">

                    <label>
                        Address
                    </label>

                    <textarea
                        id="updateAddress"
                        name="address"
                        placeholder="Enter patient address"></textarea>

                </div>


            </div>


            <div class="modal-footer">

                <button
                    type="button"
                    class="cancel-btn"
                    onclick="closeUpdateModal()">

                    Cancel

                </button>


                <button
                    type="submit"
                    class="save-btn">

                    Save Changes

                </button>

            </div>


        </form>

    </div>

</div>


<!-- =====================================================
     DELETE MODAL
===================================================== -->

<div id="deleteModal"
     class="modal">


    <div class="delete-modal-content">


        <div class="delete-icon">
            🗑
        </div>


        <h2>
            Delete Patient?
        </h2>


        <p>

            Are you sure you want to delete
            <strong id="deletePatientName"></strong>?

            <br>

            This action cannot be undone.

        </p>


        <form
            method="post"
            action="<%= request.getContextPath() %>/admin/patients">


            <input
                type="hidden"
                name="action"
                value="delete">


            <input
                type="hidden"
                id="deletePatientId"
                name="patientId">


            <div class="delete-actions">


                <button
                    type="button"
                    class="cancel-btn"
                    onclick="closeDeleteModal()">

                    Cancel

                </button>


                <button
                    type="submit"
                    class="delete-confirm">

                    Yes, Delete

                </button>


            </div>


        </form>


    </div>

</div>


<!-- =========================
     JAVASCRIPT
========================= -->

<script>


    // =====================================================
    // UPDATE MODAL
    // =====================================================

    function openUpdateModal(
        patientId,
        userId,
        fullName,
        email,
        phone,
        dateOfBirth,
        gender,
        bloodGroup,
        address
    ) {


        document.getElementById(
            "updatePatientId"
        ).value = patientId;


        document.getElementById(
            "updateUserId"
        ).value = userId;


        document.getElementById(
            "updateFullName"
        ).value = fullName;


        document.getElementById(
            "updateEmail"
        ).value = email;


        document.getElementById(
            "updatePhone"
        ).value = phone;


        document.getElementById(
            "updateDateOfBirth"
        ).value = dateOfBirth;


        document.getElementById(
            "updateGender"
        ).value = gender;


        document.getElementById(
            "updateBloodGroup"
        ).value = bloodGroup;


        document.getElementById(
            "updateAddress"
        ).value = address;


        document.getElementById(
            "updateModal"
        ).style.display = "flex";

    }


    function closeUpdateModal() {

        document.getElementById(
            "updateModal"
        ).style.display = "none";

    }


    // =====================================================
    // DELETE MODAL
    // =====================================================

    function openDeleteModal(
        patientId,
        patientName
    ) {

        document.getElementById(
            "deletePatientId"
        ).value = patientId;


        document.getElementById(
            "deletePatientName"
        ).textContent = patientName;


        document.getElementById(
            "deleteModal"
        ).style.display = "flex";

    }


    function closeDeleteModal() {

        document.getElementById(
            "deleteModal"
        ).style.display = "none";

    }


    // =====================================================
    // CLOSE MODAL WHEN CLICKING OUTSIDE
    // =====================================================

    window.onclick = function(event) {

        const updateModal =
            document.getElementById("updateModal");

        const deleteModal =
            document.getElementById("deleteModal");


        if (event.target === updateModal) {

            closeUpdateModal();

        }


        if (event.target === deleteModal) {

            closeDeleteModal();

        }

    };


</script>


<!-- =========================
     FOOTER
========================= -->

<footer class="footer">

    © 2026 CareBridge · Healthcare Administration

</footer>


</body>

</html>