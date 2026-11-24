package com.carebridge.filter;

import java.io.IOException;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebFilter(urlPatterns = {
        "/dashboard",
        "/patient/*",
        "/doctor/*",
        "/admin/*"
})
public class AuthFilter implements Filter {

    @Override
    public void doFilter(
            ServletRequest request,
            ServletResponse response,
            FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req =
                (HttpServletRequest) request;

        HttpServletResponse res =
                (HttpServletResponse) response;

        HttpSession session =
                req.getSession(false);

        String uri =
                req.getRequestURI();

        System.out.println(
                "AUTH FILTER: " + uri
        );


        // =====================================================
        // CHECK LOGIN
        // =====================================================

        if (session == null ||
            session.getAttribute("user") == null) {

            System.out.println(
                    "AUTH FILTER: ACCESS DENIED - NOT LOGGED IN"
            );

            res.sendRedirect(
                    req.getContextPath()
                    + "/login.html"
            );

            return;
        }


        // =====================================================
        // DOCTOR URL
        // =====================================================

        if (uri.contains("/doctor/")) {

            String role =
                    (String) session.getAttribute(
                            "role"
                    );

            Integer doctorId =
                    (Integer) session.getAttribute(
                            "doctorId"
                    );


            if (!"DOCTOR".equalsIgnoreCase(role) ||
                doctorId == null ||
                doctorId <= 0) {

                System.out.println(
                        "AUTH FILTER: DOCTOR ACCESS DENIED"
                );

                res.sendRedirect(
                        req.getContextPath()
                        + "/login.html?error=role"
                );

                return;
            }


            System.out.println(
                    "AUTH FILTER: DOCTOR ACCESS GRANTED"
            );
        }


        // =====================================================
        // PATIENT URL
        // =====================================================

        if (uri.contains("/patient/")) {

            String role =
                    (String) session.getAttribute(
                            "role"
                    );

            Integer patientId =
                    (Integer) session.getAttribute(
                            "patientId"
                    );


            if (!"PATIENT".equalsIgnoreCase(role) ||
                patientId == null ||
                patientId <= 0) {

                System.out.println(
                        "AUTH FILTER: PATIENT ACCESS DENIED"
                );

                res.sendRedirect(
                        req.getContextPath()
                        + "/login.html?error=role"
                );

                return;
            }


            System.out.println(
                    "AUTH FILTER: PATIENT ACCESS GRANTED"
            );
        }


        // =====================================================
        // ACCESS GRANTED
        // =====================================================

        chain.doFilter(
                request,
                response
        );
    }
}