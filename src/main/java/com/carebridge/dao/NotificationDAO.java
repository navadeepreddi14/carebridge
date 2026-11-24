
package com.carebridge.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.carebridge.dto.NotificationDTO;
import com.carebridge.util.DBConnection;

public class NotificationDAO {

    public List<NotificationDTO> getNotificationsByUserId(
            int userId) {

        List<NotificationDTO> notifications =
                new ArrayList<>();

        String sql =
                "SELECT notification_id, user_id, title, " +
                "message, notification_type, is_read " +
                "FROM notifications " +
                "WHERE user_id = ? " +
                "ORDER BY notification_id DESC";

        try (
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    NotificationDTO notification =
                            new NotificationDTO();

                    notification.setNotificationId(
                            rs.getInt("notification_id"));

                    notification.setUserId(
                            rs.getInt("user_id"));

                    notification.setTitle(
                            rs.getString("title"));

                    notification.setMessage(
                            rs.getString("message"));

                    notification.setNotificationType(
                            rs.getString("notification_type"));

                    notification.setRead(
                            rs.getBoolean("is_read"));

                    notifications.add(notification);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return notifications;
    }
}
