
package com.carebridge.service;

import java.util.List;

import com.carebridge.dao.DoctorAvailabilityDAO;
import com.carebridge.dto.AvailabilityDTO;

public class DoctorAvailabilityService {

    private final DoctorAvailabilityDAO doctorAvailabilityDAO;

    public DoctorAvailabilityService() {
        doctorAvailabilityDAO = new DoctorAvailabilityDAO();
    }

    // 1. Get all availability slots for a doctor
    public List<AvailabilityDTO> getAvailabilityByDoctor(
            int doctorId) {

        if (doctorId <= 0) {
            throw new IllegalArgumentException(
                "Invalid doctor ID"
            );
        }

        return doctorAvailabilityDAO
                .getAvailabilityByDoctor(doctorId);
    }

    // 2. Add a new availability slot
    public boolean addAvailability(
            AvailabilityDTO availability) {

        if (availability == null ||
                availability.getDoctorId() <= 0) {
            return false;
        }

        return doctorAvailabilityDAO
                .addAvailability(availability);
    }

    // 3. Update an existing availability slot
    public boolean updateAvailability(
            AvailabilityDTO availability) {

        if (availability == null ||
                availability.getAvailabilityId() <= 0 ||
                availability.getDoctorId() <= 0) {
            return false;
        }

        return doctorAvailabilityDAO
                .updateAvailability(availability);
    }

    // 4. Delete an availability slot
    public boolean deleteAvailability(
            int availabilityId,
            int doctorId) {

        if (availabilityId <= 0 || doctorId <= 0) {
            return false;
        }

        return doctorAvailabilityDAO
                .deleteAvailability(
                    availabilityId,
                    doctorId
                );
    }

    // 5. Delete unused slots or mark linked slots UNAVAILABLE
    public boolean deleteOrMarkUnavailable(
            int availabilityId,
            int doctorId) {

        if (availabilityId <= 0 || doctorId <= 0) {
            return false;
        }

        return doctorAvailabilityDAO
                .deleteOrMarkUnavailable(
                    availabilityId,
                    doctorId
                );
    }
}
