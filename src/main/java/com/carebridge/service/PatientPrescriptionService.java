package com.carebridge.service;

import java.util.List;

import com.carebridge.dao.PatientPrescriptionDAO;
import com.carebridge.dto.PrescriptionDTO;
import com.carebridge.dto.PrescriptionItemDTO;

public class PatientPrescriptionService {

    private PatientPrescriptionDAO prescriptionDAO;

    public PatientPrescriptionService() {
        prescriptionDAO = new PatientPrescriptionDAO();
    }

    // =====================================================
    // GET PATIENT PRESCRIPTIONS
    // =====================================================

    public List<PrescriptionDTO> getPrescriptionsByPatientId(
            int patientId) {

        if (patientId <= 0) {
            return List.of();
        }

        return prescriptionDAO
                .getPrescriptionsByPatientId(
                        patientId
                );
    }

    // =====================================================
    // GET PRESCRIPTION ITEMS
    // =====================================================

    public List<PrescriptionItemDTO> getPrescriptionItems(
            int prescriptionId) {

        if (prescriptionId <= 0) {
            return List.of();
        }

        return prescriptionDAO
                .getPrescriptionItems(
                        prescriptionId
                );
    }
}