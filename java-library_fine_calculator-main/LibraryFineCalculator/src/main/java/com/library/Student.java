package com.library;

// ─────────────────────────────────────────────────────────────────
// Student.java  – Model / POJO
// Purpose : Represents one row from the 'students' database table.
// ─────────────────────────────────────────────────────────────────

public class Student {

    private int    id;
    private String studentName;
    private String bookName;
    private int    dueDays;
    private double fine;

    /** No-arg constructor required by JavaBean spec */
    public Student() {}

    /** Convenience constructor used by FineCalculatorServlet */
    public Student(String studentName, String bookName, int dueDays, double fine) {
        this.studentName = studentName;
        this.bookName    = bookName;
        this.dueDays     = dueDays;
        this.fine        = fine;
    }

    public int getId()                  { return id; }
    public void setId(int id)           { this.id = id; }

    public String getStudentName()      { return studentName; }
    public void setStudentName(String studentName) {
        this.studentName = (studentName != null) ? studentName.trim() : "";
    }

    public String getBookName()         { return bookName; }
    public void setBookName(String bookName) {
        this.bookName = (bookName != null) ? bookName.trim() : "";
    }

    public int getDueDays()             { return dueDays; }
    public void setDueDays(int dueDays) { this.dueDays = dueDays; }

    public double getFine()             { return fine; }
    public void setFine(double fine)    { this.fine = fine; }

    @Override
    public String toString() {
        return "Student{"
             + "id=" + id
             + ", studentName='" + studentName + '\''
             + ", bookName='" + bookName + '\''
             + ", dueDays=" + dueDays
             + ", fine=" + fine
             + '}';
    }
}
