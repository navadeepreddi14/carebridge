
package com.carebridge.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Timestamp;

import com.carebridge.util.DBConnection;

public class PasswordResetDAO {

    // =========================================================
    // 1. FIND USER ID BY EMAIL
    // =========================================================

    public int findUserIdByEmail(String email) {

        String sql =
            "SELECT user_id FROM users WHERE email = ?";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setString(1, email);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return rs.getInt("user_id");
                }
            }

        } catch (Exception e) {
            throw new RuntimeException(
                "Unable to find user account", e);
        }

        return 0;
    }


    // =========================================================
    // 2. SAVE RESET TOKEN
    // =========================================================

    public boolean saveResetToken(
            int userId,
            String tokenHash,
            Timestamp expiresAt) {

        String sql =
            "INSERT INTO password_reset_tokens " +
            "(user_id, token_hash, expires_at) " +
            "VALUES (?, ?, ?)";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setInt(1, userId);
            ps.setString(2, tokenHash);
            ps.setTimestamp(3, expiresAt);

            return ps.executeUpdate() == 1;

        } catch (Exception e) {
            throw new RuntimeException(
                "Unable to save password reset token", e);
        }
    }


    // =========================================================
    // 3. VALIDATE RESET TOKEN
    // =========================================================

    public int findUserIdByValidToken(String tokenHash) {

        String sql =
            "SELECT user_id FROM password_reset_tokens " +
            "WHERE token_hash = ? " +
            "AND expires_at > CURRENT_TIMESTAMP " +
            "AND used_at IS NULL";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setString(1, tokenHash);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    return rs.getInt("user_id");
                }
            }

        } catch (Exception e) {
            throw new RuntimeException(
                "Unable to validate reset token", e);
        }

        return 0;
    }


    // =========================================================
    // 4. RESET PASSWORD AND CONSUME TOKEN
    // =========================================================

    public boolean resetPassword(
            String tokenHash,
            String newPassword) {

        String selectSql =
            "SELECT user_id FROM password_reset_tokens " +
            "WHERE token_hash = ? " +
            "AND expires_at > CURRENT_TIMESTAMP " +
            "AND used_at IS NULL FOR UPDATE";

        String updatePasswordSql =
            "UPDATE users SET password_hash = ? " +
            "WHERE user_id = ? AND is_active = 1";

        String consumeTokenSql =
            "UPDATE password_reset_tokens " +
            "SET used_at = CURRENT_TIMESTAMP " +
            "WHERE token_hash = ? " +
            "AND expires_at > CURRENT_TIMESTAMP " +
            "AND used_at IS NULL";

        try (Connection con = DBConnection.getConnection()) {

            con.setAutoCommit(false);

            try {

                int userId = 0;

                // Find and lock the token row
                try (PreparedStatement ps =
                        con.prepareStatement(selectSql)) {

                    ps.setString(1, tokenHash);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (rs.next()) {
                            userId = rs.getInt("user_id");
                        }
                    }
                }

                if (userId == 0) {
                    con.rollback();
                    return false;
                }

                // Update password
                try (PreparedStatement ps =
                        con.prepareStatement(updatePasswordSql)) {

                    ps.setString(1, newPassword);
                    ps.setInt(2, userId);

                    if (ps.executeUpdate() != 1) {
                        con.rollback();
                        return false;
                    }
                }

                // Mark token as used
                try (PreparedStatement ps =
                        con.prepareStatement(consumeTokenSql)) {

                    ps.setString(1, tokenHash);

                    if (ps.executeUpdate() != 1) {
                        con.rollback();
                        return false;
                    }
                }

                con.commit();
                return true;

            } catch (Exception e) {

                con.rollback();
                throw e;

            } finally {

                con.setAutoCommit(true);
            }

        } catch (Exception e) {
            throw new RuntimeException(
                "Unable to reset password", e);
        }
    }

}
