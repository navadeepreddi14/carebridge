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

@WebServlet("/patient/appointments")
public class MyAppointmentsServlet
        extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private AppointmentService appointmentService;

    @Override
    public void init() throws ServletException {

        appointmentService =
                new AppointmentService();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        if (session == null ||
            session.getAttribute("patientId") == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html"
            );

            return;
        }

        int patientId =
                (Integer) session.getAttribute(
                        "patientId"
                );

        List<AppointmentDTO> appointments =
                appointmentService
                .getAppointmentsByPatientId(
                        patientId
                );

        request.setAttribute(
                "appointments",
                appointments
        );

        request.getRequestDispatcher(
                "/patient/appointments.jsp"
        ).forward(request, response);
    }
}