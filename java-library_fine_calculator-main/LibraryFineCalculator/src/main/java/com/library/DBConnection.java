package com.library;

// ─────────────────────────────────────────────────────────────────
// DBConnection.java
// Purpose : Provides a single, reusable MySQL database connection
//           using the JDBC API.
//
// Why needed:
//   Every time the Servlet needs to read/write the database it must
//   first get a Connection object. Instead of writing the same
//   connection code in every class, we centralise it here.
//   This is the "Single Responsibility Principle" in practice.
//
// Concepts used:
//   * JDBC (Java Database Connectivity) – Java API for databases
//   * DriverManager      – picks the right JDBC driver at runtime
//   * Connection         – represents an open session with the DB
//   * SQLException       – checked exception for DB errors
// ─────────────────────────────────────────────────────────────────

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    // ── Connection Parameters ────────────────────────────────────
    // JDBC URL format for MySQL:
    //   jdbc:mysql://<host>:<port>/<database>?<options>
    //
    // useSSL=false         → skip SSL handshake (simpler for local dev)
    // allowPublicKeyRetrieval=true → required by MySQL 8 caching_sha2_password
    // serverTimezone=UTC   → avoids timezone mismatch errors
    private static final String URL =
        "jdbc:mysql://localhost:3306/librarydb"
        + "?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";

    // MySQL username – change if yours is different
    private static final String USERNAME = "root";

    // MySQL password – CHANGE THIS to your actual MySQL root password
    private static final String PASSWORD = "Nishitha@6361";

    // Fully-qualified class name of the MySQL JDBC driver.
    // DriverManager uses this to find the right driver.
    private static final String DRIVER_CLASS = "com.mysql.cj.jdbc.Driver";

    // ── Static initialiser: load the driver once when class loads ─
    // The 'static' block runs automatically the first time this
    // class is used. It registers the MySQL driver with JDBC.
    static {
        try {
            Class.forName(DRIVER_CLASS);
            System.out.println("[DBConnection] MySQL JDBC driver loaded successfully.");
        } catch (ClassNotFoundException e) {
            // This happens when mysql-connector-j JAR is missing from
            // the classpath / WEB-INF/lib folder.
            System.err.println("[DBConnection] ERROR: MySQL JDBC driver not found!");
            System.err.println("               Add mysql-connector-j to pom.xml dependencies.");
            throw new RuntimeException("MySQL JDBC driver not found", e);
        }
    }

    // ── getConnection() ──────────────────────────────────────────
    /**
     * Opens and returns a new Connection to the MySQL database.
     *
     * Callers MUST close this connection when done (use try-with-resources).
     *
     * @return  a live {@link Connection} to librarydb
     * @throws  SQLException if the DB is unreachable or credentials are wrong
     */
    public static Connection getConnection() throws SQLException {
        // DriverManager.getConnection() physically opens a TCP socket
        // to MySQL and authenticates with the given credentials.
        Connection conn = DriverManager.getConnection(URL, USERNAME, PASSWORD);
        System.out.println("[DBConnection] Connection established successfully.");
        return conn;
    }

    // ── Private constructor ───────────────────────────────────────
    // Prevents anyone from doing:  new DBConnection()
    // This class is a utility class – all methods are static.
    private DBConnection() {
        throw new UnsupportedOperationException("DBConnection is a utility class");
    }
}
