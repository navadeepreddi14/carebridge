package com.carebridge.controller;

import java.io.IOException;
import java.util.List;

import com.carebridge.dto.AppointmentDTO;
import com.carebridge.service.AppointmentService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/appointments")
public class AdminAppointmentsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private AppointmentService appointmentService;


    // =====================================================
    // INIT
    // =====================================================

    @Override
    public void init() throws ServletException {

        appointmentService =
                new AppointmentService();

        System.out.println(
                "ADMIN APPOINTMENTS SERVLET INITIALIZED");
    }


    // =====================================================
    // GET - VIEW ALL APPOINTMENTS
    // =====================================================

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println(
                "========== ADMIN APPOINTMENTS GET ==========");


        // =================================================
        // CHECK SESSION
        // =================================================

        HttpSession session =
                request.getSession(false);

        if (session == null ||
            session.getAttribute("user") == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html");

            return;
        }


        // =================================================
        // CHECK ADMIN ROLE
        // =================================================

        String role =
                (String) session.getAttribute("role");

        if (!"ADMIN".equalsIgnoreCase(role)) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html?error=role");

            return;
        }


        // =================================================
        // GET ALL APPOINTMENTS
        // =================================================

        List<AppointmentDTO> appointments =
                appointmentService
                .getAllAppointmentsForAdmin();


        System.out.println(
                "Total Appointments: "
                + appointments.size());


        // =================================================
        // SEND DATA TO JSP
        // =================================================

        request.setAttribute(
                "appointments",
                appointments);


        // =================================================
        // FORWARD TO JSP
        // =================================================

        request.getRequestDispatcher(
                "/admin/appointments.jsp")
                .forward(request, response);
    }
}