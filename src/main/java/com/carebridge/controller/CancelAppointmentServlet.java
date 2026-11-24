package com.carebridge.controller;

import java.io.IOException;

import com.carebridge.service.AppointmentService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/patient/cancel-appointment")
public class CancelAppointmentServlet
        extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private AppointmentService appointmentService;

    @Override
    public void init() throws ServletException {

        appointmentService =
                new AppointmentService();
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        // Check patient login
        if (session == null ||
            session.getAttribute("patientId") == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html"
            );

            return;
        }

        // Get patient ID from session
        int patientId =
                (Integer) session.getAttribute(
                        "patientId"
                );

        // Get appointment ID
        String appointmentIdParameter =
                request.getParameter(
                        "appointmentId"
                );

        if (appointmentIdParameter == null ||
            appointmentIdParameter.isBlank()) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/patient/appointments"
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
                    + "/patient/appointments"
            );

            return;
        }

        // Cancel appointment
        boolean result =
                appointmentService.cancelAppointment(
                        appointmentId,
                        patientId
                );

        if (result) {

            System.out.println(
                    "APPOINTMENT CANCELLED SUCCESSFULLY"
            );

            System.out.println(
                    "Appointment ID: "
                    + appointmentId
            );

            System.out.println(
                    "Patient ID: "
                    + patientId
            );

        } else {

            System.out.println(
                    "APPOINTMENT CANCELLATION FAILED"
            );
        }

        // Go back to My Appointments
        response.sendRedirect(
                request.getContextPath()
                + "/patient/appointments"
        );
    }
}