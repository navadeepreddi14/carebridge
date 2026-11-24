package com.carebridge.controller;

import java.io.IOException;

import com.carebridge.dto.UserDTO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("user") == null) {

            response.sendRedirect("login.html");
            return;
        }

        UserDTO user =
                (UserDTO) session.getAttribute("user");

        String role = user.getRole();

        if ("PATIENT".equalsIgnoreCase(role)) {

            response.sendRedirect("patient/dashboard.html");

        } else if ("DOCTOR".equalsIgnoreCase(role)) {

            response.sendRedirect("doctor/dashboard.html");

        } else if ("ADMIN".equalsIgnoreCase(role)) {

            response.sendRedirect("admin/dashboard.html");

        } else {

            response.sendRedirect("login.html");
        }
    }
}