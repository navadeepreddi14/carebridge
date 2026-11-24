package com.carebridge.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.carebridge.dto.PatientDTO;
import com.carebridge.util.DBConnection;

public class PatientDAO {

    // =====================================================
    // GET PATIENT BY USER ID
    // =====================================================

    public PatientDTO getPatientByUserId(int userId) {

        String sql =
                "SELECT patient_id, user_id, date_of_birth, gender, " +
                "blood_group, address " +
                "FROM patients WHERE user_id = ?";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    PatientDTO patient = new PatientDTO();

                    patient.setPatientId(
                            rs.getInt("patient_id"));

                    patient.setUserId(
                            rs.getInt("user_id"));

                    patient.setDateOfBirth(
                            rs.getString("date_of_birth"));

                    patient.setGender(
                            rs.getString("gender"));

                    patient.setBloodGroup(
                            rs.getString("blood_group"));

                    patient.setAddress(
                            rs.getString("address"));

                    return patient;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }


    // =====================================================
    // GET PATIENT BY PATIENT ID
    // =====================================================

    public PatientDTO getPatientByPatientId(int patientId) {

        String sql =
                "SELECT p.patient_id, p.user_id, " +
                "u.first_name, u.last_name, u.email, u.phone, " +
                "p.date_of_birth, p.gender, p.blood_group, p.address " +
                "FROM patients p " +
                "INNER JOIN users u ON p.user_id = u.user_id " +
                "WHERE p.patient_id = ?";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setInt(1, patientId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    PatientDTO patient = new PatientDTO();

                    patient.setPatientId(
                            rs.getInt("patient_id"));

                    patient.setUserId(
                            rs.getInt("user_id"));

                    String firstName =
                            rs.getString("first_name");

                    String lastName =
                            rs.getString("last_name");

                    String fullName = firstName;

                    if (lastName != null &&
                        !lastName.trim().isEmpty()) {

                        fullName =
                                firstName + " " + lastName;
                    }

                    patient.setFullName(fullName);

                    patient.setEmail(
                            rs.getString("email"));

                    patient.setPhone(
                            rs.getString("phone"));

                    patient.setDateOfBirth(
                            rs.getString("date_of_birth"));

                    patient.setGender(
                            rs.getString("gender"));

                    patient.setBloodGroup(
                            rs.getString("blood_group"));

                    patient.setAddress(
                            rs.getString("address"));

                    return patient;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }


    // =====================================================
    // GET ALL PATIENTS
    // ADMIN PATIENT MANAGEMENT
    // =====================================================

    public List<PatientDTO> getAllPatients() {

        List<PatientDTO> patients =
                new ArrayList<>();

        String sql =
                "SELECT p.patient_id, p.user_id, " +
                "u.first_name, u.last_name, u.email, u.phone, " +
                "p.date_of_birth, p.gender, p.blood_group, p.address " +
                "FROM patients p " +
                "INNER JOIN users u ON p.user_id = u.user_id " +
                "ORDER BY p.patient_id DESC";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()
        ) {

            while (rs.next()) {

                PatientDTO patient =
                        new PatientDTO();

                patient.setPatientId(
                        rs.getInt("patient_id"));

                patient.setUserId(
                        rs.getInt("user_id"));

                String firstName =
                        rs.getString("first_name");

                String lastName =
                        rs.getString("last_name");

                String fullName =
                        firstName;

                if (lastName != null &&
                    !lastName.trim().isEmpty()) {

                    fullName =
                            firstName + " " + lastName;
                }

                patient.setFullName(fullName);

                patient.setEmail(
                        rs.getString("email"));

                patient.setPhone(
                        rs.getString("phone"));

                patient.setDateOfBirth(
                        rs.getString("date_of_birth"));

                patient.setGender(
                        rs.getString("gender"));

                patient.setBloodGroup(
                        rs.getString("blood_group"));

                patient.setAddress(
                        rs.getString("address"));

                patients.add(patient);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return patients;
    }


    // =====================================================
    // UPDATE PATIENT
    // UPDATES USERS + PATIENTS TABLES
    // =====================================================

    public boolean updatePatient(PatientDTO patient) {

        Connection con = null;

        try {

            con = DBConnection.getConnection();

            con.setAutoCommit(false);


            // =================================================
            // UPDATE USERS TABLE
            // =================================================

            String userSql =
                    "UPDATE users " +
                    "SET first_name = ?, " +
                    "email = ?, " +
                    "phone = ? " +
                    "WHERE user_id = ?";

            try (PreparedStatement ps =
                    con.prepareStatement(userSql)) {

                ps.setString(
                        1,
                        patient.getFullName());

                ps.setString(
                        2,
                        patient.getEmail());

                ps.setString(
                        3,
                        patient.getPhone());

                ps.setInt(
                        4,
                        patient.getUserId());

                ps.executeUpdate();
            }


            // =================================================
            // UPDATE PATIENTS TABLE
            // =================================================

            String patientSql =
                    "UPDATE patients " +
                    "SET date_of_birth = ?, " +
                    "gender = ?, " +
                    "blood_group = ?, " +
                    "address = ? " +
                    "WHERE patient_id = ?";

            try (PreparedStatement ps =
                    con.prepareStatement(patientSql)) {

                ps.setString(
                        1,
                        patient.getDateOfBirth());

                ps.setString(
                        2,
                        patient.getGender());

                ps.setString(
                        3,
                        patient.getBloodGroup());

                ps.setString(
                        4,
                        patient.getAddress());

                ps.setInt(
                        5,
                        patient.getPatientId());

                ps.executeUpdate();
            }


            // =================================================
            // COMMIT
            // =================================================

            con.commit();

            System.out.println(
                    "PATIENT PROFILE UPDATED SUCCESSFULLY");

            return true;

        } catch (Exception e) {

            e.printStackTrace();

            if (con != null) {

                try {
                    con.rollback();
                } catch (Exception rollbackException) {
                    rollbackException.printStackTrace();
                }
            }

        } finally {

            if (con != null) {

                try {

                    con.setAutoCommit(true);
                    con.close();

                } catch (Exception closeException) {
                    closeException.printStackTrace();
                }
            }
        }

        return false;
    }


    // =====================================================
    // DELETE PATIENT
    // ADMIN PATIENT MANAGEMENT
    // =====================================================

    public boolean deletePatient(int patientId) {

        Connection con = null;

        try {

            con = DBConnection.getConnection();

            con.setAutoCommit(false);


            // =================================================
            // GET USER ID
            // =================================================

            int userId = 0;

            String getUserSql =
                    "SELECT user_id " +
                    "FROM patients " +
                    "WHERE patient_id = ?";

            try (PreparedStatement ps =
                    con.prepareStatement(getUserSql)) {

                ps.setInt(1, patientId);

                try (ResultSet rs =
                        ps.executeQuery()) {

                    if (rs.next()) {

                        userId =
                                rs.getInt("user_id");

                    } else {

                        return false;
                    }
                }
            }


            // =================================================
            // DELETE PATIENT
            // =================================================

            String patientSql =
                    "DELETE FROM patients " +
                    "WHERE patient_id = ?";

            try (PreparedStatement ps =
                    con.prepareStatement(patientSql)) {

                ps.setInt(1, patientId);

                ps.executeUpdate();
            }


            // =================================================
            // DELETE USER
            // =================================================

            String userSql =
                    "DELETE FROM users " +
                    "WHERE user_id = ?";

            try (PreparedStatement ps =
                    con.prepareStatement(userSql)) {

                ps.setInt(1, userId);

                ps.executeUpdate();
            }


            // =================================================
            // COMMIT
            // =================================================

            con.commit();

            System.out.println(
                    "PATIENT DELETED SUCCESSFULLY");

            return true;

        } catch (Exception e) {

            e.printStackTrace();

            if (con != null) {

                try {
                    con.rollback();
                } catch (Exception rollbackException) {
                    rollbackException.printStackTrace();
                }
            }

        } finally {

            if (con != null) {

                try {

                    con.setAutoCommit(true);
                    con.close();

                } catch (Exception closeException) {
                    closeException.printStackTrace();
                }
            }
        }

        return false;
    }
}