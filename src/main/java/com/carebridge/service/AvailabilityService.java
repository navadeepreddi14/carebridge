package com.carebridge.service;

import java.util.List;

import com.carebridge.dao.AvailabilityDAO;
import com.carebridge.dto.AvailabilityDTO;

public class AvailabilityService {

    private AvailabilityDAO availabilityDAO;

    public AvailabilityService() {
        availabilityDAO = new AvailabilityDAO();
    }

    public List<AvailabilityDTO> getAvailableSlots(
            int doctorId) {

        if (doctorId <= 0) {
            return List.of();
        }

        return availabilityDAO
                .getAvailableSlots(doctorId);
    }
}