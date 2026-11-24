package com.carebridge.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.carebridge.dto.PrescriptionDTO;
import com.carebridge.dto.PrescriptionItemDTO;
import com.carebridge.util.DBConnection;

public class PatientPrescriptionDAO {

    // =====================================================
    // GET ALL PRESCRIPTIONS FOR PATIENT
    // =====================================================

    public List<PrescriptionDTO> getPrescriptionsByPatientId(
            int patientId) {

        List<PrescriptionDTO> prescriptions =
                new ArrayList<>();

        String sql =
                "SELECT " +
                "p.prescription_id, " +
                "p.consultation_id, " +
                "p.patient_id, " +
                "p.doctor_id, " +
                "p.prescription_date, " +
                "p.notes, " +
                "p.created_at " +
                "FROM prescriptions p " +
                "WHERE p.patient_id = ? " +
                "ORDER BY p.prescription_date DESC";

        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql)
        ) {

            ps.setInt(
                    1,
                    patientId
            );

            ResultSet rs =
                    ps.executeQuery();

            while (rs.next()) {

                PrescriptionDTO prescription =
                        new PrescriptionDTO();

                prescription.setPrescriptionId(
                        rs.getInt(
                                "prescription_id"
                        )
                );

                prescription.setConsultationId(
                        rs.getInt(
                                "consultation_id"
                        )
                );

                prescription.setPatientId(
                        rs.getInt(
                                "patient_id"
                        )
                );

                prescription.setDoctorId(
                        rs.getInt(
                                "doctor_id"
                        )
                );

                prescription.setPrescriptionDate(
                        rs.getString(
                                "prescription_date"
                        )
                );

                prescription.setNotes(
                        rs.getString(
                                "notes"
                        )
                );

                prescription.setCreatedAt(
                        rs.getString(
                                "created_at"
                        )
                );

                prescriptions.add(
                        prescription
                );
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return prescriptions;
    }


    // =====================================================
    // GET PRESCRIPTION ITEMS
    // =====================================================

    public List<PrescriptionItemDTO> getPrescriptionItems(
            int prescriptionId) {

        List<PrescriptionItemDTO> items =
                new ArrayList<>();

        String sql =
                "SELECT " +
                "prescription_item_id, " +
                "prescription_id, " +
                "medicine_name, " +
                "dosage, " +
                "frequency, " +
                "duration, " +
                "instructions, " +
                "created_at " +
                "FROM prescription_items " +
                "WHERE prescription_id = ? " +
                "ORDER BY prescription_item_id";

        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql)
        ) {

            ps.setInt(
                    1,
                    prescriptionId
            );

            ResultSet rs =
                    ps.executeQuery();

            while (rs.next()) {

                PrescriptionItemDTO item =
                        new PrescriptionItemDTO();

                item.setPrescriptionItemId(
                        rs.getInt(
                                "prescription_item_id"
                        )
                );

                item.setPrescriptionId(
                        rs.getInt(
                                "prescription_id"
                        )
                );

                item.setMedicineName(
                        rs.getString(
                                "medicine_name"
                        )
                );

                item.setDosage(
                        rs.getString(
                                "dosage"
                        )
                );

                item.setFrequency(
                        rs.getString(
                                "frequency"
                        )
                );

                item.setDuration(
                        rs.getString(
                                "duration"
                        )
                );

                item.setInstructions(
                        rs.getString(
                                "instructions"
                        )
                );

                item.setCreatedAt(
                        rs.getString(
                                "created_at"
                        )
                );

                items.add(item);
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return items;
    }
}