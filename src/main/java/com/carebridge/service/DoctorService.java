package com.carebridge.service;

import java.util.List;

import com.carebridge.dao.DoctorDAO;
import com.carebridge.dto.DoctorDTO;

public class DoctorService {

    private DoctorDAO doctorDAO;

    public DoctorService() {
        doctorDAO = new DoctorDAO();
    }


    // =========================================================
    // SEARCH DOCTORS - PATIENT
    // =========================================================

    public List<DoctorDTO> searchDoctors(String keyword) {

        if (keyword == null) {
            keyword = "";
        }

        return doctorDAO.searchDoctors(keyword);
    }


    // =========================================================
    // GET ALL DOCTORS - ADMIN
    // =========================================================

    public List<DoctorDTO> getAllDoctors() {

        return doctorDAO.getAllDoctors();
    }


    // =========================================================
    // UPDATE DOCTOR - ADMIN
    // =========================================================

    public boolean updateDoctor(DoctorDTO doctor) {

        if (doctor == null) {
            return false;
        }

        if (doctor.getDoctorId() <= 0) {
            return false;
        }

        if (doctor.getSpecialization() == null ||
            doctor.getSpecialization().trim().isEmpty()) {

            return false;
        }

        if (doctor.getQualification() == null ||
            doctor.getQualification().trim().isEmpty()) {

            return false;
        }

        if (doctor.getExperienceYears() < 0) {
            return false;
        }

        if (doctor.getConsultationFee() == null ||
            doctor.getConsultationFee().trim().isEmpty()) {

            return false;
        }

        return doctorDAO.updateDoctor(doctor);
    }


    // =========================================================
    // DELETE DOCTOR - ADMIN
    // =========================================================

    public boolean deleteDoctor(int doctorId) {

        if (doctorId <= 0) {
            return false;
        }

        return doctorDAO.deleteDoctor(doctorId);
    }

}