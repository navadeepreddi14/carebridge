package com.carebridge.controller;

import java.io.IOException;

import com.carebridge.dto.AppointmentDTO;
import com.carebridge.dto.ConsultationDTO;
import com.carebridge.dto.PrescriptionDTO;
import com.carebridge.dto.PrescriptionItemDTO;
import com.carebridge.service.AppointmentService;
import com.carebridge.service.ConsultationService;
import com.carebridge.service.PrescriptionService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/doctor/prescription")
public class PrescriptionServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private AppointmentService appointmentService;
    private ConsultationService consultationService;
    private PrescriptionService prescriptionService;

    @Override
    public void init() throws ServletException {

        appointmentService = new AppointmentService();
        consultationService = new ConsultationService();
        prescriptionService = new PrescriptionService();
    }


    // =====================================================
    // GET - OPEN PRESCRIPTION PAGE
    // =====================================================

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        if (session == null ||
            session.getAttribute("doctorId") == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html"
            );

            return;
        }

        int doctorId =
                (Integer) session.getAttribute("doctorId");

        String appointmentIdParam =
                request.getParameter("appointmentId");

        if (appointmentIdParam == null ||
            appointmentIdParam.isBlank()) {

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
                            appointmentIdParam
                    );

        } catch (NumberFormatException e) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/doctor/appointments"
            );

            return;
        }


        // =================================================
        // GET APPOINTMENT
        // =================================================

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


        // =================================================
        // DOCTOR OWNERSHIP CHECK
        // =================================================

        if (appointment.getDoctorId() != doctorId) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/doctor/appointments"
            );

            return;
        }


        // =================================================
        // APPOINTMENT MUST BE CONFIRMED
        // =================================================

        if (!"CONFIRMED".equalsIgnoreCase(
                appointment.getStatus())) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/doctor/appointments"
            );

            return;
        }


        // =================================================
        // GET CONSULTATION
        // =================================================

        ConsultationDTO consultation =
                consultationService
                        .getConsultationByAppointmentId(
                                appointmentId
                        );

        if (consultation == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/doctor/consultation?appointmentId="
                    + appointmentId
            );

            return;
        }


        // =================================================
        // GET EXISTING PRESCRIPTION
        // =================================================

        PrescriptionDTO prescription =
                prescriptionService
                        .getPrescriptionByConsultationId(
                                consultation.getConsultationId()
                        );


        request.setAttribute(
                "appointment",
                appointment
        );

        request.setAttribute(
                "consultation",
                consultation
        );

        request.setAttribute(
                "prescription",
                prescription
        );


        request.getRequestDispatcher(
                "/doctor/prescription.jsp"
        ).forward(
                request,
                response
        );
    }


    // =====================================================
    // POST - SAVE PRESCRIPTION + MEDICINES
    // =====================================================

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session =
                request.getSession(false);

        if (session == null ||
            session.getAttribute("doctorId") == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html"
            );

            return;
        }

        int doctorId =
                (Integer) session.getAttribute("doctorId");


        String appointmentIdParam =
                request.getParameter("appointmentId");

        String consultationIdParam =
                request.getParameter("consultationId");

        String patientIdParam =
                request.getParameter("patientId");

        String notes =
                request.getParameter("notes");


        try {

            int appointmentId =
                    Integer.parseInt(
                            appointmentIdParam
                    );

            int consultationId =
                    Integer.parseInt(
                            consultationIdParam
                    );

            int patientId =
                    Integer.parseInt(
                            patientIdParam
                    );


            // =================================================
            // VERIFY APPOINTMENT
            // =================================================

            AppointmentDTO appointment =
                    appointmentService
                            .getAppointmentById(
                                    appointmentId
                            );

            if (appointment == null ||
                appointment.getDoctorId() != doctorId ||
                appointment.getPatientId() != patientId ||
                !"CONFIRMED".equalsIgnoreCase(
                        appointment.getStatus())) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/doctor/appointments"
                );

                return;
            }


            // =================================================
            // VERIFY CONSULTATION
            // =================================================

            ConsultationDTO consultation =
                    consultationService
                            .getConsultationByAppointmentId(
                                    appointmentId
                            );

            if (consultation == null ||
                consultation.getConsultationId()
                        != consultationId) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/doctor/consultation?appointmentId="
                        + appointmentId
                );

                return;
            }


            // =================================================
            // CREATE PRESCRIPTION DTO
            // =================================================

            PrescriptionDTO prescription =
                    new PrescriptionDTO();

            prescription.setConsultationId(
                    consultationId
            );

            prescription.setPatientId(
                    patientId
            );

            prescription.setDoctorId(
                    doctorId
            );

            prescription.setNotes(
                    notes
            );


            // =================================================
            // SAVE PRESCRIPTION
            // =================================================

            int prescriptionId =
                    prescriptionService
                            .savePrescription(
                                    prescription
                            );

            if (prescriptionId <= 0) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/doctor/prescription"
                        + "?appointmentId="
                        + appointmentId
                        + "&error=true"
                );

                return;
            }


            // =================================================
            // GET MEDICINE ARRAYS
            // =================================================

            String[] medicineNames =
                    request.getParameterValues(
                            "medicineName"
                    );

            String[] dosages =
                    request.getParameterValues(
                            "dosage"
                    );

            String[] frequencies =
                    request.getParameterValues(
                            "frequency"
                    );

            String[] durations =
                    request.getParameterValues(
                            "duration"
                    );

            String[] instructions =
                    request.getParameterValues(
                            "instructions"
                    );


            // =================================================
            // SAVE MEDICINES
            // =================================================

            boolean allMedicinesSaved = true;

            if (medicineNames != null) {

                for (int i = 0;
                     i < medicineNames.length;
                     i++) {

                    String medicineName =
                            medicineNames[i];

                    if (medicineName == null ||
                        medicineName.trim().isEmpty()) {

                        continue;
                    }


                    PrescriptionItemDTO item =
                            new PrescriptionItemDTO();


                    item.setPrescriptionId(
                            prescriptionId
                    );

                    item.setMedicineName(
                            medicineName
                    );


                    // Dosage

                    if (dosages != null &&
                        i < dosages.length) {

                        item.setDosage(
                                dosages[i]
                        );
                    }


                    // Frequency

                    if (frequencies != null &&
                        i < frequencies.length) {

                        item.setFrequency(
                                frequencies[i]
                        );
                    }


                    // Duration

                    if (durations != null &&
                        i < durations.length) {

                        item.setDuration(
                                durations[i]
                        );
                    }


                    // Instructions

                    if (instructions != null &&
                        i < instructions.length) {

                        item.setInstructions(
                                instructions[i]
                        );
                    }


                    // Save item

                    boolean itemSaved =
                            prescriptionService
                                    .savePrescriptionItem(
                                            item
                                    );


                    if (!itemSaved) {

                        allMedicinesSaved = false;

                        System.out.println(
                                "FAILED TO SAVE MEDICINE: "
                                + medicineName
                        );
                    }
                }
            }


            // =================================================
            // MARK APPOINTMENT COMPLETED
            // =================================================

            if (!allMedicinesSaved) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/doctor/prescription"
                        + "?appointmentId="
                        + appointmentId
                        + "&error=medicine"
                );

                return;
            }


            boolean completed =
                    appointmentService
                            .markAppointmentCompleted(
                                    appointmentId
                            );


            if (!completed) {

                response.sendRedirect(
                        request.getContextPath()
                        + "/doctor/prescription"
                        + "?appointmentId="
                        + appointmentId
                        + "&error=complete"
                );

                return;
            }


            // =================================================
            // SUCCESS
            // =================================================

            System.out.println(
                    "PRESCRIPTION COMPLETED"
            );

            System.out.println(
                    "APPOINTMENT STATUS CHANGED TO COMPLETED"
            );


            response.sendRedirect(
                    request.getContextPath()
                    + "/doctor/prescription"
                    + "?appointmentId="
                    + appointmentId
                    + "&success=true"
            );


        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                    request.getContextPath()
                    + "/doctor/prescription"
                    + "?appointmentId="
                    + appointmentIdParam
                    + "&error=true"
            );
        }
    }
}