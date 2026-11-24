package com.carebridge.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.carebridge.dto.DoctorDTO;
import com.carebridge.util.DBConnection;

public class DoctorDAO {

    // =========================================================
    // SEARCH DOCTORS - PATIENT
    // =========================================================

    public List<DoctorDTO> searchDoctors(String keyword) {

        List<DoctorDTO> doctors =
                new ArrayList<>();

        String sql =
                "SELECT d.*, " +
                "CONCAT(u.first_name, ' ', " +
                "COALESCE(u.last_name, '')) AS full_name, " +
                "u.email, u.phone " +
                "FROM doctors d " +
                "JOIN users u ON d.user_id = u.user_id " +
                "WHERE (CONCAT(u.first_name, ' ', " +
                "COALESCE(u.last_name, '')) LIKE ? " +
                "OR d.specialization LIKE ?) " +
                "AND d.is_available = 1";

        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql)
        ) {

            String search =
                    "%" + keyword + "%";

            ps.setString(1, search);
            ps.setString(2, search);

            ResultSet rs =
                    ps.executeQuery();

            while (rs.next()) {

                DoctorDTO doctor =
                        new DoctorDTO();

                doctor.setDoctorId(
                        rs.getInt("doctor_id")
                );

                doctor.setUserId(
                        rs.getInt("user_id")
                );

                doctor.setDepartmentId(
                        rs.getInt("department_id")
                );

                doctor.setFullName(
                        rs.getString("full_name")
                );

                doctor.setEmail(
                        rs.getString("email")
                );

                doctor.setPhone(
                        rs.getString("phone")
                );

                doctor.setSpecialization(
                        rs.getString("specialization")
                );

                doctor.setQualification(
                        rs.getString("qualification")
                );

                doctor.setExperienceYears(
                        rs.getInt("experience_years")
                );

                doctor.setConsultationFee(
                        rs.getString("consultation_fee")
                );

                doctors.add(doctor);
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return doctors;
    }


    // =========================================================
    // GET ALL DOCTORS - ADMIN
    // =========================================================

    public List<DoctorDTO> getAllDoctors() {

        List<DoctorDTO> doctors =
                new ArrayList<>();

        String sql =
                "SELECT " +
                "d.doctor_id, " +
                "d.user_id, " +
                "d.department_id, " +
                "d.specialization, " +
                "d.qualification, " +
                "d.experience_years, " +
                "d.consultation_fee, " +
                "d.license_number, " +
                "d.is_available, " +
                "CONCAT(u.first_name, ' ', " +
                "COALESCE(u.last_name, '')) AS full_name, " +
                "u.email, " +
                "u.phone " +
                "FROM doctors d " +
                "JOIN users u " +
                "ON d.user_id = u.user_id " +
                "ORDER BY d.doctor_id DESC";

        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ResultSet rs =
                    ps.executeQuery()
        ) {

            while (rs.next()) {

                DoctorDTO doctor =
                        new DoctorDTO();

                doctor.setDoctorId(
                        rs.getInt("doctor_id")
                );

                doctor.setUserId(
                        rs.getInt("user_id")
                );

                doctor.setDepartmentId(
                        rs.getInt("department_id")
                );

                doctor.setFullName(
                        rs.getString("full_name")
                );

                doctor.setEmail(
                        rs.getString("email")
                );

                doctor.setPhone(
                        rs.getString("phone")
                );

                doctor.setSpecialization(
                        rs.getString("specialization")
                );

                doctor.setQualification(
                        rs.getString("qualification")
                );

                doctor.setExperienceYears(
                        rs.getInt("experience_years")
                );

                doctor.setConsultationFee(
                        rs.getString("consultation_fee")
                );

                doctors.add(doctor);
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return doctors;
    }


    // =========================================================
    // UPDATE DOCTOR - ADMIN
    // =========================================================

    public boolean updateDoctor(DoctorDTO doctor) {

        String sql =
                "UPDATE doctors " +
                "SET department_id = ?, " +
                "specialization = ?, " +
                "qualification = ?, " +
                "experience_years = ?, " +
                "consultation_fee = ? " +
                "WHERE doctor_id = ?";

        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql)
        ) {

            ps.setInt(
                    1,
                    doctor.getDepartmentId()
            );

            ps.setString(
                    2,
                    doctor.getSpecialization()
            );

            ps.setString(
                    3,
                    doctor.getQualification()
            );

            ps.setInt(
                    4,
                    doctor.getExperienceYears()
            );

            ps.setString(
                    5,
                    doctor.getConsultationFee()
            );

            ps.setInt(
                    6,
                    doctor.getDoctorId()
            );

            int rows =
                    ps.executeUpdate();

            if (rows > 0) {

                System.out.println(
                        "DOCTOR UPDATED SUCCESSFULLY"
                );

                return true;
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return false;
    }


    // =========================================================
    // DELETE DOCTOR - ADMIN
    // =========================================================

    public boolean deleteDoctor(int doctorId) {

        String sql =
                "DELETE FROM doctors " +
                "WHERE doctor_id = ?";

        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql)
        ) {

            ps.setInt(
                    1,
                    doctorId
            );

            int rows =
                    ps.executeUpdate();

            if (rows > 0) {

                System.out.println(
                        "DOCTOR DELETED SUCCESSFULLY"
                );

                return true;
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return false;
    }

}