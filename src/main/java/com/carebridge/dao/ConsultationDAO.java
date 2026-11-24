package com.carebridge.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.carebridge.dto.ConsultationDTO;
import com.carebridge.util.DBConnection;

public class ConsultationDAO {

    // =====================================================
    // SAVE / UPDATE CONSULTATION
    // =====================================================

    public boolean saveConsultation(
            ConsultationDTO consultation) {

        String checkSql =
                "SELECT consultation_id " +
                "FROM consultations " +
                "WHERE appointment_id = ?";

        String updateSql =
                "UPDATE consultations " +
                "SET symptoms = ?, " +
                "diagnosis = ?, " +
                "consultation_notes = ? " +
                "WHERE appointment_id = ?";

        String insertSql =
                "INSERT INTO consultations " +
                "(appointment_id, patient_id, doctor_id, " +
                "symptoms, diagnosis, consultation_notes) " +
                "VALUES (?, ?, ?, ?, ?, ?)";

        try (
            Connection con =
                    DBConnection.getConnection()
        ) {

            // =================================================
            // CHECK WHETHER CONSULTATION ALREADY EXISTS
            // =================================================

            try (
                PreparedStatement checkPs =
                        con.prepareStatement(checkSql)
            ) {

                checkPs.setInt(
                        1,
                        consultation.getAppointmentId()
                );

                ResultSet rs =
                        checkPs.executeQuery();

                // =================================================
                // EXISTING CONSULTATION → UPDATE
                // =================================================

                if (rs.next()) {

                    try (
                        PreparedStatement updatePs =
                                con.prepareStatement(updateSql)
                    ) {

                        updatePs.setString(
                                1,
                                consultation.getSymptoms()
                        );

                        updatePs.setString(
                                2,
                                consultation.getDiagnosis()
                        );

                        updatePs.setString(
                                3,
                                consultation.getConsultationNotes()
                        );

                        updatePs.setInt(
                                4,
                                consultation.getAppointmentId()
                        );

                        int rows =
                                updatePs.executeUpdate();

                        if (rows > 0) {

                            System.out.println(
                                    "CONSULTATION UPDATED SUCCESSFULLY"
                            );

                            return true;
                        }
                    }

                    return false;
                }
            }


            // =================================================
            // NO EXISTING CONSULTATION → INSERT
            // =================================================

            try (
                PreparedStatement insertPs =
                        con.prepareStatement(insertSql)
            ) {

                insertPs.setInt(
                        1,
                        consultation.getAppointmentId()
                );

                insertPs.setInt(
                        2,
                        consultation.getPatientId()
                );

                insertPs.setInt(
                        3,
                        consultation.getDoctorId()
                );

                insertPs.setString(
                        4,
                        consultation.getSymptoms()
                );

                insertPs.setString(
                        5,
                        consultation.getDiagnosis()
                );

                insertPs.setString(
                        6,
                        consultation.getConsultationNotes()
                );

                int rows =
                        insertPs.executeUpdate();

                if (rows > 0) {

                    System.out.println(
                            "CONSULTATION SAVED SUCCESSFULLY"
                    );

                    return true;
                }
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return false;
    }


    // =====================================================
    // GET CONSULTATION BY APPOINTMENT ID
    // =====================================================

    public ConsultationDTO getConsultationByAppointmentId(
            int appointmentId) {

        String sql =
                "SELECT " +
                "consultation_id, " +
                "appointment_id, " +
                "patient_id, " +
                "doctor_id, " +
                "symptoms, " +
                "diagnosis, " +
                "consultation_notes, " +
                "consultation_date, " +
                "created_at, " +
                "updated_at " +
                "FROM consultations " +
                "WHERE appointment_id = ?";

        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql)
        ) {

            ps.setInt(
                    1,
                    appointmentId
            );

            ResultSet rs =
                    ps.executeQuery();

            if (rs.next()) {

                ConsultationDTO consultation =
                        new ConsultationDTO();

                consultation.setConsultationId(
                        rs.getInt(
                                "consultation_id"
                        )
                );

                consultation.setAppointmentId(
                        rs.getInt(
                                "appointment_id"
                        )
                );

                consultation.setPatientId(
                        rs.getInt(
                                "patient_id"
                        )
                );

                consultation.setDoctorId(
                        rs.getInt(
                                "doctor_id"
                        )
                );

                consultation.setSymptoms(
                        rs.getString(
                                "symptoms"
                        )
                );

                consultation.setDiagnosis(
                        rs.getString(
                                "diagnosis"
                        )
                );

                consultation.setConsultationNotes(
                        rs.getString(
                                "consultation_notes"
                        )
                );

                consultation.setConsultationDate(
                        rs.getString(
                                "consultation_date"
                        )
                );

                consultation.setCreatedAt(
                        rs.getString(
                                "created_at"
                        )
                );

                consultation.setUpdatedAt(
                        rs.getString(
                                "updated_at"
                        )
                );

                return consultation;
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return null;
    }
}