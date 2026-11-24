package com.carebridge.controller;

import java.io.IOException;

import com.carebridge.dto.AppointmentDTO;
import com.carebridge.dto.ConsultationDTO;
import com.carebridge.service.AppointmentService;
import com.carebridge.service.ConsultationService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/doctor/consultation")
public class ConsultationServlet
        extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private ConsultationService consultationService;
    private AppointmentService appointmentService;

    @Override
    public void init() throws ServletException {

        consultationService =
                new ConsultationService();

        appointmentService =
                new AppointmentService();
    }

    @Override
    protected void doGet(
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
        // CHECK DOCTOR
        // =============================================

        String role =
                (String) session.getAttribute("role");

        Integer doctorId =
                (Integer) session.getAttribute("doctorId");

        if (!"DOCTOR".equalsIgnoreCase(role) ||
            doctorId == null ||
            doctorId <= 0) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html?error=role"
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
        // GET APPOINTMENT
        // =============================================

        AppointmentDTO appointment =
                appointmentService
                        .getAppointmentById(
                                appointmentId
                        );

        if (appointment == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/doctor/appointments"
            );

            return;
        }

        // =============================================
        // SECURITY CHECK
        // =============================================

        if (appointment.getDoctorId() != doctorId) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/doctor/appointments"
            );

            return;
        }

        // Only confirmed appointment
        if (!"CONFIRMED".equalsIgnoreCase(
                appointment.getStatus())) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/doctor/appointments"
            );

            return;
        }

        // =============================================
        // CHECK EXISTING CONSULTATION
        // =============================================

        ConsultationDTO consultation =
                consultationService
                        .getConsultationByAppointmentId(
                                appointmentId
                        );

        // =============================================
        // SEND DATA TO JSP
        // =============================================

        request.setAttribute(
                "appointment",
                appointment
        );

        request.setAttribute(
                "consultation",
                consultation
        );

        // =============================================
        // FORWARD
        // =============================================

        request.getRequestDispatcher(
                "/doctor/consultation.jsp"
        ).forward(
                request,
                response
        );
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
        // CHECK DOCTOR
        // =============================================

        String role =
                (String) session.getAttribute("role");

        Integer doctorId =
                (Integer) session.getAttribute("doctorId");

        if (!"DOCTOR".equalsIgnoreCase(role) ||
            doctorId == null ||
            doctorId <= 0) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html?error=role"
            );

            return;
        }

        // =============================================
        // GET FORM DATA
        // =============================================

        String appointmentIdParameter =
                request.getParameter(
                        "appointmentId"
                );

        String patientIdParameter =
                request.getParameter(
                        "patientId"
                );

        String symptoms =
                request.getParameter(
                        "symptoms"
                );

        String diagnosis =
                request.getParameter(
                        "diagnosis"
                );

        String consultationNotes =
                request.getParameter(
                        "consultationNotes"
                );

        if (appointmentIdParameter == null ||
            patientIdParameter == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/doctor/appointments"
            );

            return;
        }

        int appointmentId;
        int patientId;

        try {

            appointmentId =
                    Integer.parseInt(
                            appointmentIdParameter
                    );

            patientId =
                    Integer.parseInt(
                            patientIdParameter
                    );

        } catch (NumberFormatException e) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/doctor/appointments"
            );

            return;
        }

        // =============================================
        // CREATE CONSULTATION DTO
        // =============================================

        ConsultationDTO consultation =
                new ConsultationDTO();

        consultation.setAppointmentId(
                appointmentId
        );

        consultation.setPatientId(
                patientId
        );

        consultation.setDoctorId(
                doctorId
        );

        consultation.setSymptoms(
                symptoms
        );

        consultation.setDiagnosis(
                diagnosis
        );

        consultation.setConsultationNotes(
                consultationNotes
        );

        // =============================================
        // SAVE CONSULTATION
        // =============================================

        boolean result =
                consultationService
                        .saveConsultation(
                                consultation
                        );

        if (result) {

            System.out.println(
                    "CONSULTATION SAVED SUCCESSFULLY"
            );

            // =========================================
            // GO DIRECTLY TO PRESCRIPTION PAGE
            // =========================================

            response.sendRedirect(
                    request.getContextPath()
                    + "/doctor/prescription?appointmentId="
                    + appointmentId
            );

        } else {

            System.out.println(
                    "CONSULTATION SAVE FAILED"
            );

            response.sendRedirect(
                    request.getContextPath()
                    + "/doctor/consultation?appointmentId="
                    + appointmentId
                    + "&error=true"
            );
        }
    }
}