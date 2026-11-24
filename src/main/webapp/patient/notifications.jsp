
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.carebridge.dto.NotificationDTO" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CareBridge Notifications</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f7fb;
            color: #243247;
            margin: 0;
            padding: 30px;
        }

        .container {
            max-width: 850px;
            margin: auto;
        }

        .back-button {
            display: inline-block;
            margin-bottom: 20px;
            color: #2563eb;
            text-decoration: none;
        }

        .notification-card {
            background: white;
            border: 1px solid #e4ebf2;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 15px;
        }

        .notification-card.unread {
            border-left: 5px solid #2563eb;
        }

        .notification-card h3 {
            margin-top: 0;
        }

        .type {
            color: #64748b;
            font-size: 13px;
        }

        .empty {
            background: white;
            padding: 25px;
            border-radius: 12px;
        }
    </style>
</head>

<body>
<div class="container">

    <a class="back-button"
       href="<%= request.getContextPath() %>/patient/dashboard.html">
        &larr; Back to Dashboard
    </a>

    <h1>Notifications &#128276;</h1>
    <p>Your CareBridge updates</p>

    <%
        List<NotificationDTO> notifications =
            (List<NotificationDTO>) request.getAttribute(
                "notifications");

        if (notifications != null && !notifications.isEmpty()) {

            for (NotificationDTO n : notifications) {
    %>

        <div class="notification-card <%= !n.isRead() ? "unread" : "" %>">
            <h3><%= n.getTitle() %></h3>
            <p><%= n.getMessage() %></p>

            <p class="type">
                Type:
                <%= n.getNotificationType() == null
                    ? "General"
                    : n.getNotificationType() %>
            </p>

            <p class="type">
                <%= n.isRead() ? "Read" : "Unread" %>
            </p>
        </div>

    <%
            }
        } else {
    %>

        <div class="empty">
            <h3>No notifications yet</h3>
            <p>Your appointment updates will appear here.</p>
        </div>

    <%
        }
    %>

</div>
</body>
</html>
