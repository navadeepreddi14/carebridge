<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.carebridge.dto.PatientDTO" %>

<%
    PatientDTO patient =
            (PatientDTO) request.getAttribute("patient");

    String success =
            request.getParameter("success");

    String error =
            request.getParameter("error");
%>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>My Profile - CareBridge</title>

    <style>

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f4f7fb;
            min-height: 100vh;
        }

        .navbar {
            height: 70px;
            background: #0b1f33;
            color: white;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 50px;
        }

        .logo {
            font-size: 25px;
            font-weight: bold;
            color: #25c4b8;
        }

        .nav-right {
            display: flex;
            align-items: center;
            gap: 25px;
        }

        .nav-right a {
            color: white;
            text-decoration: none;
            font-size: 15px;
        }

        .logout {
            background: #ef4444;
            padding: 10px 18px;
            border-radius: 7px;
        }

        .container {
            width: 90%;
            max-width: 1100px;
            margin: 40px auto;
        }

        .heading {
            margin-bottom: 25px;
        }

        .heading h1 {
            color: #102a43;
            font-size: 30px;
            margin-bottom: 7px;
        }

        .heading p {
            color: #6b7280;
        }

        .profile-card {
            background: white;
            border-radius: 18px;
            padding: 35px;
            box-shadow: 0 10px 35px rgba(0,0,0,0.08);
        }

        .profile-top {
            display: flex;
            align-items: center;
            gap: 20px;
            padding-bottom: 25px;
            margin-bottom: 30px;
            border-bottom: 1px solid #e5e7eb;
        }

        .avatar {
            width: 75px;
            height: 75px;
            border-radius: 50%;
            background: #dff8f5;
            color: #0f766e;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 30px;
            font-weight: bold;
        }

        .profile-top h2 {
            color: #102a43;
            margin-bottom: 5px;
        }

        .profile-top p {
            color: #6b7280;
        }

        .message {
            padding: 14px 18px;
            border-radius: 8px;
            margin-bottom: 25px;
            font-size: 15px;
        }

        .success {
            background: #dcfce7;
            color: #166534;
            border: 1px solid #86efac;
        }

        .error {
            background: #fee2e2;
            color: #991b1b;
            border: 1px solid #fca5a5;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 22px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-group.full {
            grid-column: 1 / -1;
        }

        label {
            font-weight: bold;
            color: #374151;
            margin-bottom: 8px;
            font-size: 14px;
        }

        input,
        select,
        textarea {
            width: 100%;
            padding: 13px 14px;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            outline: none;
            font-size: 15px;
            background: white;
        }

        input:focus,
        select:focus,
        textarea:focus {
            border-color: #14b8a6;
            box-shadow: 0 0 0 3px rgba(20,184,166,0.12);
        }

        textarea {
            resize: vertical;
            min-height: 100px;
        }

        .actions {
            margin-top: 30px;
            display: flex;
            justify-content: flex-end;
            gap: 12px;
        }

        .btn {
            border: none;
            padding: 13px 25px;
            border-radius: 8px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
        }

        .btn-primary {
            background: #0f766e;
            color: white;
        }

        .btn-primary:hover {
            background: #115e59;
        }

        .btn-secondary {
            background: #e5e7eb;
            color: #374151;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
        }

        @media (max-width: 700px) {

            .navbar {
                padding: 0 20px;
            }

            .nav-right a:not(.logout) {
                display: none;
            }

            .container {
                width: 94%;
                margin: 25px auto;
            }

            .profile-card {
                padding: 22px;
            }

            .form-grid {
                grid-template-columns: 1fr;
            }

            .form-group.full {
                grid-column: auto;
            }

            .actions {
                flex-direction: column;
            }

            .btn {
                width: 100%;
            }
        }

    </style>

</head>

