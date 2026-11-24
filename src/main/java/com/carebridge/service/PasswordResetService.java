
package com.carebridge.service;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.sql.Timestamp;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.Base64;

import com.carebridge.dao.PasswordResetDAO;

public class PasswordResetService {

    private final PasswordResetDAO passwordResetDAO =
            new PasswordResetDAO();

    private final SecureRandom secureRandom =
            new SecureRandom();


    // =========================================================
    // 1. CREATE RESET TOKEN
    // =========================================================

    public String createResetToken(String email) {

        if (email == null || email.isBlank()
                || email.length() > 254) {
            return null;
        }

        int userId = passwordResetDAO
                .findUserIdByEmail(email.trim());

        if (userId <= 0) {
            return null;
        }

        // Generate secure random token
        byte[] randomBytes = new byte[32];
        secureRandom.nextBytes(randomBytes);

        String rawToken = Base64.getUrlEncoder()
                .withoutPadding()
                .encodeToString(randomBytes);

        // Hash token before storing in database
        String tokenHash = sha256(rawToken);

        // Token expires after 15 minutes
        Timestamp expiresAt = Timestamp.from(
                Instant.now().plus(15, ChronoUnit.MINUTES)
        );

        boolean saved = passwordResetDAO.saveResetToken(
                userId,
                tokenHash,
                expiresAt
        );

        if (!saved) {
            throw new IllegalStateException(
                    "Unable to create password reset token"
            );
        }

        // Return raw token for the email link only
        return rawToken;
    }


    // =========================================================
    // 2. VALIDATE RESET TOKEN
    // =========================================================

    public int validateResetToken(String rawToken) {

        if (rawToken == null || rawToken.isBlank()
                || rawToken.length() > 200) {
            return 0;
        }

        String tokenHash = sha256(rawToken);

        return passwordResetDAO
                .findUserIdByValidToken(tokenHash);
    }


    // =========================================================
    // 3. RESET PASSWORD
    // =========================================================

    public boolean resetPassword(
            String rawToken,
            String newPassword) {

        if (rawToken == null || rawToken.isBlank()
                || rawToken.length() > 200) {
            return false;
        }

        if (newPassword == null
                || newPassword.length() < 8
                || newPassword.length() > 72) {
            return false;
        }

        // Hash the raw token, not the password
        String tokenHash = sha256(rawToken);

        // DAO updates password and consumes token
        return passwordResetDAO.resetPassword(
                tokenHash,
                newPassword
        );
    }


    // =========================================================
    // 4. SHA-256 TOKEN HASHING
    // Java 11 compatible
    // =========================================================

    private String sha256(String value) {

        try {

            MessageDigest digest =
                    MessageDigest.getInstance("SHA-256");

            byte[] hash = digest.digest(
                    value.getBytes(StandardCharsets.UTF_8)
            );

            StringBuilder hex = new StringBuilder();

            for (byte b : hash) {
                hex.append(
                        String.format("%02x", b & 0xff)
                );
            }

            return hex.toString();

        } catch (Exception e) {

            throw new IllegalStateException(
                    "Unable to hash reset token", e
            );
        }
    }
}
