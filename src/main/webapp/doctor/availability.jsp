
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.List,java.time.LocalDate,com.carebridge.dto.AvailabilityDTO" %>


<%
    Integer doctorId = (Integer) session.getAttribute("doctorId");

    if (doctorId == null ||
        !"DOCTOR".equalsIgnoreCase((String) session.getAttribute("role"))) {
        response.sendRedirect(request.getContextPath() + "/login.html");
        return;
    }

    @SuppressWarnings("unchecked")
    List<AvailabilityDTO> availabilities =
        (List<AvailabilityDTO>) request.getAttribute("availabilities");

    String result = request.getParameter("result");
    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Manage Availability | CareBridge</title>

<style>
:root {
    --primary: #087f8c;
    --primary-dark: #066773;
    --background: #f3f7fb;
    --text: #183044;
    --muted: #718096;
    --border: #e2eaf0;
    --white: #ffffff;
    --green: #168451;
    --red: #c03945;
    --shadow: 0 12px 35px rgba(26, 55, 77, .07);
}

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: "Segoe UI", Arial, sans-serif;
    background: var(--background);
    color: var(--text);
}

header {
    background: var(--white);
    border-bottom: 1px solid var(--border);
    padding: 17px 5%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 16px;
}

.brand {
    font-size: 23px;
    font-weight: 800;
    color: var(--primary);
    text-decoration: none;
}

.header-right {
    display: flex;
    align-items: center;
    gap: 18px;
    color: var(--muted);
    font-size: 14px;
}

.header-right a {
    text-decoration: none;
    color: var(--primary);
    font-weight: 700;
}

.container {
    width: min(1200px, 92%);
    margin: 32px auto;
}

.back-link {
    color: var(--primary);
    text-decoration: none;
    font-size: 14px;
    font-weight: 700;
}

.hero {
    margin: 22px 0;
    padding: 30px;
    border-radius: 20px;
    background: linear-gradient(120deg, #087f8c, #20a5a0);
    color: white;
    position: relative;
    overflow: hidden;
}

.hero::after {
    content: "";
    position: absolute;
    width: 200px;
    height: 200px;
    right: -60px;
    top: -95px;
    border: 35px solid rgba(255,255,255,.12);
    border-radius: 50%;
}

.hero h1 {
    margin: 0 0 10px;
    font-size: clamp(25px, 4vw, 34px);
}

.hero p {
    margin: 0;
    max-width: 650px;
    line-height: 1.7;
    color: #e5ffff;
}

.grid {
    display: grid;
    grid-template-columns: 340px minmax(0, 1fr);
    gap: 22px;
    align-items: start;
}

.card {
    background: var(--white);
    border: 1px solid var(--border);
    border-radius: 17px;
    padding: 23px;
    box-shadow: var(--shadow);
}

.card h2 {
    margin: 0 0 7px;
    font-size: 20px;
}

.subtitle {
    color: var(--muted);
    font-size: 13px;
    line-height: 1.6;
    margin: 0 0 22px;
}

.field {
    margin-bottom: 16px;
}

label {
    display: block;
    margin-bottom: 7px;
    font-size: 13px;
    font-weight: 700;
}

input, select, textarea {
    width: 100%;
    padding: 12px 13px;
    border: 1px solid #d8e2eb;
    border-radius: 9px;
    background: #fff;
    font: inherit;
    font-size: 14px;
    color: var(--text);
    outline: none;
    transition: border-color .2s, box-shadow .2s;
}

input:focus, select:focus, textarea:focus {
    border-color: var(--primary);
    box-shadow: 0 0 0 3px rgba(8,127,140,.10);
}

textarea {
    min-height: 78px;
    resize: vertical;
}

.btn {
    border: 0;
    border-radius: 9px;
    padding: 12px 15px;
    cursor: pointer;
    font-size: 13px;
    font-weight: 750;
    text-decoration: none;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 7px;
    transition: transform .18s, background .18s;
}

.btn:hover {
    transform: translateY(-1px);
}

.btn-primary {
    background: var(--primary);
    color: white;
}

.btn-primary:hover {
    background: var(--primary-dark);
}

.btn-light {
    background: #edf5f7;
    color: var(--primary-dark);
}

.btn-danger {
    background: #fff0f0;
    color: var(--red);
}

.btn-block {
    width: 100%;
}

.notice {
    padding: 13px 15px;
    border-radius: 10px;
    margin-bottom: 20px;
    font-size: 14px;
}

.notice-success {
    background: #e8f7ee;
    color: #146b42;
}

.notice-error {
    background: #fff0f0;
    color: #a52b37;
}

.list-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 12px;
    margin-bottom: 20px;
}

