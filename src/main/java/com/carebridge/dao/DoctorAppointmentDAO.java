package com.carebridge.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.carebridge.dto.AppointmentDTO;
import com.carebridge.util.DBConnection;

public class DoctorAppointmentDAO {

    // =========================================================
    // GET REQUESTED APPOINTMENTS FOR DOCTOR
    // =========================================================

    public List<AppointmentDTO> getRequestedAppointments(
            int doctorId) {

        List<AppointmentDTO> appointments =
                new ArrayList<>();

        String sql =
                "SELECT appointment_id, patient_id, doctor_id, " +
                "availability_id, appointment_date, " +
                "start_time, end_time, reason, status " +
                "FROM appointments " +
                "WHERE doctor_id = ? " +
                "AND status = 'REQUESTED' " +
                "ORDER BY appointment_date ASC, " +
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

                AppointmentDTO appointment =
                        new AppointmentDTO();

                appointment.setAppointmentId(
                        rs.getInt("appointment_id")
                );

                appointment.setPatientId(
                        rs.getInt("patient_id")
                );

                appointment.setDoctorId(
                        rs.getInt("doctor_id")
                );

                appointment.setAvailabilityId(
                        rs.getInt("availability_id")
                );

                appointment.setAppointmentDate(
                        rs.getString("appointment_date")
                );

                appointment.setStartTime(
                        rs.getString("start_time")
                );

                appointment.setEndTime(
                        rs.getString("end_time")
                );

                appointment.setAppointmentTime(
                        rs.getString("start_time")
                );

                appointment.setReason(
                        rs.getString("reason")
                );

                appointment.setStatus(
                        rs.getString("status")
                );

                appointments.add(appointment);
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return appointments;
    }


    // =========================================================
    // GET CONFIRMED APPOINTMENTS FOR DOCTOR
    // =========================================================

    public List<AppointmentDTO> getConfirmedAppointments(
            int doctorId) {

        List<AppointmentDTO> appointments =
                new ArrayList<>();

        String sql =
                "SELECT appointment_id, patient_id, doctor_id, " +
                "availability_id, appointment_date, " +
                "start_time, end_time, reason, status " +
                "FROM appointments " +
                "WHERE doctor_id = ? " +
                "AND status = 'CONFIRMED' " +
                "ORDER BY appointment_date ASC, " +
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

                AppointmentDTO appointment =
                        new AppointmentDTO();

                appointment.setAppointmentId(
                        rs.getInt("appointment_id")
                );

                appointment.setPatientId(
                        rs.getInt("patient_id")
                );

                appointment.setDoctorId(
                        rs.getInt("doctor_id")
                );

                appointment.setAvailabilityId(
                        rs.getInt("availability_id")
                );

                appointment.setAppointmentDate(
                        rs.getString("appointment_date")
                );

                appointment.setStartTime(
                        rs.getString("start_time")
                );

                appointment.setEndTime(
                        rs.getString("end_time")
                );

                appointment.setAppointmentTime(
                        rs.getString("start_time")
                );

                appointment.setReason(
                        rs.getString("reason")
                );

                appointment.setStatus(
                        rs.getString("status")
                );

                appointments.add(appointment);
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return appointments;
    }


    // =========================================================
    // CONFIRM APPOINTMENT
    // =========================================================

    public boolean confirmAppointment(
            int appointmentId,
            int doctorId) {

        String sql =
                "UPDATE appointments " +
                "SET status = 'CONFIRMED' " +
                "WHERE appointment_id = ? " +
                "AND doctor_id = ? " +
                "AND status = 'REQUESTED'";

        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql)
        ) {

            ps.setInt(1, appointmentId);

            ps.setInt(2, doctorId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

            return false;
        }
    }


    // =========================================================
    // REJECT APPOINTMENT
    // =========================================================

    public boolean rejectAppointment(
            int appointmentId,
            int doctorId) {

        String sql =
                "UPDATE appointments " +
                "SET status = 'REJECTED' " +
                "WHERE appointment_id = ? " +
                "AND doctor_id = ? " +
                "AND status = 'REQUESTED'";

        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql)
        ) {

            ps.setInt(1, appointmentId);

            ps.setInt(2, doctorId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

            return false;
        }
    }
}