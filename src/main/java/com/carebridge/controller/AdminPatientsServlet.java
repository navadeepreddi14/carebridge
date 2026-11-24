package com.carebridge.controller;

import java.io.IOException;
import java.util.List;

import com.carebridge.dto.PatientDTO;
import com.carebridge.service.PatientService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/patients")
public class AdminPatientsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private PatientService patientService;


    // =====================================================
    // INIT
    // =====================================================

    @Override
    public void init() throws ServletException {

        patientService = new PatientService();

        System.out.println(
                "ADMIN PATIENTS SERVLET INITIALIZED");
    }


    // =====================================================
    // GET - DISPLAY ALL PATIENTS
    // =====================================================

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println(
                "========== ADMIN PATIENTS GET ==========");

        HttpSession session =
                request.getSession(false);


        // -------------------------------------------------
        // CHECK LOGIN
        // -------------------------------------------------

        if (session == null ||
            session.getAttribute("user") == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html");

            return;
        }


        // -------------------------------------------------
        // CHECK ADMIN ROLE
        // -------------------------------------------------

        String role =
                (String) session.getAttribute("role");

        if (!"ADMIN".equalsIgnoreCase(role)) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html?error=role");

            return;
        }


        // -------------------------------------------------
        // GET ALL PATIENTS
        // -------------------------------------------------

        List<PatientDTO> patients =
                patientService.getAllPatients();

        System.out.println(
                "Total Patients: "
                + patients.size());


        // -------------------------------------------------
        // SEND DATA TO JSP
        // -------------------------------------------------

        request.setAttribute(
                "patients",
                patients);


        // -------------------------------------------------
        // FORWARD TO JSP
        // -------------------------------------------------

        request.getRequestDispatcher(
                "/admin/patients.jsp")
                .forward(request, response);
    }


    // =====================================================
    // POST - UPDATE / DELETE PATIENT
    // =====================================================

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println(
                "========== ADMIN PATIENTS POST ==========");


        // -------------------------------------------------
        // CHECK SESSION
        // -------------------------------------------------

        HttpSession session =
                request.getSession(false);

        if (session == null ||
            session.getAttribute("user") == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html");

            return;
        }


        // -------------------------------------------------
        // CHECK ADMIN ROLE
        // -------------------------------------------------

        String role =
                (String) session.getAttribute("role");

        if (!"ADMIN".equalsIgnoreCase(role)) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html?error=role");

            return;
        }


        // -------------------------------------------------
        // GET ACTION
        // -------------------------------------------------

        String action =
                request.getParameter("action");

        System.out.println(
                "Action: " + action);


        // =================================================
        // UPDATE PATIENT
        // =================================================

        if ("update".equalsIgnoreCase(action)) {

            try {

                int patientId =
                        Integer.parseInt(
                                request.getParameter(
                                        "patientId"));

                int userId =
                        Integer.parseInt(
                                request.getParameter(
                                        "userId"));


                PatientDTO patient =
                        new PatientDTO();

                patient.setPatientId(patientId);
                patient.setUserId(userId);

                patient.setFullName(
                        request.getParameter(
                                "fullName"));

                patient.setEmail(
                        request.getParameter(
                                "email"));

                patient.setPhone(
                        request.getParameter(
                                "phone"));

                patient.setDateOfBirth(
                        request.getParameter(
                                "dateOfBirth"));

                patient.setGender(
                        request.getParameter(
                                "gender"));

                patient.setBloodGroup(
                        request.getParameter(
                                "bloodGroup"));

                patient.setAddress(
                        request.getParameter(
                                "address"));


                boolean updated =
                        patientService.updatePatient(
                                patient);


                if (updated) {

                    System.out.println(
                            "PATIENT UPDATED SUCCESSFULLY");

                    response.sendRedirect(
                            request.getContextPath()
                            + "/admin/patients?success=updated");

                } else {

                    System.out.println(
                            "PATIENT UPDATE FAILED");

                    response.sendRedirect(
                            request.getContextPath()
                            + "/admin/patients?error=update");
                }


            } catch (Exception e) {

                e.printStackTrace();

                response.sendRedirect(
                        request.getContextPath()
                        + "/admin/patients?error=update");
            }

            return;
        }


        // =================================================
        // DELETE PATIENT
        // =================================================

        if ("delete".equalsIgnoreCase(action)) {

            try {

                int patientId =
                        Integer.parseInt(
                                request.getParameter(
                                        "patientId"));


                boolean deleted =
                        patientService.deletePatient(
                                patientId);


                if (deleted) {

                    System.out.println(
                            "PATIENT DELETED SUCCESSFULLY");

                    response.sendRedirect(
                            request.getContextPath()
                            + "/admin/patients?success=deleted");

                } else {

                    System.out.println(
                            "PATIENT DELETE FAILED");

                    response.sendRedirect(
                            request.getContextPath()
                            + "/admin/patients?error=delete");
                }


            } catch (Exception e) {

                e.printStackTrace();

                response.sendRedirect(
                        request.getContextPath()
                        + "/admin/patients?error=delete");
            }

            return;
        }


        // =================================================
        // INVALID ACTION
        // =================================================

        System.out.println(
                "INVALID PATIENT ACTION");

        response.sendRedirect(
                request.getContextPath()
                + "/admin/patients");
    }
}