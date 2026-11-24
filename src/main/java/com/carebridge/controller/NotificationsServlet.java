
package com.carebridge.controller;

import java.io.IOException;
import java.util.List;

import com.carebridge.dto.NotificationDTO;
import com.carebridge.service.NotificationService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/patient/notifications")
public class NotificationsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private NotificationService notificationService;

    @Override
    public void init() throws ServletException {
        notificationService = new NotificationService();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("userId") == null) {

            response.sendRedirect(
                    request.getContextPath() + "/login.html");
            return;
        }

        String role = (String) session.getAttribute("role");

        if (!"PATIENT".equalsIgnoreCase(role)) {
            response.sendError(
                    HttpServletResponse.SC_FORBIDDEN,
                    "Patient access only");
            return;
        }

        Object userIdObject = session.getAttribute("userId");

        if (!(userIdObject instanceof Integer)) {
            response.sendError(
                    HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }

        int userId = (Integer) userIdObject;

        List<NotificationDTO> notifications =
                notificationService
                        .getNotificationsByUserId(userId);

        request.setAttribute("notifications", notifications);

        request.getRequestDispatcher(
                "/patient/notifications.jsp")
                .forward(request, response);
    }
}
