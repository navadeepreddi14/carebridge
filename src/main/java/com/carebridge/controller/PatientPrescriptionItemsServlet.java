package com.carebridge.controller;

import java.io.IOException;
import java.util.List;

import com.carebridge.dto.PrescriptionDTO;
import com.carebridge.dto.PrescriptionItemDTO;
import com.carebridge.service.PatientPrescriptionService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/patient/prescription-items")
public class PatientPrescriptionItemsServlet extends HttpServlet {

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

        int patientId =
                (Integer) session.getAttribute(
                        "patientId"
                );


        // =========================================
        // GET PRESCRIPTION ID
        // =========================================

        String prescriptionIdParam =
                request.getParameter(
                        "prescriptionId"
                );

        if (prescriptionIdParam == null ||
            prescriptionIdParam.isBlank()) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/patient/prescriptions"
            );

            return;
        }

        int prescriptionId;

        try {

            prescriptionId =
                    Integer.parseInt(
                            prescriptionIdParam
                    );

        } catch (NumberFormatException e) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/patient/prescriptions"
            );

            return;
        }


        // =========================================
        // GET PATIENT PRESCRIPTIONS
        // =========================================

        List<PrescriptionDTO> prescriptions =
                prescriptionService
                        .getPrescriptionsByPatientId(
                                patientId
                        );


        // =========================================
        // FIND REQUESTED PRESCRIPTION
        // =========================================

        PrescriptionDTO selectedPrescription =
                null;

        for (PrescriptionDTO prescription :
                prescriptions) {

            if (prescription.getPrescriptionId()
                    == prescriptionId) {

                selectedPrescription =
                        prescription;

                break;
            }
        }


        // =========================================
        // SECURITY CHECK
        // =========================================

        if (selectedPrescription == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/patient/prescriptions"
            );

            return;
        }


        // =========================================
        // GET MEDICINES
        // =========================================

        List<PrescriptionItemDTO> items =
                prescriptionService
                        .getPrescriptionItems(
                                prescriptionId
                        );


        // =========================================
        // SEND DATA TO JSP
        // =========================================

        request.setAttribute(
                "prescription",
                selectedPrescription
        );

        request.setAttribute(
                "items",
                items
        );


        // =========================================
        // FORWARD TO JSP
        // =========================================

        request.getRequestDispatcher(
                "/patient/prescription-items.jsp"
        ).forward(
                request,
                response
        );
    }
}