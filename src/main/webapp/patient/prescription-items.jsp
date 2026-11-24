
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ page import="java.util.List" %>
<%@ page import="com.carebridge.dto.PrescriptionDTO" %>
<%@ page import="com.carebridge.dto.PrescriptionItemDTO" %>

<%
    PrescriptionDTO prescription =
        (PrescriptionDTO) request.getAttribute("prescription");

    List<PrescriptionItemDTO> items =
        (List<PrescriptionItemDTO>) request.getAttribute("items");
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>CareBridge - Prescription Medicines</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background: #f3f7fb;
            color: #26374a;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* HEADER */
        header {
            background: linear-gradient(135deg, #123e65, #176da0);
            color: white;
            padding: 22px 6%;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.12);
        }

        header h1 {
            font-size: 27px;
            margin-bottom: 18px;
        }

        nav {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
        }

        nav a {
            color: white;
            text-decoration: none;
            padding: 9px 14px;
            border-radius: 7px;
            font-size: 14px;
            transition: 0.25s;
        }

        nav a:hover {
            background: rgba(255, 255, 255, 0.18);
        }

        /* MAIN CONTENT */
        main {
            width: 92%;
            max-width: 1150px;
            margin: 38px auto;
            flex: 1;
        }

        section {
            width: 100%;
        }

        .page-heading {
            margin-bottom: 28px;
        }

        .page-heading h2 {
            color: #153e66;
            font-size: 30px;
            margin-bottom: 8px;
        }

        .page-heading p {
            color: #718096;
            font-size: 15px;
        }

        .heading-line {
            width: 65px;
            height: 4px;
            background: #19a7a1;
            border-radius: 5px;
            margin-top: 15px;
        }

        /* PRESCRIPTION INFORMATION */
        .info-card {
            background: white;
            border: 1px solid #e2eaf2;
            border-radius: 15px;
            padding: 26px;
            margin-bottom: 32px;
            box-shadow: 0 5px 20px rgba(31, 60, 90, 0.05);
        }

        .section-heading {
            display: flex;
            align-items: center;
            gap: 12px;
            color: #153e66;
            font-size: 22px;
            margin-bottom: 22px;
        }

        .heading-icon {
            width: 42px;
            height: 42px;
            background: #e3f4f4;
            color: #087f8c;
            border-radius: 11px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 16px;
        }

        .info-item {
            padding: 17px;
            background: #f7faff;
            border: 1px solid #edf1f7;
            border-radius: 10px;
            min-width: 0;
        }

        .info-item.full-width {
            grid-column: 1 / -1;
        }

        .info-label {
            display: block;
            color: #75859a;
            font-size: 13px;
            margin-bottom: 8px;
        }

        .info-value {
            display: block;
            color: #253e59;
            font-size: 16px;
            font-weight: 600;
            overflow-wrap: anywhere;
        }

        /* MEDICINE SECTION */
        .medicines-section {
            margin-bottom: 32px;
        }

        .medicine-count {
            margin-left: auto;
            background: #e4f5f1;
            color: #117965;
            padding: 7px 13px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 700;
            white-space: nowrap;
        }

        /* MEDICINE TABLE */
        .table-card {
            background: white;
            border: 1px solid #e2eaf2;
            border-radius: 14px;
            overflow: hidden;
            box-shadow: 0 5px 20px rgba(31, 60, 90, 0.05);
        }

        .table-wrapper {
            width: 100%;
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 760px;
        }

        thead {
            background: #eaf3fa;
        }

        th {
            color: #234d70;
            text-align: left;
            padding: 17px 15px;
            font-size: 13px;
            font-weight: 700;
            white-space: nowrap;
        }

        td {
            padding: 17px 15px;
            border-bottom: 1px solid #edf1f5;
            font-size: 14px;
            line-height: 1.6;
            vertical-align: top;
            overflow-wrap: anywhere;
        }

        tbody tr {
            transition: background 0.2s;
        }

        tbody tr:hover {
            background: #f5faff;
        }

        tbody tr:last-child td {
            border-bottom: none;
        }

        .number-badge {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 29px;
            height: 29px;
            border-radius: 8px;
            background: #e3f2fd;
            color: #1769aa;
            font-weight: 700;
        }

        .medicine-name {
            color: #173f67;
            font-weight: 700;
        }

        .detail-badge {
            display: inline-block;
            padding: 5px 9px;
            background: #f0f5fa;
            color: #38546e;
            border-radius: 6px;
            font-size: 12px;
        }

        /* EMPTY STATE */
        .empty-state {
            background: white;
            border: 1px dashed #cbd8e6;
            border-radius: 14px;
            text-align: center;
            padding: 48px 20px;
        }

        .empty-icon {
            font-size: 42px;
            margin-bottom: 15px;
        }

        .empty-state h3 {
            color: #234b6d;
            font-size: 21px;
            margin-bottom: 10px;
        }

        .empty-state p {
            color: #718096;
            line-height: 1.7;
        }

        /* BACK BUTTON */
        .back-container {
            margin-top: 25px;
            margin-bottom: 15px;
        }

        .back-button {
            display: inline-flex;
            align-items: center;
            gap: 9px;
            padding: 12px 20px;
            background: #176da0;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            transition: 0.25s;
        }

        .back-button:hover {
            background: #104e76;
            transform: translateY(-2px);
            box-shadow: 0 5px 12px rgba(23, 109, 160, 0.2);
        }

        /* FOOTER */
        footer {
            background: #12324e;
            color: #d4e3ef;
            text-align: center;
            padding: 21px;
            font-size: 13px;
            margin-top: auto;
        }

        /* RESPONSIVE */
        @media (max-width: 700px) {
            header {
                padding: 20px 5%;
            }

            header h1 {
                font-size: 23px;
            }

            nav {
                gap: 5px;
            }

            nav a {
                padding: 8px 9px;
                font-size: 13px;
            }

            main {
                width: 94%;
                margin: 25px auto;
            }

            .page-heading h2 {
                font-size: 25px;
            }

            .info-card {
                padding: 19px;
            }

            .info-grid {
                grid-template-columns: 1fr;
            }

            .info-item.full-width {
                grid-column: auto;
            }

            .section-heading {
                font-size: 19px;
            }

            .medicine-count {
                font-size: 12px;
            }
        }

        @media (max-width: 380px) {
            .section-heading {
                flex-wrap: wrap;
            }

            .medicine-count {
                margin-left: 0;
            }
        }
    </style>
