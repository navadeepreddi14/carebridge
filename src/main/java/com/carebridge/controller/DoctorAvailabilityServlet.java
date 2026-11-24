
package com.carebridge.controller;

import java.io.IOException;
import java.util.List;

import com.carebridge.dto.AvailabilityDTO;
import com.carebridge.service.DoctorAvailabilityService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/doctor/availability")
public class DoctorAvailabilityServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private DoctorAvailabilityService availabilityService;

    @Override
    public void init() throws ServletException {
        availabilityService = new DoctorAvailabilityService();
        System.out.println("DOCTOR AVAILABILITY SERVLET INITIALIZED");
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(
                request.getContextPath() + "/login.html"
            );
            return;
        }

        String role = (String) session.getAttribute("role");
        Integer doctorId = (Integer) session.getAttribute("doctorId");

        if (!"DOCTOR".equalsIgnoreCase(role)
                || doctorId == null || doctorId <= 0) {

            response.sendRedirect(
                request.getContextPath() + "/login.html?error=doctor"
            );
            return;
        }

        try {
            List<AvailabilityDTO> availabilities =
                availabilityService.getAvailabilityByDoctor(doctorId);

            request.setAttribute("availabilities", availabilities);
            request.setAttribute("doctorId", doctorId);

            request.getRequestDispatcher(
                "/doctor/availability.jsp"
            ).forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();

            response.sendError(
                HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                "Unable to load doctor availability."
            );
        }
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect(
                request.getContextPath() + "/login.html"
            );
            return;
        }

        String role = (String) session.getAttribute("role");
        Integer doctorId = (Integer) session.getAttribute("doctorId");

        if (!"DOCTOR".equalsIgnoreCase(role)
                || doctorId == null || doctorId <= 0) {

            response.sendRedirect(
                request.getContextPath() + "/login.html?error=doctor"
            );
            return;
        }

        String action = request.getParameter("action");
        boolean success = false;

        try {

            if ("add".equals(action)) {

                AvailabilityDTO availability = readAvailability(request);
                availability.setDoctorId(doctorId);

                success = availabilityService.addAvailability(
                    availability
                );

            } else if ("update".equals(action)) {

                AvailabilityDTO availability = readAvailability(request);
                availability.setDoctorId(doctorId);

                int availabilityId = Integer.parseInt(
                    request.getParameter("availabilityId")
                );

                availability.setAvailabilityId(availabilityId);

                success = availabilityService.updateAvailability(
                    availability
                );

            } else if ("delete".equals(action)) {

                int availabilityId = Integer.parseInt(
                    request.getParameter("availabilityId")
                );

                System.out.println(
                    "Processing availability ID: " + availabilityId
                    + ", doctor ID: " + doctorId
                );

                success =
                    availabilityService.deleteOrMarkUnavailable(
                        availabilityId,
                        doctorId
                    );

                System.out.println(
                    "Availability operation result: " + success
                );

            } else {

                response.sendRedirect(
                    request.getContextPath()
                    + "/doctor/availability?error=action"
                );
                return;
            }

        } catch (NumberFormatException e) {

            e.printStackTrace();

            response.sendRedirect(
                request.getContextPath()
                + "/doctor/availability?error=invalidInput"
            );
            return;

        } catch (Exception e) {

            e.printStackTrace();

            response.sendRedirect(
                request.getContextPath()
                + "/doctor/availability?error=true"
            );
            return;
        }

        String result = success ? "success" : "error";

        response.sendRedirect(
            request.getContextPath()
            + "/doctor/availability?result=" + result
        );
    }

    private AvailabilityDTO readAvailability(
            HttpServletRequest request) {

        AvailabilityDTO availability = new AvailabilityDTO();

        availability.setAvailableDate(
            request.getParameter("availableDate")
        );

        availability.setStartTime(
            request.getParameter("startTime")
        );

        availability.setEndTime(
            request.getParameter("endTime")
        );

        availability.setStatus(
            request.getParameter("status")
        );

        availability.setReason(
            request.getParameter("reason")
        );

        return availability;
    }
}
