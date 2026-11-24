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

@WebServlet("/patient/profile")
public class PatientServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private PatientService patientService;

    @Override
    public void init() throws ServletException {

        patientService = new PatientService();

        System.out.println("PATIENT SERVLET INITIALIZED");
    }


    // =====================================================
    // SHOW PATIENT PROFILE
    // =====================================================

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("========== PATIENT PROFILE GET ==========");

        HttpSession session = request.getSession(false);

        // Check login session
        if (session == null ||
            session.getAttribute("patientId") == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html");

            return;
        }


        // Get patient ID from session
        Integer patientId =
                (Integer) session.getAttribute("patientId");

        System.out.println(
                "Patient ID from session: " + patientId);


        // Get patient from database
        PatientDTO patient =
                patientService.getPatientByPatientId(
                        patientId);


        // Patient not found
        if (patient == null) {

            System.out.println(
                    "PATIENT NOT FOUND");

            response.sendRedirect(
                    request.getContextPath()
                    + "/patient/dashboard.html");

            return;
        }


        // Debug
        System.out.println(
                "Patient Name: " + patient.getFullName());

        System.out.println(
                "Patient Email: " + patient.getEmail());

        System.out.println(
                "Patient Phone: " + patient.getPhone());


        // Send patient object to JSP
        request.setAttribute(
                "patient",
                patient);


        // Open profile JSP
        request.getRequestDispatcher(
                "/patient/profile.jsp")
                .forward(request, response);
    }


    // =====================================================
    // UPDATE PATIENT PROFILE
    // =====================================================

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println(
                "========== PATIENT PROFILE UPDATE ==========");


        HttpSession session =
                request.getSession(false);


        // Check login
        if (session == null ||
            session.getAttribute("patientId") == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html");

            return;
        }


        // Get session IDs
        Integer patientId =
                (Integer) session.getAttribute("patientId");

        Integer userId =
                (Integer) session.getAttribute("userId");


        // Get form values
        String fullName =
                request.getParameter("fullName");

        String email =
                request.getParameter("email");

        String phone =
                request.getParameter("phone");

        String dateOfBirth =
                request.getParameter("dateOfBirth");

        String gender =
                request.getParameter("gender");

        String bloodGroup =
                request.getParameter("bloodGroup");

        String address =
                request.getParameter("address");


        // Create DTO
        PatientDTO patient =
                new PatientDTO();


        patient.setPatientId(patientId);

        patient.setUserId(userId);

        patient.setFullName(fullName);

        patient.setEmail(email);

        patient.setPhone(phone);

        patient.setDateOfBirth(dateOfBirth);

        patient.setGender(gender);

        patient.setBloodGroup(bloodGroup);

        patient.setAddress(address);


        // Update database
        boolean updated =
                patientService.updatePatient(patient);


        if (updated) {

            System.out.println(
                    "PATIENT PROFILE UPDATED SUCCESSFULLY");


            response.sendRedirect(
                    request.getContextPath()
                    + "/patient/profile?success=true");

        } else {

            System.out.println(
                    "PATIENT PROFILE UPDATE FAILED");


            response.sendRedirect(
                    request.getContextPath()
                    + "/patient/profile?error=true");
        }
    }
}