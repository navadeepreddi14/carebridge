
package com.carebridge.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Date;
import java.sql.Time;
import java.util.ArrayList;
import java.util.List;
import java.time.LocalDate;
import java.time.LocalTime;

import com.carebridge.dto.AvailabilityDTO;
import com.carebridge.util.DBConnection;

public class DoctorAvailabilityDAO {

    // 1. Get all availability slots for a doctor
    public List<AvailabilityDTO> getAvailabilityByDoctor(int doctorId) {

        List<AvailabilityDTO> availabilities = new ArrayList<>();

        String sql =
            "SELECT availability_id, doctor_id, available_date, " +
            "start_time, end_time, status, reason " +
            "FROM doctor_availability " +
            "WHERE doctor_id = ? " +
            "ORDER BY available_date DESC, start_time ASC";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {
            ps.setInt(1, doctorId);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {

                    AvailabilityDTO availability = new AvailabilityDTO();

                    availability.setAvailabilityId(
                        rs.getInt("availability_id"));

                    availability.setDoctorId(
                        rs.getInt("doctor_id"));

                    availability.setAvailableDate(
                        rs.getString("available_date"));

                    availability.setStartTime(
                        rs.getString("start_time"));

                    availability.setEndTime(
                        rs.getString("end_time"));

                    availability.setStatus(
                        rs.getString("status"));

                    availability.setReason(
                        rs.getString("reason"));

                    availabilities.add(availability);
                }
            }

        } catch (Exception e) {
            System.err.println("Error fetching doctor availability:");
            e.printStackTrace();
        }

