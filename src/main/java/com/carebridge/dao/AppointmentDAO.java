package com.carebridge.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Time;
import java.util.ArrayList;
import java.util.List;

import com.carebridge.dto.AppointmentDTO;
import com.carebridge.util.DBConnection;

public class AppointmentDAO {

    // =====================================================
    // BOOK APPOINTMENT
    // =====================================================

    public boolean bookAppointment(AppointmentDTO appointment) {

        String checkSql =
                "SELECT appointment_id " +
                "FROM appointments " +
                "WHERE doctor_id = ? " +
                "AND availability_id = ? " +
                "AND appointment_date = ? " +
                "AND status IN ('REQUESTED', 'CONFIRMED')";

        String timeSql =
                "SELECT start_time, end_time " +
                "FROM doctor_availability " +
                "WHERE availability_id = ? " +
                "AND doctor_id = ? " +
                "AND available_date = ? " +
                "AND status = 'AVAILABLE'";

        String insertSql =
                "INSERT INTO appointments " +
                "(patient_id, doctor_id, availability_id, " +
                "appointment_date, start_time, end_time, " +
                "status, reason) " +
                "VALUES (?, ?, ?, ?, ?, ?, 'REQUESTED', ?)";

        try (Connection con = DBConnection.getConnection()) {

            // =================================================
            // CHECK EXISTING APPOINTMENT
            // =================================================

            try (PreparedStatement checkPs =
                    con.prepareStatement(checkSql)) {

                checkPs.setInt(1, appointment.getDoctorId());
                checkPs.setInt(2, appointment.getAvailabilityId());
                checkPs.setString(3, appointment.getAppointmentDate());

                try (ResultSet rs = checkPs.executeQuery()) {

                    if (rs.next()) {

                        System.out.println(
                                "SLOT ALREADY BOOKED");

                        return false;
                    }
                }
            }

            // =================================================
            // GET ACTUAL SLOT TIME
            // =================================================

            Time startTime = null;
            Time endTime = null;

            try (PreparedStatement timePs =
                    con.prepareStatement(timeSql)) {

                timePs.setInt(1, appointment.getAvailabilityId());
                timePs.setInt(2, appointment.getDoctorId());
                timePs.setString(3, appointment.getAppointmentDate());

                try (ResultSet rs = timePs.executeQuery()) {

                    if (rs.next()) {

                        startTime =
                                rs.getTime("start_time");

                        endTime =
                                rs.getTime("end_time");

                    } else {

                        System.out.println(
                                "AVAILABLE SLOT NOT FOUND");

                        return false;
                    }
                }
            }

            // =================================================
            // INSERT APPOINTMENT
            // =================================================

            try (PreparedStatement insertPs =
                    con.prepareStatement(insertSql)) {

                insertPs.setInt(
                        1,
                        appointment.getPatientId());

                insertPs.setInt(
                        2,
                        appointment.getDoctorId());

                insertPs.setInt(
                        3,
                        appointment.getAvailabilityId());

                insertPs.setString(
                        4,
                        appointment.getAppointmentDate());

                insertPs.setTime(
                        5,
                        startTime);

                insertPs.setTime(
                        6,
                        endTime);

                insertPs.setString(
                        7,
                        appointment.getReason());

                int rows =
                        insertPs.executeUpdate();

                if (rows > 0) {

                    System.out.println(
                            "APPOINTMENT BOOKED SUCCESSFULLY");

                    return true;
                }
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return false;
    }


    // =====================================================
    // GET APPOINTMENTS BY PATIENT ID
    // =====================================================

    public List<AppointmentDTO> getAppointmentsByPatientId(
            int patientId) {

        List<AppointmentDTO> appointments =
                new ArrayList<>();

        String sql =
                "SELECT " +
                "appointment_id, " +
                "patient_id, " +
                "doctor_id, " +
                "availability_id, " +
                "appointment_date, " +
                "start_time, " +
                "end_time, " +
                "status, " +
                "reason, " +
                "cancellation_reason, " +
                "created_at, " +
                "updated_at " +
                "FROM appointments " +
                "WHERE patient_id = ? " +
                "ORDER BY appointment_date DESC, " +
                "start_time DESC";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setInt(1, patientId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    AppointmentDTO appointment =
                            new AppointmentDTO();

                    appointment.setAppointmentId(
                            rs.getInt("appointment_id"));

                    appointment.setPatientId(
                            rs.getInt("patient_id"));

                    appointment.setDoctorId(
                            rs.getInt("doctor_id"));

                    appointment.setAvailabilityId(
                            rs.getInt("availability_id"));

                    appointment.setAppointmentDate(
                            rs.getString("appointment_date"));

                    appointment.setStartTime(
                            rs.getString("start_time"));

                    appointment.setEndTime(
                            rs.getString("end_time"));

                    appointment.setAppointmentTime(
                            rs.getString("start_time"));

                    appointment.setStatus(
                            rs.getString("status"));

                    appointment.setReason(
                            rs.getString("reason"));

                    appointment.setCancellationReason(
                            rs.getString("cancellation_reason"));

                    appointment.setCreatedAt(
                            rs.getString("created_at"));

                    appointment.setUpdatedAt(
                            rs.getString("updated_at"));

                    appointments.add(appointment);
                }
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return appointments;
    }


    // =====================================================
    // GET APPOINTMENT BY ID
    // =====================================================

    public AppointmentDTO getAppointmentById(
            int appointmentId) {

        String sql =
                "SELECT " +
                "appointment_id, " +
                "patient_id, " +
                "doctor_id, " +
                "availability_id, " +
                "appointment_date, " +
                "start_time, " +
                "end_time, " +
                "status, " +
                "reason, " +
                "cancellation_reason, " +
                "created_at, " +
                "updated_at " +
                "FROM appointments " +
                "WHERE appointment_id = ?";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setInt(1, appointmentId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    AppointmentDTO appointment =
                            new AppointmentDTO();

                    appointment.setAppointmentId(
                            rs.getInt("appointment_id"));

                    appointment.setPatientId(
                            rs.getInt("patient_id"));

                    appointment.setDoctorId(
                            rs.getInt("doctor_id"));

                    appointment.setAvailabilityId(
                            rs.getInt("availability_id"));

                    appointment.setAppointmentDate(
                            rs.getString("appointment_date"));

                    appointment.setStartTime(
                            rs.getString("start_time"));

                    appointment.setEndTime(
                            rs.getString("end_time"));

                    appointment.setAppointmentTime(
                            rs.getString("start_time"));

                    appointment.setStatus(
                            rs.getString("status"));

                    appointment.setReason(
                            rs.getString("reason"));

                    appointment.setCancellationReason(
                            rs.getString("cancellation_reason"));

                    appointment.setCreatedAt(
                            rs.getString("created_at"));

                    appointment.setUpdatedAt(
                            rs.getString("updated_at"));

                    return appointment;
                }
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return null;
    }


    // =====================================================
    // GET ALL APPOINTMENTS FOR ADMIN
    // =====================================================

    public List<AppointmentDTO> getAllAppointmentsForAdmin() {

        List<AppointmentDTO> appointments =
                new ArrayList<>();

        String sql =
                "SELECT " +
                "a.appointment_id, " +
                "a.patient_id, " +
                "a.doctor_id, " +
                "a.availability_id, " +
                "a.appointment_date, " +
                "a.start_time, " +
                "a.end_time, " +
                "a.status, " +
                "a.reason, " +
                "a.cancellation_reason, " +
                "a.created_at, " +
                "a.updated_at, " +

                "CONCAT(pu.first_name, " +
                "CASE " +
                "WHEN pu.last_name IS NOT NULL " +
                "AND pu.last_name <> '' " +
                "THEN CONCAT(' ', pu.last_name) " +
                "ELSE '' END) AS patient_name, " +

                "CONCAT(du.first_name, " +
                "CASE " +
                "WHEN du.last_name IS NOT NULL " +
                "AND du.last_name <> '' " +
                "THEN CONCAT(' ', du.last_name) " +
                "ELSE '' END) AS doctor_name, " +

                "d.specialization AS doctor_specialization " +

                "FROM appointments a " +

                "INNER JOIN patients p " +
                "ON a.patient_id = p.patient_id " +

                "INNER JOIN users pu " +
                "ON p.user_id = pu.user_id " +

                "INNER JOIN doctors d " +
                "ON a.doctor_id = d.doctor_id " +

                "INNER JOIN users du " +
                "ON d.user_id = du.user_id " +

                "ORDER BY a.appointment_date DESC, " +
                "a.start_time DESC";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery()
        ) {

            while (rs.next()) {

                AppointmentDTO appointment =
                        new AppointmentDTO();

                appointment.setAppointmentId(
                        rs.getInt("appointment_id"));

                appointment.setPatientId(
                        rs.getInt("patient_id"));

                appointment.setDoctorId(
                        rs.getInt("doctor_id"));

                appointment.setAvailabilityId(
                        rs.getInt("availability_id"));

                appointment.setAppointmentDate(
                        rs.getString("appointment_date"));

                appointment.setStartTime(
                        rs.getString("start_time"));

                appointment.setEndTime(
                        rs.getString("end_time"));

                appointment.setAppointmentTime(
                        rs.getString("start_time"));

                appointment.setStatus(
                        rs.getString("status"));

                appointment.setReason(
                        rs.getString("reason"));

                appointment.setCancellationReason(
                        rs.getString("cancellation_reason"));

                appointment.setCreatedAt(
                        rs.getString("created_at"));

                appointment.setUpdatedAt(
                        rs.getString("updated_at"));

                // Admin display fields

                appointment.setPatientName(
                        rs.getString("patient_name"));

                appointment.setDoctorName(
                        rs.getString("doctor_name"));

                appointment.setDoctorSpecialization(
                        rs.getString("doctor_specialization"));

                appointments.add(appointment);
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return appointments;
    }


    // =====================================================
    // CANCEL APPOINTMENT
    // =====================================================

    public boolean cancelAppointment(
            int appointmentId,
            int patientId) {

        String sql =
                "UPDATE appointments " +
                "SET status = 'CANCELLED' " +
                "WHERE appointment_id = ? " +
                "AND patient_id = ? " +
                "AND status IN " +
                "('REQUESTED', 'CONFIRMED')";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setInt(1, appointmentId);
            ps.setInt(2, patientId);

            int rows =
                    ps.executeUpdate();

            if (rows > 0) {

                System.out.println(
                        "APPOINTMENT CANCELLED SUCCESSFULLY");

                return true;
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return false;
    }


    // =====================================================
    // MARK APPOINTMENT AS COMPLETED
    // =====================================================

    public boolean markAppointmentCompleted(
            int appointmentId) {

        String sql =
                "UPDATE appointments " +
                "SET status = 'COMPLETED' " +
                "WHERE appointment_id = ? " +
                "AND status = 'CONFIRMED'";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setInt(1, appointmentId);

            int rows =
                    ps.executeUpdate();

            if (rows > 0) {

                System.out.println(
                        "APPOINTMENT MARKED AS COMPLETED");

                return true;
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return false;
    }
}