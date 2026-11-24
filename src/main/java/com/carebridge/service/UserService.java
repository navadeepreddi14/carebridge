package com.carebridge.service;

import java.util.List;

import com.carebridge.dao.UserDAO;
import com.carebridge.dto.UserDTO;

public class UserService {

    private UserDAO userDAO;

    public UserService() {
        userDAO = new UserDAO();
    }


    // =========================================================
    // REGISTER USER
    // =========================================================

    public boolean registerUser(UserDTO user) {

        if (user == null) {
            return false;
        }

        if (user.getFullName() == null ||
            user.getFullName().trim().isEmpty()) {

            return false;
        }

        if (user.getEmail() == null ||
            user.getEmail().trim().isEmpty()) {

            return false;
        }

        if (user.getPassword() == null ||
            user.getPassword().trim().isEmpty()) {

            return false;
        }

        return userDAO.registerUser(user);
    }


    // =========================================================
    // LOGIN USER
    // =========================================================

    public UserDTO loginUser(
            String email,
            String password) {

        if (email == null ||
            email.trim().isEmpty()) {

            return null;
        }

        if (password == null ||
            password.trim().isEmpty()) {

            return null;
        }

        return userDAO.loginUser(
                email,
                password
        );
    }


    // =========================================================
    // GET ALL USERS - ADMIN
    // =========================================================

    public List<UserDTO> getAllUsers() {

        return userDAO.getAllUsers();
    }


    // =========================================================
    // UPDATE USER - ADMIN
    // =========================================================

    public boolean updateUser(UserDTO user) {

        if (user == null) {
            return false;
        }

        if (user.getUserId() <= 0) {
            return false;
        }

        if (user.getFullName() == null ||
            user.getFullName().trim().isEmpty()) {

            return false;
        }

        if (user.getEmail() == null ||
            user.getEmail().trim().isEmpty()) {

            return false;
        }

        return userDAO.updateUser(user);
    }


    // =========================================================
    // DELETE USER - ADMIN
    // =========================================================

    public boolean deleteUser(int userId) {

        if (userId <= 0) {
            return false;
        }

        return userDAO.deleteUser(userId);
    }

}