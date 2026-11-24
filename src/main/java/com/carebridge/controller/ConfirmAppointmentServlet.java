package com.carebridge.controller;

import java.io.IOException;

import com.carebridge.service.DoctorAppointmentService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/doctor/confirm-appointment")
public class ConfirmAppointmentServlet
        extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private DoctorAppointmentService doctorAppointmentService;

    @Override
    public void init() throws ServletException {

        doctorAppointmentService =
                new DoctorAppointmentService();
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // =============================================
        // CHECK SESSION
        // =============================================

        HttpSession session =
                request.getSession(false);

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

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html?error=doctor"
            );

            return;
        }


        // =============================================
        // GET APPOINTMENT ID
        // =============================================

        String appointmentIdParameter =
                request.getParameter(
                        "appointmentId"
                );

        if (appointmentIdParameter == null ||
            appointmentIdParameter.isBlank()) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/doctor/appointments"
            );

            return;
        }


        int appointmentId;

        try {

            appointmentId =
                    Integer.parseInt(
                            appointmentIdParameter
                    );

        } catch (NumberFormatException e) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/doctor/appointments"
            );

            return;
        }


        // =============================================
        // CONFIRM APPOINTMENT
        // =============================================

        boolean result =
                doctorAppointmentService
                        .confirmAppointment(
                                appointmentId,
                                doctorId
                        );


        // =============================================
        // REDIRECT
        // =============================================

        if (result) {

            System.out.println(
                    "APPOINTMENT CONFIRMED"
            );

            System.out.println(
                    "Appointment ID: "
                    + appointmentId
            );

            System.out.println(
                    "Doctor ID: "
                    + doctorId
            );

        } else {

            System.out.println(
                    "APPOINTMENT CONFIRMATION FAILED"
            );
        }


        response.sendRedirect(
                request.getContextPath()
                + "/doctor/appointments"
        );
    }
}