.count {
    padding: 7px 11px;
    background: #e7f5f6;
    color: var(--primary-dark);
    border-radius: 20px;
    font-size: 12px;
    font-weight: 800;
}

.table-wrap {
    overflow-x: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
    min-width: 690px;
}

th {
    text-align: left;
    font-size: 11px;
    letter-spacing: .5px;
    text-transform: uppercase;
    color: var(--muted);
    background: #f7fafc;
    padding: 14px 12px;
}

td {
    padding: 16px 12px;
    border-bottom: 1px solid #edf1f5;
    font-size: 13px;
    vertical-align: middle;
}

tbody tr:hover {
    background: #fbfdfe;
}

.date-main {
    font-weight: 750;
    white-space: nowrap;
}

.time {
    white-space: nowrap;
    color: #516579;
}

.status {
    display: inline-block;
    padding: 6px 9px;
    border-radius: 20px;
    font-size: 10px;
    font-weight: 800;
    white-space: nowrap;
}

.status-AVAILABLE {
    background: #e6f7ee;
    color: #137849;
}

.status-UNAVAILABLE {
    background: #fff0e5;
    color: #a64b13;
}

.status-LEAVE {
    background: #f0eaff;
    color: #7043b5;
}

.actions {
    display: flex;
    gap: 7px;
    flex-wrap: wrap;
}

.actions .btn {
    padding: 8px 10px;
    font-size: 12px;
}

.empty {
    text-align: center;
    padding: 45px 15px;
    color: var(--muted);
}

.empty-icon {
    font-size: 35px;
    margin-bottom: 10px;
}

.empty h3 {
    color: var(--text);
    margin: 8px 0;
}

.small-note {
    margin-top: 16px;
    font-size: 12px;
    line-height: 1.6;
    color: var(--muted);
}

dialog {
    width: min(480px, 92%);
    border: 0;
    border-radius: 17px;
    padding: 25px;
    box-shadow: 0 20px 70px rgba(0,0,0,.2);
}

dialog::backdrop {
    background: rgba(16, 35, 50, .55);
    backdrop-filter: blur(3px);
}

.modal-actions {
    display: flex;
    gap: 10px;
    margin-top: 20px;
}

.modal-actions .btn {
    flex: 1;
}

@media (max-width: 900px) {
    .grid {
        grid-template-columns: 1fr;
    }
}

@media (max-width: 550px) {
    header {
        padding: 15px 4%;
    }

    .header-right {
        gap: 9px;
        font-size: 12px;
    }

    .brand {
        font-size: 19px;
    }

    .container {
        width: 94%;
        margin: 20px auto;
    }

    .hero {
        padding: 23px;
    }

    .card {
        padding: 17px;
    }
}

@media (prefers-reduced-motion: reduce) {
    *, *::before, *::after {
        transition: none !important;
    }
}
</style>
</head>

<body>

<header>
    <a class="brand"
       href="<%= request.getContextPath() %>/doctor/appointments">
        CareBridge
    </a>

    <div class="header-right">
        <span>Doctor Portal</span>
        <a href="<%= request.getContextPath() %>/doctor/appointments">
            Appointments
        </a>
        <a href="<%= request.getContextPath() %>/logout">
            Logout
        </a>
    </div>
</header>