<body>

    <div class="navbar">

        <div class="logo">
            CareBridge
        </div>

        <div class="nav-right">

            <a href="<%= request.getContextPath() %>/patient/dashboard.html">
                Dashboard
            </a>

            <a href="<%= request.getContextPath() %>/patient/doctors">
                Doctors
            </a>

            <a class="logout"
               href="<%= request.getContextPath() %>/logout">
                Logout
            </a>

        </div>

    </div>


    <div class="container">

        <div class="heading">

            <h1>My Profile</h1>

            <p>
                View and update your personal information
            </p>

        </div>


        <div class="profile-card">


            <div class="profile-top">

                <div class="avatar">

                    <%
                        String name =
                                patient.getFullName();

                        String firstLetter =
                                name != null &&
                                !name.trim().isEmpty()
                                ? name.trim()
                                    .substring(0, 1)
                                    .toUpperCase()
                                : "P";
                    %>

                    <%= firstLetter %>

                </div>

                <div>

                    <h2>
                        <%= patient.getFullName() %>
                    </h2>

                    <p>
                        Patient ID:
                        <strong>
                            <%= patient.getPatientId() %>
                        </strong>
                    </p>

                </div>

            </div>


            <% if ("true".equals(success)) { %>

                <div class="message success">
                    Profile updated successfully.
                </div>

            <% } %>


            <% if ("true".equals(error)) { %>

                <div class="message error">
                    Profile update failed. Please check your details and try again.
                </div>

            <% } %>


            <form method="post"
                  action="<%= request.getContextPath() %>/patient/profile">


                <div class="form-grid">


                    <div class="form-group">

                        <label>Full Name</label>

                        <input
                            type="text"
                            name="fullName"
                            value="<%= patient.getFullName() %>"
                            required>

                    </div>


                    <div class="form-group">

                        <label>Email</label>

                        <input
                            type="email"
                            name="email"
                            value="<%= patient.getEmail() %>"
                            required>

                    </div>


                    <div class="form-group">

                        <label>Phone</label>

                        <input
                            type="text"
                            name="phone"
                            value="<%= patient.getPhone() %>"
                            required>

                    </div>


                    <div class="form-group">

                        <label>Date of Birth</label>

                        <input
                            type="date"
                            name="dateOfBirth"
                            value="<%= patient.getDateOfBirth() != null
                                    ? patient.getDateOfBirth()
                                    : "" %>">

                    </div>


                    <div class="form-group">

                        <label>Gender</label>

                        <select name="gender">

                            <option value="">
                                Select Gender
                            </option>

                            <option value="Male"
                                <%= "Male".equals(patient.getGender())
                                    ? "selected" : "" %>>
                                Male
                            </option>

                            <option value="Female"
                                <%= "Female".equals(patient.getGender())
                                    ? "selected" : "" %>>
                                Female
                            </option>

                            <option value="Other"
                                <%= "Other".equals(patient.getGender())
                                    ? "selected" : "" %>>
                                Other
                            </option>

                        </select>

                    </div>


                    <div class="form-group">

                        <label>Blood Group</label>

                        <select name="bloodGroup">

                            <option value="">
                                Select Blood Group
                            </option>

                            <option value="A+"
                                <%= "A+".equals(patient.getBloodGroup())
                                    ? "selected" : "" %>>
                                A+
                            </option>

                            <option value="A-"
                                <%= "A-".equals(patient.getBloodGroup())
                                    ? "selected" : "" %>>
                                A-
                            </option>

                            <option value="B+"
                                <%= "B+".equals(patient.getBloodGroup())
                                    ? "selected" : "" %>>
                                B+
                            </option>

                            <option value="B-"
                                <%= "B-".equals(patient.getBloodGroup())
                                    ? "selected" : "" %>>
                                B-
                            </option>

                            <option value="AB+"
                                <%= "AB+".equals(patient.getBloodGroup())
                                    ? "selected" : "" %>>
                                AB+
                            </option>

                            <option value="AB-"
                                <%= "AB-".equals(patient.getBloodGroup())
                                    ? "selected" : "" %>>
                                AB-
                            </option>

                            <option value="O+"
                                <%= "O+".equals(patient.getBloodGroup())
                                    ? "selected" : "" %>>
                                O+
                            </option>

                            <option value="O-"
                                <%= "O-".equals(patient.getBloodGroup())
                                    ? "selected" : "" %>>
                                O-
                            </option>

                        </select>

                    </div>


                    <div class="form-group full">

                        <label>Address</label>

                        <textarea
                            name="address"
                            placeholder="Enter your address"><%= patient.getAddress() != null
                                    ? patient.getAddress()
                                    : "" %></textarea>

                    </div>


                </div>


                <div class="actions">

                    <a
                        href="<%= request.getContextPath() %>/patient/dashboard.html"
                        class="btn btn-secondary">
                        Back to Dashboard
                    </a>

                    <button
                        type="submit"
                        class="btn btn-primary">
                        Update Profile
                    </button>

                </div>


            </form>

        </div>

    </div>

</body>

</html>