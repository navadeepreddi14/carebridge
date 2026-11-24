
package com.carebridge.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL = System.getenv("DB_URL");
    private static final String USER = System.getenv("DB_USERNAME");
    private static final String PASSWORD = System.getenv("DB_PASSWORD");

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("MYSQL DRIVER LOADED SUCCESSFULLY");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("MYSQL DRIVER NOT FOUND", e);
        }
    }

    public static Connection getConnection() throws SQLException {
        if (URL == null || USER == null || PASSWORD == null) {
            throw new SQLException("Database environment variables are missing");
        }

        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
