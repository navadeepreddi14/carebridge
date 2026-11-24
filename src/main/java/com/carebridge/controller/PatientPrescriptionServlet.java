package com.carebridge.controller;

import java.io.IOException;
import java.util.List;

import com.carebridge.dto.PrescriptionDTO;
import com.carebridge.service.PatientPrescriptionService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/patient/prescriptions")
public class PatientPrescriptionServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private PatientPrescriptionService prescriptionService;

    @Override
    public void init() throws ServletException {

        prescriptionService =
                new PatientPrescriptionService();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // =========================================
        // SESSION CHECK
        // =========================================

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


        // =========================================
        // GET PATIENT ID
        // =========================================

        int patientId =
                (Integer) session.getAttribute(
                        "patientId"
                );


        // =========================================
        // GET PRESCRIPTIONS
        // =========================================

        List<PrescriptionDTO> prescriptions =
                prescriptionService
                        .getPrescriptionsByPatientId(
                                patientId
                        );


        // =========================================
        // SEND DATA TO JSP
        // =========================================

        request.setAttribute(
                "prescriptions",
                prescriptions
        );


        // =========================================
        // FORWARD
        // =========================================

        request.getRequestDispatcher(
                "/patient/prescriptions.jsp"
        ).forward(
                request,
                response
        );
    }
}