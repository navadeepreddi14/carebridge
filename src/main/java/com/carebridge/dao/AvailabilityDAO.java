package com.carebridge.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.carebridge.dto.AvailabilityDTO;
import com.carebridge.util.DBConnection;

public class AvailabilityDAO {

    public List<AvailabilityDTO> getAvailableSlots(
            int doctorId) {

        List<AvailabilityDTO> slots =
                new ArrayList<>();

        String sql =
                "SELECT availability_id, doctor_id, " +
                "available_date, start_time, end_time, " +
                "status, reason " +
                "FROM doctor_availability " +
                "WHERE doctor_id = ? " +
                "AND status = 'AVAILABLE' " +
                "AND available_date >= CURDATE() " +
                "ORDER BY available_date ASC, " +
                "start_time ASC";

        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql)
        ) {

            ps.setInt(1, doctorId);

            ResultSet rs =
                    ps.executeQuery();

            while (rs.next()) {

                AvailabilityDTO slot =
                        new AvailabilityDTO();

                slot.setAvailabilityId(
                        rs.getInt("availability_id")
                );

                slot.setDoctorId(
                        rs.getInt("doctor_id")
                );

                slot.setAvailableDate(
                        rs.getString("available_date")
                );

                slot.setStartTime(
                        rs.getString("start_time")
                );

                slot.setEndTime(
                        rs.getString("end_time")
                );

                slot.setStatus(
                        rs.getString("status")
                );

                slot.setReason(
                        rs.getString("reason")
                );

                slots.add(slot);
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return slots;
    }
}