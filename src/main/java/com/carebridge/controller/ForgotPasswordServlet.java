
package com.carebridge.controller;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

import com.carebridge.service.EmailService;
import com.carebridge.service.PasswordResetService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/forgot-password")
public class ForgotPasswordServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private PasswordResetService passwordResetService;
    private EmailService emailService;

    @Override
    public void init() throws ServletException {
        passwordResetService = new PasswordResetService();
        emailService = new EmailService();
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher(
                "/forgot-password.html"
        ).forward(request, response);
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");

        if (email == null || email.isBlank()
                || email.length() > 254) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/forgot-password.html?error=invalid"
            );
            return;
        }

        email = email.trim();

        try {
            String token =
                    passwordResetService.createResetToken(email);

            if (token != null) {

                String resetLink =
                        request.getScheme() + "://"
                        + request.getServerName() + ":"
                        + request.getServerPort()
                        + request.getContextPath()
                        + "/reset-password?token="
                        + URLEncoder.encode(
                                token,
                                StandardCharsets.UTF_8
                        );

                emailService.sendPasswordResetEmail(
                        email,
                        resetLink
                );
            }

        } catch (Exception e) {
            getServletContext().log(
                    "Password reset request failed.", e);
        }

        // Same response whether the email exists or not.
        response.sendRedirect(
                request.getContextPath()
                + "/reset-request-sent.html"
        );
    }
}
