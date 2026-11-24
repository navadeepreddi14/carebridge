package com.carebridge.controller;

import java.io.IOException;
import java.util.List;

import com.carebridge.dto.DoctorDTO;
import com.carebridge.service.DoctorService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/doctors")
public class AdminDoctorsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private DoctorService doctorService;


    @Override
    public void init() throws ServletException {

        doctorService = new DoctorService();
    }


    // =====================================================
    // GET - DISPLAY ALL DOCTORS
    // =====================================================

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // =================================================
        // GET SESSION
        // =================================================

        HttpSession session =
                request.getSession(false);


        // =================================================
        // CHECK LOGIN
        // =================================================

        if (session == null ||
            session.getAttribute("user") == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html"
            );

            return;
        }


        // =================================================
        // CHECK ADMIN ROLE
        // =================================================

        String role =
                (String) session.getAttribute("role");

        if (!"ADMIN".equalsIgnoreCase(role)) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html?error=role"
            );

            return;
        }


        // =================================================
        // GET ALL DOCTORS
        // =================================================

        List<DoctorDTO> doctors =
                doctorService.getAllDoctors();


        // =================================================
        // SEND DOCTORS TO JSP
        // =================================================

        request.setAttribute(
                "doctors",
                doctors
        );


        // =================================================
        // FORWARD TO JSP
        // =================================================

        request.getRequestDispatcher(
                "/admin/doctors.jsp"
        ).forward(
                request,
                response
        );
    }


    // =====================================================
    // POST - UPDATE / DELETE DOCTOR
    // =====================================================

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // =================================================
        // GET SESSION
        // =================================================

        HttpSession session =
                request.getSession(false);


        // =================================================
        // CHECK LOGIN
        // =================================================

        if (session == null ||
            session.getAttribute("user") == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html"
            );

            return;
        }


        // =================================================
        // CHECK ADMIN ROLE
        // =================================================

        String role =
                (String) session.getAttribute("role");

        if (!"ADMIN".equalsIgnoreCase(role)) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html?error=role"
            );

            return;
        }


        // =================================================
        // GET ACTION
        // =================================================

        String action =
                request.getParameter("action");


        // =================================================
        // UPDATE DOCTOR
        // =================================================

        if ("update".equalsIgnoreCase(action)) {

            try {

                int doctorId =
                        Integer.parseInt(
                                request.getParameter("doctorId")
                        );

                int departmentId =
                        Integer.parseInt(
                                request.getParameter("departmentId")
                        );

                String specialization =
                        request.getParameter(
                                "specialization"
                        );

                String qualification =
                        request.getParameter(
                                "qualification"
                        );

                int experienceYears =
                        Integer.parseInt(
                                request.getParameter(
                                        "experienceYears"
                                )
                        );

                String consultationFee =
                        request.getParameter(
                                "consultationFee"
                        );


                DoctorDTO doctor =
                        new DoctorDTO();

                doctor.setDoctorId(
                        doctorId
                );

                doctor.setDepartmentId(
                        departmentId
                );

                doctor.setSpecialization(
                        specialization
                );

                doctor.setQualification(
                        qualification
                );

                doctor.setExperienceYears(
                        experienceYears
                );

                doctor.setConsultationFee(
                        consultationFee
                );


                boolean updated =
                        doctorService.updateDoctor(
                                doctor
                        );


                if (updated) {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/admin/doctors?success=updated"
                    );

                } else {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/admin/doctors?error=update"
                    );
                }

            } catch (Exception e) {

                e.printStackTrace();

                response.sendRedirect(
                        request.getContextPath()
                        + "/admin/doctors?error=update"
                );
            }

            return;
        }


        // =================================================
        // DELETE DOCTOR
        // =================================================

        if ("delete".equalsIgnoreCase(action)) {

            try {

                int doctorId =
                        Integer.parseInt(
                                request.getParameter(
                                        "doctorId"
                                )
                        );


                boolean deleted =
                        doctorService.deleteDoctor(
                                doctorId
                        );


                if (deleted) {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/admin/doctors?success=deleted"
                    );

                } else {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/admin/doctors?error=delete"
                    );
                }

            } catch (Exception e) {

                e.printStackTrace();

                response.sendRedirect(
                        request.getContextPath()
                        + "/admin/doctors?error=delete"
                );
            }

            return;
        }


        // =================================================
        // UNKNOWN ACTION
        // =================================================

        response.sendRedirect(
                request.getContextPath()
                + "/admin/doctors?error=action"
        );
    }
}