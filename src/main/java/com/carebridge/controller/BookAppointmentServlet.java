package com.carebridge.controller;

import java.io.IOException;

import com.carebridge.dto.AppointmentDTO;
import com.carebridge.service.AppointmentService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/patient/book-appointment")
public class BookAppointmentServlet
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

        // ==========================================
        // CHECK LOGIN SESSION
        // ==========================================

        HttpSession session =
                request.getSession(false);

        if (session == null ||
            session.getAttribute("userId") == null ||
            session.getAttribute("patientId") == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html"
            );

            return;
        }

        // ==========================================
        // GET PATIENT ID FROM SESSION
        // ==========================================

        int patientId =
                (Integer) session.getAttribute(
                        "patientId"
                );

        // ==========================================
        // GET FORM DATA
        // ==========================================

        String doctorIdParameter =
                request.getParameter("doctorId");

        String availabilityIdParameter =
                request.getParameter("availabilityId");

        String date =
                request.getParameter(
                        "appointmentDate"
                );

        String reason =
                request.getParameter(
                        "reason"
                );

        // ==========================================
        // VALIDATE PARAMETERS
        // ==========================================

        if (doctorIdParameter == null ||
            availabilityIdParameter == null ||
            date == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/patient/book-appointment.html?error=true"
            );

            return;
        }

        int doctorId;
        int availabilityId;

        try {

            doctorId =
                    Integer.parseInt(
                            doctorIdParameter
                    );

            availabilityId =
                    Integer.parseInt(
                            availabilityIdParameter
                    );

        } catch (NumberFormatException e) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/patient/book-appointment.html?error=true"
            );

            return;
        }

        // ==========================================
        // CREATE APPOINTMENT DTO
        // ==========================================

        AppointmentDTO appointment =
                new AppointmentDTO();

        appointment.setPatientId(
                patientId
        );

        appointment.setDoctorId(
                doctorId
        );

        appointment.setAvailabilityId(
                availabilityId
        );

        appointment.setAppointmentDate(
                date
        );

        appointment.setReason(
                reason
        );

        // ==========================================
        // BOOK APPOINTMENT
        // ==========================================

        boolean result =
                appointmentService
                        .bookAppointment(
                                appointment
                        );

        // ==========================================
        // RESPONSE
        // ==========================================

        if (result) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/patient/appointments"
            );

        } else {

            response.sendRedirect(
                    request.getContextPath()
                    + "/patient/book-appointment.html?error=true"
            );
        }
    }
}