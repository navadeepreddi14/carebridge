
package com.carebridge.service;

import java.util.Properties;

import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.MessagingException;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;

public class EmailService {

    public void sendPasswordResetEmail(
            String recipientEmail,
            String resetLink) throws MessagingException {

        String senderEmail =
                System.getenv("CAREBRIDGE_EMAIL");

        String appPassword =
                System.getenv("CAREBRIDGE_EMAIL_PASSWORD");

        if (senderEmail == null || senderEmail.isBlank()
                || appPassword == null || appPassword.isBlank()) {

            throw new IllegalStateException(
                    "Email configuration is missing.");
        }

        Properties properties = new Properties();

        properties.put("mail.smtp.host", "smtp.gmail.com");
        properties.put("mail.smtp.port", "587");
        properties.put("mail.smtp.auth", "true");
        properties.put("mail.smtp.starttls.enable", "true");
        properties.put("mail.smtp.ssl.protocols", "TLSv1.2");

        Session session = Session.getInstance(
                properties,
                new Authenticator() {
                    @Override
                    protected PasswordAuthentication
                    getPasswordAuthentication() {

                        return new PasswordAuthentication(
                                senderEmail,
                                appPassword
                        );
                    }
                }
        );

        Message message = new MimeMessage(session);

        message.setFrom(new InternetAddress(senderEmail));

        message.setRecipients(
                Message.RecipientType.TO,
                InternetAddress.parse(recipientEmail)
        );

        message.setSubject(
                "CareBridge - Password Reset Request"
        );

        message.setText(
                "Hello,\n\n"
                + "We received a request to reset your "
                + "CareBridge account password.\n\n"
                + "Click the link below to reset your password:\n"
                + resetLink
                + "\n\nThis link expires in 15 minutes "
                + "and can be used only once.\n\n"
                + "If you did not request this, ignore this email.\n\n"
                + "Regards,\nCareBridge Team"
        );

        Transport.send(message);
    }
}
