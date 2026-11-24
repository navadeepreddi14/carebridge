package com.carebridge.controller;

import java.io.IOException;
import java.util.List;

import com.carebridge.dto.DoctorDTO;
import com.carebridge.service.DoctorService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/patient/doctors")
public class DoctorSearchServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private DoctorService doctorService;

    @Override
    public void init() throws ServletException {
        doctorService = new DoctorService();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String keyword =
                request.getParameter("keyword");

        List<DoctorDTO> doctors =
                doctorService.searchDoctors(keyword);

        request.setAttribute("doctors", doctors);

        request.getRequestDispatcher(
                "/patient/doctors.jsp"
        ).forward(request, response);
    }
}