</head>

<body>

<header>
    <h1>CareBridge - Patient Portal</h1>

    <nav>
        <a href="<%= request.getContextPath() %>/patient/dashboard.html">
            Dashboard
        </a>

        <a href="<%= request.getContextPath() %>/patient/appointments">
            My Appointments
        </a>

        <a href="<%= request.getContextPath() %>/patient/prescriptions">
            My Prescriptions
        </a>

        <a href="<%= request.getContextPath() %>/logout">
            Logout
        </a>
    </nav>
</header>

<main>
<section>

    <div class="page-heading">
        <h2>Prescription Details</h2>
        <p>View your prescription information and prescribed medicines.</p>
        <div class="heading-line"></div>
    </div>

    <% if (prescription != null) { %>

    <!-- PRESCRIPTION INFORMATION -->

    <div class="info-card">

        <h3 class="section-heading">
            <span class="heading-icon">&#128203;</span>
            Prescription Information
        </h3>

        <div class="info-grid">

            <div class="info-item">
                <span class="info-label">Prescription ID</span>
                <span class="info-value">
                    #<%= prescription.getPrescriptionId() %>
                </span>
            </div>

            <div class="info-item">
                <span class="info-label">Consultation ID</span>
                <span class="info-value">
                    <%= prescription.getConsultationId() %>
                </span>
            </div>

            <div class="info-item">
                <span class="info-label">Doctor ID</span>
                <span class="info-value">
                    <%= prescription.getDoctorId() %>
                </span>
            </div>

            <div class="info-item">
                <span class="info-label">Prescription Date</span>
                <span class="info-value">
                    <%= prescription.getPrescriptionDate() %>
                </span>
            </div>

            <div class="info-item full-width">
                <span class="info-label">Doctor's Notes</span>
                <span class="info-value">
                    <%= prescription.getNotes() != null
                        && !prescription.getNotes().trim().isEmpty()
                        ? prescription.getNotes()
                        : "No notes available" %>
                </span>
            </div>

        </div>
    </div>

    <% } else { %>

        <div class="empty-state">
            <div class="empty-icon">&#9888;</div>
            <h3>Prescription Not Found</h3>
            <p>Prescription information could not be loaded.</p>
        </div>

    <% } %>

    <!-- MEDICINES -->

    <div class="medicines-section">

        <h3 class="section-heading">
            <span class="heading-icon">&#128138;</span>
            Prescribed Medicines

            <% if (items != null && !items.isEmpty()) { %>
                <span class="medicine-count">
                    <%= items.size() %>
                    <%= items.size() == 1 ? "Medicine" : "Medicines" %>
                </span>
            <% } %>
        </h3>

        <% if (items == null || items.isEmpty()) { %>

            <div class="empty-state">
                <div class="empty-icon">&#128138;</div>
                <h3>No Medicines Found</h3>
                <p>
                    There are no medicine items available for this prescription.
                </p>
            </div>

        <% } else { %>

            <div class="table-card">
                <div class="table-wrapper">

                    <table>
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Medicine Name</th>
                                <th>Dosage</th>
                                <th>Frequency</th>
                                <th>Duration</th>
                                <th>Instructions</th>
                            </tr>
                        </thead>

                        <tbody>
                            <%
                                int count = 1;

                                for (PrescriptionItemDTO item : items) {
                            %>

                            <tr>
                                <td>
                                    <span class="number-badge">
                                        <%= count++ %>
                                    </span>
                                </td>

                                <td>
                                    <span class="medicine-name">
                                        <%= item.getMedicineName() != null
                                            ? item.getMedicineName()
                                            : "-" %>
                                    </span>
                                </td>

                                <td>
                                    <span class="detail-badge">
                                        <%= item.getDosage() != null
                                            ? item.getDosage()
                                            : "-" %>
                                    </span>
                                </td>

                                <td>
                                    <%= item.getFrequency() != null
                                        ? item.getFrequency()
                                        : "-" %>
                                </td>

                                <td>
                                    <%= item.getDuration() != null
                                        ? item.getDuration()
                                        : "-" %>
                                </td>

                                <td>
                                    <%= item.getInstructions() != null
                                        ? item.getInstructions()
                                        : "-" %>
                                </td>
                            </tr>

                            <% } %>
                        </tbody>
                    </table>

                </div>
            </div>

        <% } %>

    </div>

    <!-- BACK BUTTON -->

    <div class="back-container">
        <a class="back-button"
           href="<%= request.getContextPath() %>/patient/prescriptions">
            &#8592; Back to My Prescriptions
        </a>
    </div>

</section>
</main>

<footer>
    <p>&copy; 2026 CareBridge. All rights reserved.</p>
</footer>

</body>
</html>