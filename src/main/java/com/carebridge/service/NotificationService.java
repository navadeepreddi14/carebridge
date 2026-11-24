
package com.carebridge.service;

import java.util.List;

import com.carebridge.dao.NotificationDAO;
import com.carebridge.dto.NotificationDTO;

public class NotificationService {

    private final NotificationDAO notificationDAO =
            new NotificationDAO();

    public List<NotificationDTO> getNotificationsByUserId(
            int userId) {

        if (userId <= 0) {
            throw new IllegalArgumentException(
                    "Invalid user ID");
        }

        return notificationDAO
                .getNotificationsByUserId(userId);
    }
}
