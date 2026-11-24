package com.carebridge.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.carebridge.dto.UserDTO;
import com.carebridge.util.DBConnection;

public class UserDAO {

    // =========================================================
    // REGISTER USER
    // =========================================================

    public boolean registerUser(UserDTO user) {

        String sql =
            "INSERT INTO users " +
            "(username, email, password_hash, first_name, last_name, phone) " +
            "VALUES (?, ?, ?, ?, ?, ?)";

        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql)
        ) {

            ps.setString(1, user.getEmail());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            ps.setString(4, user.getFullName());
            ps.setString(5, "");
            ps.setString(6, user.getPhone());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();

            return false;
        }
    }


    // =========================================================
    // LOGIN USER
    // =========================================================

    public UserDTO loginUser(
            String email,
            String password) {

        String sql =
            "SELECT " +
            "u.user_id, " +
            "u.first_name, " +
            "u.email, " +
            "u.phone, " +
            "u.password_hash, " +
            "r.role_name, " +
            "d.doctor_id " +
            "FROM users u " +

            "LEFT JOIN user_roles ur " +
            "ON u.user_id = ur.user_id " +

            "LEFT JOIN roles r " +
            "ON ur.role_id = r.role_id " +

            "LEFT JOIN doctors d " +
            "ON u.user_id = d.user_id " +

            "WHERE u.email = ? " +
            "AND u.password_hash = ? " +
            "AND u.is_active = 1";

        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql)
        ) {

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs =
                    ps.executeQuery();

            if (rs.next()) {

                UserDTO user =
                        new UserDTO();

                // USER ID
                user.setUserId(
                        rs.getInt("user_id")
                );

                // NAME
                user.setFullName(
                        rs.getString("first_name")
                );

                // EMAIL
                user.setEmail(
                        rs.getString("email")
                );

                // PHONE
                user.setPhone(
                        rs.getString("phone")
                );

                // PASSWORD
                user.setPassword(
                        rs.getString("password_hash")
                );

                // ROLE
                user.setRole(
                        rs.getString("role_name")
                );

                // DOCTOR ID
                user.setDoctorId(
                        rs.getInt("doctor_id")
                );

                System.out.println(
                        "USER ROLE: "
                        + user.getRole()
                );

                System.out.println(
                        "DOCTOR ID: "
                        + user.getDoctorId()
                );

                return user;
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return null;
    }


    // =========================================================
    // GET ALL USERS - ADMIN
    // =========================================================

    public List<UserDTO> getAllUsers() {

        List<UserDTO> users =
                new ArrayList<>();

        String sql =
            "SELECT " +
            "u.user_id, " +
            "u.first_name, " +
            "u.last_name, " +
            "u.email, " +
            "u.phone, " +
            "u.is_active, " +
            "r.role_name " +
            "FROM users u " +

            "LEFT JOIN user_roles ur " +
            "ON u.user_id = ur.user_id " +

            "LEFT JOIN roles r " +
            "ON ur.role_id = r.role_id " +

            "ORDER BY u.user_id DESC";

        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ResultSet rs =
                    ps.executeQuery()
        ) {

            while (rs.next()) {

                UserDTO user =
                        new UserDTO();


                // =============================================
                // USER ID
                // =============================================

                user.setUserId(
                        rs.getInt("user_id")
                );


                // =============================================
                // NAME
                // =============================================

                String firstName =
                        rs.getString("first_name");

                String lastName =
                        rs.getString("last_name");

                String fullName =
                        firstName;

                if (lastName != null &&
                    !lastName.trim().isEmpty()) {

                    fullName =
                            firstName
                            + " "
                            + lastName;
                }

                user.setFullName(
                        fullName
                );


                // =============================================
                // EMAIL
                // =============================================

                user.setEmail(
                        rs.getString("email")
                );


                // =============================================
                // PHONE
                // =============================================

                user.setPhone(
                        rs.getString("phone")
                );


                // =============================================
                // ROLE
                // =============================================

                user.setRole(
                        rs.getString("role_name")
                );


                // =============================================
                // STATUS
                // =============================================

                boolean active =
                        rs.getBoolean("is_active");

                if (active) {

                    user.setStatus(
                            "ACTIVE"
                    );

                } else {

                    user.setStatus(
                            "INACTIVE"
                    );
                }


                users.add(user);
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return users;
    }


    // =========================================================
    // UPDATE USER - ADMIN
    // =========================================================

    public boolean updateUser(UserDTO user) {

        String sql =
            "UPDATE users " +
            "SET first_name = ?, " +
            "email = ?, " +
            "phone = ? " +
            "WHERE user_id = ?";

        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql)
        ) {

            ps.setString(
                    1,
                    user.getFullName()
            );

            ps.setString(
                    2,
                    user.getEmail()
            );

            ps.setString(
                    3,
                    user.getPhone()
            );

            ps.setInt(
                    4,
                    user.getUserId()
            );

            int rows =
                    ps.executeUpdate();

            if (rows > 0) {

                System.out.println(
                        "USER UPDATED SUCCESSFULLY"
                );

                return true;
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return false;
    }


    // =========================================================
    // DELETE USER - ADMIN
    // =========================================================

    public boolean deleteUser(int userId) {

        String sql =
            "DELETE FROM users " +
            "WHERE user_id = ?";

        try (
            Connection con =
                    DBConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql)
        ) {

            ps.setInt(
                    1,
                    userId
            );

            int rows =
                    ps.executeUpdate();

            if (rows > 0) {

                System.out.println(
                        "USER DELETED SUCCESSFULLY"
                );

                return true;
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return false;
    }
 // =========================================================
 // UPDATE PASSWORD - FORGOT PASSWORD
 // =========================================================

 public boolean updatePassword(int userId, String newPassword) {

     String sql =
         "UPDATE users " +
         "SET password_hash = ? " +
         "WHERE user_id = ? " +
         "AND is_active = 1";

     try (
         Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)
     ) {

         ps.setString(1, newPassword);
         ps.setInt(2, userId);

         return ps.executeUpdate() > 0;

     } catch (Exception e) {

         e.printStackTrace();
         return false;
     }
 }

}