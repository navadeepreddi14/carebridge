package com.carebridge.util;

import java.sql.Connection;

public class DBConnectionTest {

    public static void main(String[] args) {

        try {

            Connection connection =
                    DBConnection.getConnection();

            System.out.println(
                    "CareBridge Database Connected Successfully!"
            );

            connection.close();

        } catch (Exception e) {

            e.printStackTrace();

        }
    }
}