<main class="container">

    <a class="back-link"
       href="<%= request.getContextPath() %>/doctor/appointments">
        ← Back to Appointments
    </a>

    <section class="hero">
        <h1>Manage Your Availability</h1>
        <p>
            Set your consultation schedule, manage future time slots,
            and help patients find available appointment times.
        </p>
    </section>

    <% if ("success".equals(result)) { %>
        <div class="notice notice-success">
            Your availability change was processed successfully.
        </div>
    <% } else if ("error".equals(result) || "true".equals(error)) { %>
        <div class="notice notice-error">
            The operation could not be completed. The slot may be in the
            past or linked to an appointment. Please refresh and try again.
        </div>
    <% } else if ("action".equals(error)) { %>
        <div class="notice notice-error">
            Invalid availability action.
        </div>
    <% } %>

    <div class="grid">

        <!-- ADD AVAILABILITY -->
        <section class="card">
            <h2>＋ Add Availability</h2>
            <p class="subtitle">
                Add a date and time range for your consultations.
            </p>

            <form method="post"
                  action="<%= request.getContextPath() %>/doctor/availability">

                <input type="hidden" name="action" value="add">

                <div class="field">
                    <label for="availableDate">Available Date *</label>
                    <input type="date"
                           id="availableDate"
                           name="availableDate"
                           min="<%= LocalDate.now() %>"
                           required>
                </div>

                <div class="field">
                    <label for="startTime">Start Time *</label>
                    <input type="time"
                           id="startTime"
                           name="startTime"
                           required>
                </div>

                <div class="field">
                    <label for="endTime">End Time *</label>
                    <input type="time"
                           id="endTime"
                           name="endTime"
                           required>
                </div>

                <div class="field">
                    <label for="status">Status *</label>
                    <select id="status" name="status" required>
                        <option value="AVAILABLE">Available</option>
                        <option value="UNAVAILABLE">Unavailable</option>
                        <option value="LEAVE">Leave</option>
                    </select>
                </div>

                <div class="field">
                    <label for="reason">Reason (Optional)</label>
                    <textarea id="reason"
                              name="reason"
                              maxlength="255"
                              placeholder="Add a note if needed"></textarea>
                </div>

                <button type="submit" class="btn btn-primary btn-block">
                    Save Availability
                </button>
            </form>

            <p class="small-note">
                Use a valid time range. The end time must be later than
                the start time. Availability dates cannot be in the past.
            </p>
        </section>

        <!-- AVAILABILITY LIST -->
        <section class="card">

            <div class="list-heading">
                <div>
                    <h2>Your Schedule</h2>
                    <p class="subtitle" style="margin:7px 0 0">
                        Review your existing availability slots.
                    </p>
                </div>

                <span class="count">
                    <%= availabilities == null ? 0 : availabilities.size() %>
                    Slots
                </span>
            </div>

            <% if (availabilities == null || availabilities.isEmpty()) { %>

                <div class="empty">
                    <div class="empty-icon">🗓️</div>
                    <h3>No availability added yet</h3>
                    <p>Add your first slot using the form.</p>
                </div>

            <% } else { %>

                <div class="table-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th>Date</th>
                                <th>Time</th>
                                <th>Status</th>
                                <th>Reason</th>
                                <th>Actions</th>
                            </tr>
                        </thead>

                        <tbody>
                        <% for (AvailabilityDTO slot : availabilities) {
                            String slotStatus = slot.getStatus() == null
                                    ? "" : slot.getStatus();

                           
                        %>
                            <tr>
                                <td>
                                    <div class="date-main">
                                        <%= slot.getAvailableDate() %>
                                    </div>
                                </td>

                                <td>
                                    <div class="time">
                                        <%= slot.getStartTime() %>
                                        –
                                        <%= slot.getEndTime() %>
                                    </div>
                                </td>

                                <td>
                                    <span class="status status-<%= slotStatus %>">
                                        <%= slotStatus %>
                                    </span>
                                </td>

                                <td>
                                    <%= slot.getReason() == null ||
                                        slot.getReason().trim().isEmpty()
                                        ? "—" : slot.getReason() %>
                                </td>

                                <td>
                                    <div class="actions">
                                        <button type="button"
                                                class="btn btn-light"
                                                onclick="openEdit(
                                                    '<%= slot.getAvailabilityId() %>',
                                                    '<%= slot.getAvailableDate() %>',
                                                    '<%= slot.getStartTime() %>',
                                                    '<%= slot.getEndTime() %>',
                                                    '<%= slotStatus %>',
                                                    '<%= slot.getReason() == null ? "" :
                                                        slot.getReason()
                                                        .replace("\\", "\\\\")
                                                        .replace("'", "\\'")
                                                        .replace("\r", "")
                                                        .replace("\n", "\\n") %>'
                                                )">
                                            Edit
                                        </button>

                                        <form method="post"
                                              action="<%= request.getContextPath() %>/doctor/availability"
                                              onsubmit="return confirm('Delete this availability slot?');">

                                            <input type="hidden"
                                                   name="action"
                                                   value="delete">

                                            <input type="hidden"
                                                   name="availabilityId"
                                                   value="<%= slot.getAvailabilityId() %>">

                                            <button type="submit"
                                                    class="btn btn-danger">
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

            <% } %>

            <p class="small-note">
                Database protections prevent modifying or deleting past slots
                and slots linked to appointments. Existing appointment and
                clinical records are not deleted by this page.
            </p>
        </section>

    </div>
