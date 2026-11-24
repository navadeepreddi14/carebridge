package com.carebridge.service;

import java.util.List;

import com.carebridge.dao.PrescriptionDAO;
import com.carebridge.dto.PrescriptionDTO;
import com.carebridge.dto.PrescriptionItemDTO;

public class PrescriptionService {

    private PrescriptionDAO prescriptionDAO;

    public PrescriptionService() {
        prescriptionDAO = new PrescriptionDAO();
    }

    // =====================================================
    // SAVE PRESCRIPTION
    // =====================================================

    public int savePrescription(PrescriptionDTO prescription) {

        if (prescription == null) {
            return 0;
        }

        if (prescription.getConsultationId() <= 0) {
            return 0;
        }

        if (prescription.getPatientId() <= 0) {
            return 0;
        }

        if (prescription.getDoctorId() <= 0) {
            return 0;
        }

        return prescriptionDAO.savePrescription(prescription);
    }

    // =====================================================
    // SAVE PRESCRIPTION ITEM
    // =====================================================

    public boolean savePrescriptionItem(
            PrescriptionItemDTO item) {

        if (item == null) {
            return false;
        }

        if (item.getPrescriptionId() <= 0) {
            return false;
        }

        if (item.getMedicineName() == null ||
            item.getMedicineName().trim().isEmpty()) {

            return false;
        }

        return prescriptionDAO.savePrescriptionItem(item);
    }

    // =====================================================
    // GET PRESCRIPTION
    // =====================================================

    public PrescriptionDTO getPrescriptionByConsultationId(
            int consultationId) {

        if (consultationId <= 0) {
            return null;
        }

        return prescriptionDAO
                .getPrescriptionByConsultationId(
                        consultationId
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