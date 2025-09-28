package com.pugal.model;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBUtil {

	private static String driver = "org.postgresql.Driver";
	private static String username = "postgres";
	private static String password = "5601";
	private static String url = "jdbc:postgresql://localhost:5432/bank";

	static {
		try {
			System.out.println("Loaded driver: " + driver);
			Class.forName(driver);
		} catch (Exception e) {
			e.printStackTrace();
			throw new ExceptionInInitializerError("Failed to load DB driver");
		}
	}

	// Get database connection
	public static Connection getConnection() {
		try {
			return DriverManager.getConnection(url, username, password);
		} catch (Exception e) {
			e.printStackTrace();
			throw new RuntimeException("Error connecting to the database");
		}
	}
}
