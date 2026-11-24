package com.carebridge.controller;

import java.io.IOException;
import java.util.List;

import com.carebridge.dto.UserDTO;
import com.carebridge.service.UserService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin/users")
public class AdminUsersServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserService userService;


    @Override
    public void init() throws ServletException {

        userService = new UserService();
    }


    // =====================================================
    // GET - DISPLAY ALL USERS
    // =====================================================

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // =================================================
        // GET SESSION
        // =================================================

        HttpSession session =
                request.getSession(false);


        // =================================================
        // CHECK LOGIN
        // =================================================

        if (session == null ||
            session.getAttribute("user") == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html"
            );

            return;
        }


        // =================================================
        // CHECK ADMIN ROLE
        // =================================================

        String role =
                (String) session.getAttribute("role");

        if (!"ADMIN".equalsIgnoreCase(role)) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html?error=role"
            );

            return;
        }


        // =================================================
        // GET ALL USERS
        // =================================================

        List<UserDTO> users =
                userService.getAllUsers();


        // =================================================
        // SEND USERS TO JSP
        // =================================================

        request.setAttribute(
                "users",
                users
        );


        // =================================================
        // FORWARD TO JSP
        // =================================================

        request.getRequestDispatcher(
                "/admin/users.jsp"
        ).forward(
                request,
                response
        );
    }


    // =====================================================
    // POST - UPDATE / DELETE USER
    // =====================================================

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // =================================================
        // GET SESSION
        // =================================================

        HttpSession session =
                request.getSession(false);


        // =================================================
        // CHECK LOGIN
        // =================================================

        if (session == null ||
            session.getAttribute("user") == null) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html"
            );

            return;
        }


        // =================================================
        // CHECK ADMIN ROLE
        // =================================================

        String role =
                (String) session.getAttribute("role");

        if (!"ADMIN".equalsIgnoreCase(role)) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/login.html?error=role"
            );

            return;
        }


        // =================================================
        // GET ACTION
        // =================================================

        String action =
                request.getParameter("action");


        // =================================================
        // UPDATE USER
        // =================================================

        if ("update".equalsIgnoreCase(action)) {

            try {

                int userId =
                        Integer.parseInt(
                                request.getParameter("userId")
                        );

                String fullName =
                        request.getParameter("fullName");

                String email =
                        request.getParameter("email");

                String phone =
                        request.getParameter("phone");


                UserDTO user =
                        new UserDTO();

                user.setUserId(userId);
                user.setFullName(fullName);
                user.setEmail(email);
                user.setPhone(phone);


                boolean updated =
                        userService.updateUser(user);


                if (updated) {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/admin/users?success=updated"
                    );

                } else {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/admin/users?error=update"
                    );
                }

            } catch (Exception e) {

                e.printStackTrace();

                response.sendRedirect(
                        request.getContextPath()
                        + "/admin/users?error=update"
                );
            }

            return;
        }


        // =================================================
        // DELETE USER
        // =================================================

        if ("delete".equalsIgnoreCase(action)) {

            try {

                int userId =
                        Integer.parseInt(
                                request.getParameter("userId")
                        );


                boolean deleted =
                        userService.deleteUser(userId);


                if (deleted) {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/admin/users?success=deleted"
                    );

                } else {

                    response.sendRedirect(
                            request.getContextPath()
                            + "/admin/users?error=delete"
                    );
                }

            } catch (Exception e) {

                e.printStackTrace();

                response.sendRedirect(
                        request.getContextPath()
                        + "/admin/users?error=delete"
                );
            }

            return;
        }


        // =================================================
        // UNKNOWN ACTION
        // =================================================

        response.sendRedirect(
                request.getContextPath()
                + "/admin/users?error=action"
        );
    }
}