package com.carebridge.controller;

import java.io.IOException;

import com.carebridge.dto.PatientDTO;
import com.carebridge.dto.UserDTO;
import com.carebridge.service.PatientService;
import com.carebridge.service.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserService userService;
    private PatientService patientService;

    @Override
    public void init() throws ServletException {

        userService = new UserService();
        patientService = new PatientService();
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println(
                "========== LOGIN SERVLET CALLED =========="
        );

        String email =
                request.getParameter("email");

        String password =
                request.getParameter("password");

        System.out.println(
                "Email: " + email
        );

        System.out.println(
                "Password received: "
                + (password != null)
        );


        // =====================================================
        // LOGIN
        // =====================================================

        UserDTO user =
                userService.loginUser(
                        email,
                        password
                );


        if (user == null) {

            System.out.println(
                    "LOGIN FAILED"
            );

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html?error=true"
            );

            return;
        }


        // =====================================================
        // LOGIN SUCCESS
        // =====================================================

        System.out.println(
                "LOGIN SUCCESS"
        );

        System.out.println(
                "User ID: "
                + user.getUserId()
        );

        System.out.println(
                "Name: "
                + user.getFullName()
        );

        System.out.println(
                "Role: "
                + user.getRole()
        );

        System.out.println(
                "Doctor ID: "
                + user.getDoctorId()
        );


        // =====================================================
        // CREATE SESSION
        // =====================================================

        HttpSession session =
                request.getSession();

        session.setAttribute(
                "user",
                user
        );

        session.setAttribute(
                "userId",
                user.getUserId()
        );

        // IMPORTANT:
        // AuthFilter uses this role

        session.setAttribute(
                "role",
                user.getRole()
        );


        // =====================================================
        // ADMIN LOGIN
        // =====================================================

        if ("ADMIN".equalsIgnoreCase(
                user.getRole())) {

            System.out.println(
                    "ADMIN LOGIN"
            );

            System.out.println(
                    "ADMIN USER ID: "
                    + user.getUserId()
            );

            System.out.println(
                    "SESSION ROLE: "
                    + user.getRole()
            );


            // Admin Dashboard

            response.sendRedirect(
                    request.getContextPath()
                    + "/admin/dashboard"
            );

            return;
        }


        // =====================================================
        // PATIENT LOGIN
        // =====================================================

        if ("PATIENT".equalsIgnoreCase(
                user.getRole())) {

            System.out.println(
                    "PATIENT LOGIN"
            );

            PatientDTO patient =
                    patientService
                            .getPatientByUserId(
                                    user.getUserId()
                            );


            if (patient == null) {

                System.out.println(
                        "PATIENT PROFILE NOT FOUND"
                );

                session.invalidate();

                response.sendRedirect(
                        request.getContextPath()
                        + "/login.html?error=patient"
                );

                return;
            }


            // Store Patient ID

            session.setAttribute(
                    "patientId",
                    patient.getPatientId()
            );


            System.out.println(
                    "Patient ID: "
                    + patient.getPatientId()
            );

            System.out.println(
                    "SESSION USER ID: "
                    + user.getUserId()
            );

            System.out.println(
                    "SESSION ROLE: "
                    + user.getRole()
            );

            System.out.println(
                    "SESSION PATIENT ID: "
                    + patient.getPatientId()
            );


            // Patient Dashboard

            response.sendRedirect(
                    request.getContextPath()
                    + "/patient/dashboard.html"
            );

            return;
        }


        // =====================================================
        // DOCTOR LOGIN
        // =====================================================

        if ("DOCTOR".equalsIgnoreCase(
                user.getRole())) {

            System.out.println(
                    "DOCTOR LOGIN"
            );


            if (user.getDoctorId() <= 0) {

                System.out.println(
                        "DOCTOR ID NOT FOUND"
                );

                session.invalidate();

                response.sendRedirect(
                        request.getContextPath()
                        + "/login.html?error=doctor"
                );

                return;
            }


            // Store Doctor ID

            session.setAttribute(
                    "doctorId",
                    user.getDoctorId()
            );


            System.out.println(
                    "Doctor ID: "
                    + user.getDoctorId()
            );

            System.out.println(
                    "SESSION USER ID: "
                    + user.getUserId()
            );

            System.out.println(
                    "SESSION ROLE: "
                    + user.getRole()
            );

            System.out.println(
                    "SESSION DOCTOR ID: "
                    + user.getDoctorId()
            );


            // Doctor Appointments

            response.sendRedirect(
                    request.getContextPath()
                    + "/doctor/appointments"
            );

            return;
        }


        // =====================================================
        // UNKNOWN ROLE
        // =====================================================

        System.out.println(
                "UNKNOWN USER ROLE: "
                + user.getRole()
        );

        session.invalidate();

        response.sendRedirect(
                request.getContextPath()
                + "/login.html?error=role"
        );
    }
}