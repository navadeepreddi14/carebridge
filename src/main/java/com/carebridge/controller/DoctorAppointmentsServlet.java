package com.carebridge.controller;

import java.io.IOException;
import java.util.List;

import com.carebridge.dto.AppointmentDTO;
import com.carebridge.service.DoctorAppointmentService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/doctor/appointments")
public class DoctorAppointmentsServlet
        extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private DoctorAppointmentService doctorAppointmentService;

    @Override
    public void init() throws ServletException {

        doctorAppointmentService =
                new DoctorAppointmentService();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        // =============================================
        // CHECK LOGIN
        // =============================================

        if (session == null ||
            session.getAttribute("userId") == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html"
            );

            return;
        }

        // =============================================
        // GET DOCTOR ID FROM SESSION
        // =============================================

        Integer doctorId =
                (Integer) session.getAttribute(
                        "doctorId"
                );

        if (doctorId == null ||
            doctorId <= 0) {

            System.out.println(
                    "DOCTOR ID NOT FOUND IN SESSION"
            );

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html?error=doctor"
            );

            return;
        }

        System.out.println(
                "DOCTOR APPOINTMENTS"
        );

        System.out.println(
                "Doctor ID: " + doctorId
        );

        // =============================================
        // GET REQUESTED APPOINTMENTS
        // =============================================

        List<AppointmentDTO> requestedAppointments =
                doctorAppointmentService
                        .getRequestedAppointments(
                                doctorId
                        );

        // =============================================
        // GET CONFIRMED APPOINTMENTS
        // =============================================

        List<AppointmentDTO> confirmedAppointments =
                doctorAppointmentService
                        .getConfirmedAppointments(
                                doctorId
                        );

        // =============================================
        // SEND DATA TO JSP
        // =============================================

        request.setAttribute(
                "requestedAppointments",
                requestedAppointments
        );

        request.setAttribute(
                "confirmedAppointments",
                confirmedAppointments
        );

        request.setAttribute(
                "doctorId",
                doctorId
        );

        // =============================================
        // FORWARD TO JSP
        // =============================================

        request.getRequestDispatcher(
                "/doctor/appointments.jsp"
        ).forward(
                request,
                response
        );
    }
}