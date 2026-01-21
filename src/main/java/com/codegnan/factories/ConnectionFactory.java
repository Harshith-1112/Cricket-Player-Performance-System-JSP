package com.codegnan.factories;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConnectionFactory {
    private static final String URL="jdbc:mysql://localhost:3306/cricket_management";
    private static final String USER="root";
    private static final String PASS="Harshi@Ps18";

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch(Exception e){
            e.printStackTrace();
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASS);
    }
}
