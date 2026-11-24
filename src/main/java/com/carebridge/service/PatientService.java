package com.carebridge.service;

import java.util.List;

import com.carebridge.dao.PatientDAO;
import com.carebridge.dto.PatientDTO;

public class PatientService {

    private PatientDAO patientDAO;

    public PatientService() {
        patientDAO = new PatientDAO();
    }


    // =====================================================
    // GET PATIENT BY USER ID
    // =====================================================

    public PatientDTO getPatientByUserId(int userId) {

        if (userId <= 0) {
            return null;
        }

        return patientDAO.getPatientByUserId(userId);
    }


    // =====================================================
    // GET PATIENT BY PATIENT ID
    // =====================================================

    public PatientDTO getPatientByPatientId(int patientId) {

        if (patientId <= 0) {
            return null;
        }

        return patientDAO.getPatientByPatientId(patientId);
    }


    // =====================================================
    // GET ALL PATIENTS
    // ADMIN PATIENT MANAGEMENT
    // =====================================================

    public List<PatientDTO> getAllPatients() {

        return patientDAO.getAllPatients();
    }


    // =====================================================
    // UPDATE PATIENT
    // =====================================================

    public boolean updatePatient(PatientDTO patient) {

        if (patient == null) {
            return false;
        }

        if (patient.getPatientId() <= 0) {
            return false;
        }

        if (patient.getUserId() <= 0) {
            return false;
        }

        if (patient.getFullName() == null ||
            patient.getFullName().trim().isEmpty()) {

            return false;
        }

        if (patient.getEmail() == null ||
            patient.getEmail().trim().isEmpty()) {

            return false;
        }

        if (patient.getPhone() == null ||
            patient.getPhone().trim().isEmpty()) {

            return false;
        }

        return patientDAO.updatePatient(patient);
    }


    // =====================================================
    // DELETE PATIENT
    // =====================================================

    public boolean deletePatient(int patientId) {

        if (patientId <= 0) {
            return false;
        }

        return patientDAO.deletePatient(patientId);
    }
}