</main>

<!-- EDIT AVAILABILITY MODAL -->
<dialog id="editDialog">
    <h2>Edit Availability</h2>
    <p class="subtitle">
        Update a future availability slot.
    </p>

    <form method="post"
          action="<%= request.getContextPath() %>/doctor/availability"
          id="editForm">

        <input type="hidden" name="action" value="update">
        <input type="hidden" name="availabilityId" id="editId">

        <div class="field">
            <label for="editDate">Date *</label>
            <input type="date"
                   name="availableDate"
                   id="editDate"
                   min="<%= LocalDate.now() %>"
                   required>
        </div>

        <div class="field">
            <label for="editStart">Start Time *</label>
            <input type="time"
                   name="startTime"
                   id="editStart"
                   required>
        </div>

        <div class="field">
            <label for="editEnd">End Time *</label>
            <input type="time"
                   name="endTime"
                   id="editEnd"
                   required>
        </div>

        <div class="field">
            <label for="editStatus">Status *</label>
            <select name="status" id="editStatus" required>
                <option value="AVAILABLE">Available</option>
                <option value="UNAVAILABLE">Unavailable</option>
                <option value="LEAVE">Leave</option>
            </select>
        </div>

        <div class="field">
            <label for="editReason">Reason</label>
            <textarea name="reason"
                      id="editReason"
                      maxlength="255"></textarea>
        </div>

        <div class="modal-actions">
            <button type="button"
                    class="btn btn-light"
                    onclick="document.getElementById('editDialog').close()">
                Cancel
            </button>

            <button type="submit" class="btn btn-primary">
                Update Slot
            </button>
        </div>
    </form>
</dialog>

<script>
function openEdit(id, date, start, end, status, reason) {
    document.getElementById("editId").value = id;
    document.getElementById("editDate").value = date.substring(0, 10);
    document.getElementById("editStart").value = start.substring(0, 5);
    document.getElementById("editEnd").value = end.substring(0, 5);
    document.getElementById("editStatus").value = status;
    document.getElementById("editReason").value = reason;

    document.getElementById("editDialog").showModal();
}

document.getElementById("editForm").addEventListener("submit", function(event) {
    const start = document.getElementById("editStart").value;
    const end = document.getElementById("editEnd").value;

    if (start >= end) {
        event.preventDefault();
        alert("End time must be later than start time.");
    }
});

document.querySelector('form input[name="action"][value="add"]')
    .closest("form").addEventListener("submit", function(event) {
        const start = this.querySelector('[name="startTime"]').value;
        const end = this.querySelector('[name="endTime"]').value;

        if (start >= end) {
            event.preventDefault();
            alert("End time must be later than start time.");
        }
    });
</script>

</body>
</html>
