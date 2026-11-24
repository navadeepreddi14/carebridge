
package com.carebridge.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.carebridge.service.PasswordResetService;

@WebServlet("/reset-password")
public class ResetPasswordServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private PasswordResetService passwordResetService;

    @Override
    public void init() throws ServletException {
        passwordResetService = new PasswordResetService();
    }

    // Display reset password form
    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String token = request.getParameter("token");

        int userId =
                passwordResetService.validateResetToken(token);

        if (userId <= 0) {
            response.setContentType("text/html;charset=UTF-8");
            response.getWriter().println(
                "<h2>Invalid or expired reset link.</h2>" +
                "<a href='" + request.getContextPath() +
                "/forgot-password.html'>Request a new link</a>"
            );
            return;
        }

        request.setAttribute("token", token);

        request.getRequestDispatcher(
                "/reset-password.jsp"
        ).forward(request, response);
    }

    // Process new password
    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String token = request.getParameter("token");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword =
                request.getParameter("confirmPassword");

        if (newPassword == null
                || confirmPassword == null
                || !newPassword.equals(confirmPassword)) {

            response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Passwords do not match."
            );
            return;
        }

        boolean success =
                passwordResetService.resetPassword(
                        token, newPassword
                );

        if (success) {
            response.sendRedirect(
                request.getContextPath()
                + "/login.html?reset=success"
            );
        } else {
            response.setContentType("text/html;charset=UTF-8");
            response.getWriter().println(
                "<h2>Reset link is invalid, expired, or already used.</h2>" +
                "<a href='" + request.getContextPath() +
                "/forgot-password.html'>Try again</a>"
            );
        }
    }
}