        return availabilities;
    }

    // 2. Add a new availability slot
    public boolean addAvailability(AvailabilityDTO availability) {

        if (!isValidSlot(availability)) {
            System.err.println("Cannot add availability: Invalid slot data.");
            return false;
        }

        String sql =
            "INSERT INTO doctor_availability " +
            "(doctor_id, available_date, start_time, end_time, status, reason) " +
            "VALUES (?, ?, ?, ?, ?, ?)";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {
            ps.setInt(1, availability.getDoctorId());

            ps.setDate(2, Date.valueOf(
                availability.getAvailableDate()));

            ps.setTime(3, Time.valueOf(
                normalizeTime(availability.getStartTime())));

            ps.setTime(4, Time.valueOf(
                normalizeTime(availability.getEndTime())));

            ps.setString(5, availability.getStatus());
            ps.setString(6, availability.getReason());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            System.err.println("Error adding availability:");
            e.printStackTrace();
            return false;
        }
    }

    // 3. Update a future availability slot without linked appointments
    public boolean updateAvailability(AvailabilityDTO availability) {

        if (!isValidSlot(availability)) {
            System.err.println("Cannot update availability: Invalid slot data.");
            return false;
        }

        String sql =
            "UPDATE doctor_availability da " +
            "SET da.available_date = ?, " +
            "    da.start_time = ?, " +
            "    da.end_time = ?, " +
            "    da.status = ?, " +
            "    da.reason = ? " +
            "WHERE da.availability_id = ? " +
            "AND da.doctor_id = ? " +
            "AND da.available_date >= CURDATE() " +
            "AND NOT EXISTS ( " +
            "    SELECT 1 FROM appointments a " +
            "    WHERE a.availability_id = da.availability_id " +
            ")";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {
            ps.setDate(1, Date.valueOf(
                availability.getAvailableDate()));

            ps.setTime(2, Time.valueOf(
                normalizeTime(availability.getStartTime())));

            ps.setTime(3, Time.valueOf(
                normalizeTime(availability.getEndTime())));

            ps.setString(4, availability.getStatus());
            ps.setString(5, availability.getReason());

            ps.setInt(6, availability.getAvailabilityId());
            ps.setInt(7, availability.getDoctorId());

            int rowsUpdated = ps.executeUpdate();

            if (rowsUpdated == 0) {
                System.err.println(
                    "Availability update failed. Check slot ID, doctor ID, " +
                    "past-date restrictions, or linked appointments.");
            }

            return rowsUpdated > 0;

        } catch (Exception e) {
            System.err.println("Error updating availability:");
            e.printStackTrace();
            return false;
        }
    }

    // 4. Delete a future availability slot without linked appointments
    public boolean deleteAvailability(int availabilityId, int doctorId) {

        String sql =
            "DELETE FROM doctor_availability " +
            "WHERE availability_id = ? " +
            "AND doctor_id = ? " +
            "AND available_date >= CURDATE() " +
            "AND NOT EXISTS ( " +
            "    SELECT 1 FROM appointments a " +
            "    WHERE a.availability_id = doctor_availability.availability_id " +
            ")";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {
            ps.setInt(1, availabilityId);
            ps.setInt(2, doctorId);

            int rowsDeleted = ps.executeUpdate();

            if (rowsDeleted > 0) {
                System.out.println(
                    "Availability slot deleted successfully. ID: "
                    + availabilityId);
                return true;
            }

            System.err.println(
                "Slot not deleted. It may be in the past, linked to an " +
                "appointment, or does not belong to this doctor.");

            return false;

        } catch (Exception e) {
            System.err.println("Error deleting availability:");
            e.printStackTrace();
            return false;
        }
    }

    // 5. Delete unused slots or mark appointment-linked slots UNAVAILABLE
    public boolean deleteOrMarkUnavailable(
            int availabilityId, int doctorId) {

        String checkSql =
            "SELECT available_date, status " +
            "FROM doctor_availability " +
            "WHERE availability_id = ? AND doctor_id = ?";

        String appointmentSql =
            "SELECT COUNT(*) FROM appointments " +
            "WHERE availability_id = ?";

        String updateSql =
            "UPDATE doctor_availability " +
            "SET status = 'UNAVAILABLE' " +
            "WHERE availability_id = ? AND doctor_id = ?";

        try (Connection con = DBConnection.getConnection()) {

            con.setAutoCommit(false);

            try {
                Date slotDate;
                String status;

                // Check whether the slot belongs to this doctor
                try (PreparedStatement ps =
                        con.prepareStatement(checkSql)) {

                    ps.setInt(1, availabilityId);
                    ps.setInt(2, doctorId);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (!rs.next()) {
                            con.rollback();
                            return false;
                        }

                        slotDate = rs.getDate("available_date");
                        status = rs.getString("status");
                    }
                }

                // Do not modify past slots
                if (slotDate.toLocalDate().isBefore(LocalDate.now())) {
                    con.rollback();
                    System.err.println("Cannot modify a past availability slot.");
                    return false;
                }

                int appointmentCount;

                // Check linked appointments
                try (PreparedStatement ps =
                        con.prepareStatement(appointmentSql)) {

                    ps.setInt(1, availabilityId);

                    try (ResultSet rs = ps.executeQuery()) {
                        rs.next();
                        appointmentCount = rs.getInt(1);
                    }
                }

                if (appointmentCount > 0) {

                    // Appointments exist: preserve them and disable the slot
                    if ("UNAVAILABLE".equalsIgnoreCase(status)) {
                        con.commit();
                        return true;
                    }

                    try (PreparedStatement ps =
                            con.prepareStatement(updateSql)) {

                        ps.setInt(1, availabilityId);
                        ps.setInt(2, doctorId);

                        int rowsUpdated = ps.executeUpdate();

                        if (rowsUpdated > 0) {
                            con.commit();

                            System.out.println(
                                "Slot marked UNAVAILABLE. ID: "
                                + availabilityId);

                            return true;
                        }
                    }

                    con.rollback();
                    return false;
                }

                // No appointments: delete the slot using the existing method.
                con.commit();

                return deleteAvailability(availabilityId, doctorId);

            } catch (Exception e) {
                con.rollback();
                throw e;

            } finally {
                con.setAutoCommit(true);
            }

        } catch (Exception e) {
            System.err.println(
                "Error processing availability ID: " + availabilityId);
            e.printStackTrace();
            return false;
        }
    }

    // 6. Validate date, time and status
    private boolean isValidSlot(AvailabilityDTO availability) {

        if (availability == null
                || availability.getDoctorId() <= 0
                || availability.getAvailableDate() == null
                || availability.getStartTime() == null
                || availability.getEndTime() == null
                || availability.getStatus() == null) {
            return false;
        }

        try {
            LocalDate date = LocalDate.parse(
                availability.getAvailableDate());

            LocalTime start = LocalTime.parse(
                normalizeTime(availability.getStartTime()));

            LocalTime end = LocalTime.parse(
                normalizeTime(availability.getEndTime()));

            String status = availability.getStatus();

            return !date.isBefore(LocalDate.now())
                && start.isBefore(end)
                && ("AVAILABLE".equals(status)
                    || "UNAVAILABLE".equals(status)
                    || "LEAVE".equals(status));

        } catch (Exception e) {
            return false;
        }
    }

    // 7. Accept HH:mm and HH:mm:ss time formats
    private String normalizeTime(String time) {

        if (time == null) {
            return null;
        }

        return time.length() == 5 ? time + ":00" : time;
    }
}
