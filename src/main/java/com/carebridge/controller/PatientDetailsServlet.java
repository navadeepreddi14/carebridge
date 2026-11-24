package com.carebridge.controller;

import java.io.IOException;

import com.carebridge.dto.PatientDTO;
import com.carebridge.service.PatientService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/doctor/patient-details")
public class PatientDetailsServlet
        extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private PatientService patientService;

    @Override
    public void init() throws ServletException {

        patientService =
                new PatientService();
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
        // CHECK DOCTOR ROLE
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
        // GET PATIENT ID
        // =============================================

        String patientIdParameter =
                request.getParameter(
                        "patientId"
                );

        if (patientIdParameter == null ||
            patientIdParameter.isBlank()) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/doctor/appointments"
            );

            return;
        }

        int patientId;

        try {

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
        // GET PATIENT DETAILS
        // =============================================

        PatientDTO patient =
                patientService
                        .getPatientByPatientId(
                                patientId
                        );

        if (patient == null) {

            System.out.println(
                    "PATIENT NOT FOUND"
            );

            System.out.println(
                    "Patient ID: "
                    + patientId
            );

            response.sendRedirect(
                    request.getContextPath()
                    + "/doctor/appointments"
            );

            return;
        }

        // =============================================
        // SEND PATIENT TO JSP
        // =============================================

        request.setAttribute(
                "patient",
                patient
        );

        // =============================================
        // FORWARD TO JSP
        // =============================================

        request.getRequestDispatcher(
                "/doctor/patient-details.jsp"
        ).forward(
                request,
                response
        );
    }
}