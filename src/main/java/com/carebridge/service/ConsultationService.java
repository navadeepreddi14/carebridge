package com.carebridge.service;

import com.carebridge.dao.ConsultationDAO;
import com.carebridge.dto.ConsultationDTO;

public class ConsultationService {

    private ConsultationDAO consultationDAO;

    public ConsultationService() {

        consultationDAO =
                new ConsultationDAO();
    }


    // =====================================================
    // SAVE CONSULTATION
    // =====================================================

    public boolean saveConsultation(
            ConsultationDTO consultation) {

        if (consultation == null) {
            return false;
        }

        if (consultation.getAppointmentId() <= 0) {
            return false;
        }

        if (consultation.getPatientId() <= 0) {
            return false;
        }

        if (consultation.getDoctorId() <= 0) {
            return false;
        }

        return consultationDAO
                .saveConsultation(
                        consultation
                );
    }


    // =====================================================
    // GET CONSULTATION BY APPOINTMENT ID
    // =====================================================

    public ConsultationDTO getConsultationByAppointmentId(
            int appointmentId) {

        if (appointmentId <= 0) {
            return null;
        }

        return consultationDAO
                .getConsultationByAppointmentId(
                        appointmentId
                );
    }
}