package com.carebridge.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.carebridge.dto.PrescriptionDTO;
import com.carebridge.dto.PrescriptionItemDTO;
import com.carebridge.util.DBConnection;

public class PrescriptionDAO {

    // =====================================================
    // SAVE / UPDATE PRESCRIPTION
    // =====================================================

    public int savePrescription(PrescriptionDTO prescription) {

        String checkSql =
                "SELECT prescription_id " +
                "FROM prescriptions " +
                "WHERE consultation_id = ?";

        String updateSql =
                "UPDATE prescriptions " +
                "SET patient_id = ?, " +
                "doctor_id = ?, " +
                "notes = ? " +
                "WHERE prescription_id = ?";

        String insertSql =
                "INSERT INTO prescriptions " +
                "(consultation_id, patient_id, doctor_id, notes) " +
                "VALUES (?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection()) {

            // Check existing prescription
            try (PreparedStatement checkPs =
                    con.prepareStatement(checkSql)) {

                checkPs.setInt(
                        1,
                        prescription.getConsultationId()
                );

                ResultSet rs =
                        checkPs.executeQuery();

                // =========================================
                // EXISTING PRESCRIPTION
                // =========================================

                if (rs.next()) {

                    int prescriptionId =
                            rs.getInt("prescription_id");

                    try (PreparedStatement updatePs =
                            con.prepareStatement(updateSql)) {

                        updatePs.setInt(
                                1,
                                prescription.getPatientId()
                        );

                        updatePs.setInt(
                                2,
                                prescription.getDoctorId()
                        );

                        updatePs.setString(
                                3,
                                prescription.getNotes()
                        );

                        updatePs.setInt(
                                4,
                                prescriptionId
                        );

                        int rows =
                                updatePs.executeUpdate();

                        if (rows > 0) {

                            System.out.println(
                                    "PRESCRIPTION UPDATED SUCCESSFULLY"
                            );

                            return prescriptionId;
                        }
                    }

                    return 0;
                }
            }

            // =============================================
            // NEW PRESCRIPTION
            // =============================================

            try (PreparedStatement insertPs =
                    con.prepareStatement(
                            insertSql,
                            Statement.RETURN_GENERATED_KEYS
                    )) {

                insertPs.setInt(
                        1,
                        prescription.getConsultationId()
                );

                insertPs.setInt(
                        2,
                        prescription.getPatientId()
                );

                insertPs.setInt(
                        3,
                        prescription.getDoctorId()
                );

                insertPs.setString(
                        4,
                        prescription.getNotes()
                );

                int rows =
                        insertPs.executeUpdate();

                if (rows > 0) {

                    ResultSet rs =
                            insertPs.getGeneratedKeys();

                    if (rs.next()) {

                        int prescriptionId =
                                rs.getInt(1);

                        System.out.println(
                                "PRESCRIPTION SAVED SUCCESSFULLY"
                        );

                        return prescriptionId;
                    }
                }
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return 0;
    }


    // =====================================================
    // SAVE PRESCRIPTION ITEM
    // =====================================================

    public boolean savePrescriptionItem(
            PrescriptionItemDTO item) {

        String sql =
                "INSERT INTO prescription_items " +
                "(prescription_id, medicine_name, dosage, " +
                "frequency, duration, instructions) " +
                "VALUES (?, ?, ?, ?, ?, ?)";

        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql)
        ) {

            ps.setInt(
                    1,
                    item.getPrescriptionId()
            );

            ps.setString(
                    2,
                    item.getMedicineName()
            );

            ps.setString(
                    3,
                    item.getDosage()
            );

            ps.setString(
                    4,
                    item.getFrequency()
            );

            ps.setString(
                    5,
                    item.getDuration()
            );

            ps.setString(
                    6,
                    item.getInstructions()
            );

            return ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

            return false;
        }
    }


    // =====================================================
    // GET PRESCRIPTION
    // =====================================================

    public PrescriptionDTO getPrescriptionByConsultationId(
            int consultationId) {

        String sql =
                "SELECT " +
                "prescription_id, " +
                "consultation_id, " +
                "patient_id, " +
                "doctor_id, " +
                "prescription_date, " +
                "notes, " +
                "created_at " +
                "FROM prescriptions " +
                "WHERE consultation_id = ?";

        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql)
        ) {

            ps.setInt(
                    1,
                    consultationId
            );

            ResultSet rs =
                    ps.executeQuery();

            if (rs.next()) {

                PrescriptionDTO prescription =
                        new PrescriptionDTO();

                prescription.setPrescriptionId(
                        rs.getInt("prescription_id")
                );

                prescription.setConsultationId(
                        rs.getInt("consultation_id")
                );

                prescription.setPatientId(
                        rs.getInt("patient_id")
                );

                prescription.setDoctorId(
                        rs.getInt("doctor_id")
                );

                prescription.setPrescriptionDate(
                        rs.getString("prescription_date")
                );

                prescription.setNotes(
                        rs.getString("notes")
                );

                prescription.setCreatedAt(
                        rs.getString("created_at")
                );

                return prescription;
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return null;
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