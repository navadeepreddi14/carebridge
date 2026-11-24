package com.carebridge.service;

import java.util.List;

import com.carebridge.dao.DoctorAppointmentDAO;
import com.carebridge.dto.AppointmentDTO;

public class DoctorAppointmentService {

    private DoctorAppointmentDAO doctorAppointmentDAO;

    public DoctorAppointmentService() {

        doctorAppointmentDAO =
                new DoctorAppointmentDAO();
    }


    // =========================================================
    // GET REQUESTED APPOINTMENTS
    // =========================================================

    public List<AppointmentDTO> getRequestedAppointments(
            int doctorId) {

        if (doctorId <= 0) {

            return List.of();
        }

        return doctorAppointmentDAO
                .getRequestedAppointments(doctorId);
    }


    // =========================================================
    // GET CONFIRMED APPOINTMENTS
    // =========================================================

    public List<AppointmentDTO> getConfirmedAppointments(
            int doctorId) {

        if (doctorId <= 0) {

            return List.of();
        }

        return doctorAppointmentDAO
                .getConfirmedAppointments(doctorId);
    }


    // =========================================================
    // CONFIRM APPOINTMENT
    // =========================================================

    public boolean confirmAppointment(
            int appointmentId,
            int doctorId) {

        if (appointmentId <= 0 ||
            doctorId <= 0) {

            return false;
        }

        return doctorAppointmentDAO
                .confirmAppointment(
                        appointmentId,
                        doctorId
                );
    }


    // =========================================================
    // REJECT APPOINTMENT
    // =========================================================

    public boolean rejectAppointment(
            int appointmentId,
            int doctorId) {

        if (appointmentId <= 0 ||
            doctorId <= 0) {

            return false;
        }

        return doctorAppointmentDAO
                .rejectAppointment(
                        appointmentId,
                        doctorId
                );
    }
}