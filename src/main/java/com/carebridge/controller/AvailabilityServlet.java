package com.carebridge.controller;

import java.io.IOException;
import java.util.List;

import com.carebridge.dto.AvailabilityDTO;
import com.carebridge.service.AvailabilityService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/patient/availability")
public class AvailabilityServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private AvailabilityService availabilityService;

    @Override
    public void init() throws ServletException {

        availabilityService =
                new AvailabilityService();

        System.out.println(
                "AVAILABILITY SERVLET INITIALIZED"
        );
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String doctorIdParameter =
                request.getParameter("doctorId");

        if (doctorIdParameter == null ||
            doctorIdParameter.isBlank()) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/patient/doctors.html"
            );

            return;
        }

        int doctorId;

        try {

            doctorId =
                    Integer.parseInt(
                            doctorIdParameter
                    );

        } catch (NumberFormatException e) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/patient/doctors.html"
            );

            return;
        }

        System.out.println(
                "CHECKING AVAILABILITY FOR DOCTOR ID: "
                + doctorId
        );

        List<AvailabilityDTO> availabilities =
                availabilityService
                        .getAvailableSlots(doctorId);

        System.out.println(
                "AVAILABLE SLOTS FOUND: "
                + availabilities.size()
        );

        /*
         * IMPORTANT:
         * availability.jsp expects the attribute
         * name "availabilities".
         */
        request.setAttribute(
                "availabilities",
                availabilities
        );

        request.setAttribute(
                "doctorId",
                doctorId
        );

        request.getRequestDispatcher(
                "/patient/availability.jsp"
        ).forward(request, response);
    }
}