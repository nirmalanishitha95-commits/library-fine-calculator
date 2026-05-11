package com.library;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/viewStudents")
public class ViewStudentsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private static final String SELECTSQL =
        "SELECT id, student_name, book_name, due_days, fine FROM students ORDER BY id DESC";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Student> students = new ArrayList<>();

        try (
            Connection conn        = DBConnection.getConnection();
            PreparedStatement stmt = conn.prepareStatement(SELECTSQL);
            ResultSet rs           = stmt.executeQuery()
        ) {
            while (rs.next()) {
                Student student = new Student();
                student.setId(rs.getInt("id"));
                student.setStudentName(rs.getString("student_name"));
                student.setBookName(rs.getString("book_name"));
                student.setDueDays(rs.getInt("due_days"));
                student.setFine(rs.getDouble("fine"));
                students.add(student);
            }

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("errorMessage",
                "Unable to fetch student records: " + e.getMessage());
        }

        request.setAttribute("students", students);

        RequestDispatcher dispatcher =
            request.getRequestDispatcher("/viewStudents.jsp");
        dispatcher.forward(request, response);
    }
}
