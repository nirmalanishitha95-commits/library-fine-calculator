package com.library;

// ─────────────────────────────────────────────────────────────────
// FineCalculatorServlet.java  – The Controller
// Purpose : Receives form data from index.jsp, calculates the fine,
//           saves the record to MySQL, then forwards to result.jsp.
//
// Why needed:
//   In MVC architecture the Controller handles user requests.
//   A Servlet IS a Controller – it lives on the server, processes
//   HTTP requests and decides what response to send back.
//
// Concepts used:
//   * HttpServlet        – base class for all HTTP servlets
//   * @WebServlet        – annotation that maps a URL to this class
//   * doPost()           – handles HTTP POST requests (form submit)
//   * request.getParameter() – reads HTML form field values
//   * PreparedStatement  – safe parameterised SQL (prevents SQL injection)
//   * RequestDispatcher  – forwards the request to another resource (JSP)
//   * request.setAttribute() – sends data to JSP
// ─────────────────────────────────────────────────────────────────

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

// @WebServlet maps the URL pattern to this Servlet class.
// When the browser POSTs to /calculateFine, Tomcat calls this class.
@WebServlet("/calculateFine")
public class FineCalculatorServlet extends HttpServlet {

    // serialVersionUID is required for Serializable classes.
    // HttpServlet implements Serializable, so we provide this.
    private static final long serialVersionUID = 1L;

    // SQL to insert a new student fine record into the DB.
    // The '?' placeholders are filled safely by PreparedStatement.
    private static final String INSERT_SQL =
        "INSERT INTO students (student_name, book_name, due_days, fine) "
        + "VALUES (?, ?, ?, ?)";

    // ── doGet() ──────────────────────────────────────────────────
    // If someone types the URL directly (GET request), redirect to home.
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
    }

    // ── doPost() ─────────────────────────────────────────────────
    // Called when the HTML form is submitted (method="post").
    // This is the main business logic method.
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ── Step 1: Set character encoding ───────────────────────
        // Must be set BEFORE reading any parameter, otherwise
        // non-ASCII characters (e.g., Indian names) may be garbled.
        request.setCharacterEncoding("UTF-8");

        // ── Step 2: Read form parameters ─────────────────────────
        // request.getParameter("name") returns the value the user
        // typed into the HTML input field with name="name".
        String studentName = request.getParameter("studentName");
        String bookName    = request.getParameter("bookName");
        String dueDaysStr  = request.getParameter("dueDays");

        // ── Step 3: Input validation ──────────────────────────────
        // Never trust user input! Check for null / empty values.
        if (studentName == null || studentName.trim().isEmpty()
                || bookName == null || bookName.trim().isEmpty()
                || dueDaysStr == null || dueDaysStr.trim().isEmpty()) {

            request.setAttribute("errorMessage",
                "All fields are required. Please fill in every field.");
            RequestDispatcher rd = request.getRequestDispatcher("/index.jsp");
            rd.forward(request, response);
            return; // stop processing
        }

        // Parse the due days string to an integer.
        // If the user typed letters, catch NumberFormatException.
        int dueDays;
        try {
            dueDays = Integer.parseInt(dueDaysStr.trim());
            if (dueDays < 0) throw new NumberFormatException("Negative days");
        } catch (NumberFormatException e) {
            request.setAttribute("errorMessage",
                "Late Days must be a positive whole number (e.g., 7).");
            RequestDispatcher rd = request.getRequestDispatcher("/index.jsp");
            rd.forward(request, response);
            return;
        }

        // ── Step 4: Calculate Fine ────────────────────────────────
        // Fine rules:
        //   1–5  days  → Rs. 2 per day
        //   6–10 days  → Rs. 5 per day
        //   > 10 days  → Rs. 10 per day
        //   0 days     → No fine
        double fine = calculateFine(dueDays);

        // ── Step 5: Build the Student model object ────────────────
        Student student = new Student(
            studentName.trim(),
            bookName.trim(),
            dueDays,
            fine
        );

        System.out.println("[Servlet] Processed: " + student);

        // ── Step 6: Save to MySQL Database ───────────────────────
        // try-with-resources ensures conn and stmt are always closed,
        // even if an exception is thrown. This prevents connection leaks.
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(INSERT_SQL)) {

            // Bind values to the '?' placeholders in order:
            stmt.setString(1, student.getStudentName()); // ? 1 = student_name
            stmt.setString(2, student.getBookName());    // ? 2 = book_name
            stmt.setInt   (3, student.getDueDays());     // ? 3 = due_days
            stmt.setDouble(4, student.getFine());        // ? 4 = fine

            // Execute the INSERT. Returns the number of rows affected.
            int rowsInserted = stmt.executeUpdate();
            System.out.println("[Servlet] Rows inserted: " + rowsInserted);

        } catch (SQLException e) {
            // Log the full stack trace to Tomcat's catalina.out
            System.err.println("[Servlet] Database error: " + e.getMessage());
            e.printStackTrace();

            // Show a user-friendly error page instead of a raw stack trace
            request.setAttribute("errorMessage",
                "Database error: Could not save the record. "
                + "Please check your MySQL connection. Details: " + e.getMessage());
            RequestDispatcher rd = request.getRequestDispatcher("/index.jsp");
            rd.forward(request, response);
            return;
        }

        // ── Step 7: Pass data to result.jsp ───────────────────────
        // setAttribute() stores an object in the request scope.
        // result.jsp reads it using ${student.studentName} etc.
        request.setAttribute("student", student);

        // ── Step 8: Forward to result.jsp ────────────────────────
        // RequestDispatcher.forward() transfers control to result.jsp
        // while keeping the SAME request/response objects (so attributes survive).
        // Note: Unlike sendRedirect(), forward() does NOT change the browser URL.
        RequestDispatcher dispatcher = request.getRequestDispatcher("/result.jsp");
        dispatcher.forward(request, response);
    }

    // ── calculateFine() ──────────────────────────────────────────
    /**
     * Applies the library fine rules and returns the total fine amount.
     *
     * Rules:
     *   0 days       →  Rs. 0
     *   1 – 5 days   →  Rs. 2  per day
     *   6 – 10 days  →  Rs. 5  per day
     *   > 10 days    →  Rs. 10 per day
     *
     * @param days  number of late days (must be >= 0)
     * @return      total fine in Rupees
     */
    private double calculateFine(int days) {
        if (days <= 0)  return 0.0;
        if (days <= 5)  return days * 2.0;
        if (days <= 10) return days * 5.0;
        return days * 10.0;
    }
}
