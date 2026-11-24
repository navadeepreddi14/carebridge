package com.carebridge.dto;

public class UserDTO {

    private int userId;
    private int doctorId;

    private String fullName;
    private String email;
    private String phone;
    private String password;
    private String role;
    private String status;

    public UserDTO() {
    }

    // =============================================
    // USER ID
    // =============================================

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }


    // =============================================
    // DOCTOR ID
    // =============================================

    public int getDoctorId() {
        return doctorId;
    }

    public void setDoctorId(int doctorId) {
        this.doctorId = doctorId;
    }


    // =============================================
    // FULL NAME
    // =============================================

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }


    // =============================================
    // EMAIL
    // =============================================

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }


    // =============================================
    // PHONE
    // =============================================

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }


    // =============================================
    // PASSWORD
    // =============================================

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }


    // =============================================
    // ROLE
    // =============================================

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }


    // =============================================
    // STATUS
    // =============================================

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}