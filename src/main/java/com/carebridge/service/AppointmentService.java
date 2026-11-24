package com.carebridge.service;

import java.util.List;

import com.carebridge.dao.AppointmentDAO;
import com.carebridge.dto.AppointmentDTO;

public class AppointmentService {

    private AppointmentDAO appointmentDAO;


    // =====================================================
    // CONSTRUCTOR
    // =====================================================

    public AppointmentService() {

        appointmentDAO =
                new AppointmentDAO();
    }


    // =====================================================
    // BOOK APPOINTMENT
    // =====================================================

    public boolean bookAppointment(
            AppointmentDTO appointment) {

        if (appointment == null) {
            return false;
        }

        if (appointment.getPatientId() <= 0) {
            return false;
        }

        if (appointment.getDoctorId() <= 0) {
            return false;
        }

        if (appointment.getAvailabilityId() <= 0) {
            return false;
        }

        if (appointment.getAppointmentDate() == null ||
            appointment.getAppointmentDate().isBlank()) {

            return false;
        }

        return appointmentDAO.bookAppointment(
                appointment
        );
    }


    // =====================================================
    // GET PATIENT APPOINTMENTS
    // =====================================================

    public List<AppointmentDTO> getAppointmentsByPatientId(
            int patientId) {

        if (patientId <= 0) {
            return List.of();
        }

        return appointmentDAO.getAppointmentsByPatientId(
                patientId
        );
    }


    // =====================================================
    // GET APPOINTMENT BY ID
    // =====================================================

    public AppointmentDTO getAppointmentById(
            int appointmentId) {

        if (appointmentId <= 0) {
            return null;
        }

        return appointmentDAO.getAppointmentById(
                appointmentId
        );
    }


    // =====================================================
    // GET ALL APPOINTMENTS FOR ADMIN
    // =====================================================

    public List<AppointmentDTO> getAllAppointmentsForAdmin() {

        return appointmentDAO.getAllAppointmentsForAdmin();
    }


    // =====================================================
    // CANCEL APPOINTMENT
    // =====================================================

    public boolean cancelAppointment(
            int appointmentId,
            int patientId) {

        if (appointmentId <= 0) {
            return false;
        }

        if (patientId <= 0) {
            return false;
        }

        return appointmentDAO.cancelAppointment(
                appointmentId,
                patientId
        );
    }


    // =====================================================
    // MARK APPOINTMENT AS COMPLETED
    // =====================================================

    public boolean markAppointmentCompleted(
            int appointmentId) {

        if (appointmentId <= 0) {
            return false;
        }

        return appointmentDAO.markAppointmentCompleted(
                appointmentId
        );
    }
}