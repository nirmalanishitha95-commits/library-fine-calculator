<%-- ───────────────────────────────────────────────────────────── result.jsp – Fine Result Display Page Purpose :
    Displays the calculated fine details after the Servlet processes and saves the student record. How data arrives
    here: FineCalculatorServlet calls: request.setAttribute("student", student); // put in scope
    dispatcher.forward(request, response); // forward here We retrieve it with EL: ${student.studentName} etc. JSP
    Expression Language (EL): ${student.studentName} Calls student.getStudentName() automatically. EL follows JavaBean
    convention: fieldName → getFieldName() JSP Directives used: <%@ page ... %> → page settings
    <%@ taglib ... %> → import JSTL tag library
        ─────────────────────────────────────────────────────────────── --%>
        <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
            <%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
                <%-- fmt taglib gives us <fmt:formatNumber> to display fine as "50.00"
                    without writing Java code inside the JSP.
                    --%>
                    <!DOCTYPE html>
                    <html lang="en">

                    <head>
                        <meta charset="UTF-8" />
                        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
                        <title>Fine Result – Library Fine Calculator</title>

                        <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css" />
                    </head>

                    <body>

                        <!-- ── Page Header ────────────────────────────────────────── -->
                        <header class="site-header">
                            <div class="header-inner">
                                <span class="header-icon">&#128218;</span>

                                <h1 class="header-title">
                                    Library Fine Calculator
                                </h1>

                                <p class="header-subtitle">
                                    Fine record saved successfully
                                </p>
                            </div>
                        </header>

                        <!-- ── Main Content ───────────────────────────────────────── -->
                        <main class="main-content">

                            <% if (request.getAttribute("student")==null) { response.sendRedirect(
                                request.getContextPath() + "/index.jsp" ); return; } %>

                                <!-- ── Success Banner ─────────────────────────────────── -->
                                <div class="alert alert--success" role="status">

                                    <span class="alert__icon">&#10003;</span>

                                    <span>
                                        Record saved to database successfully!
                                    </span>

                                </div>

                                <!-- ── Result Card ────────────────────────────────────── -->
                                <section class="result-card">

                                    <h2 class="result-card__title">
                                        Fine Details
                                    </h2>

                                    <dl class="detail-list">

                                        <!-- Student Name -->
                                        <div class="detail-item">

                                            <dt class="detail-item__label">

                                                <span class="detail-item__icon">
                                                    &#128100;
                                                </span>

                                                Student Name

                                            </dt>

                                            <dd class="detail-item__value">
                                                ${student.studentName}
                                            </dd>

                                        </div>

                                        <!-- Book Name -->
                                        <div class="detail-item">

                                            <dt class="detail-item__label">

                                                <span class="detail-item__icon">
                                                    &#128218;
                                                </span>

                                                Book Name

                                            </dt>

                                            <dd class="detail-item__value">
                                                ${student.bookName}
                                            </dd>

                                        </div>

                                        <!-- Late Days -->
                                        <div class="detail-item">

                                            <dt class="detail-item__label">

                                                <span class="detail-item__icon">
                                                    &#128197;
                                                </span>

                                                Late Days

                                            </dt>

                                            <dd class="detail-item__value">
                                                ${student.dueDays} day(s)
                                            </dd>

                                        </div>

                                        <!-- Fine Amount -->
                                        <div class="detail-item detail-item--fine">

                                            <dt class="detail-item__label">

                                                <span class="detail-item__icon">
                                                    &#8377;
                                                </span>

                                                Total Fine

                                            </dt>

                                            <dd class="detail-item__value detail-item__value--fine">

                                                &#8377;

                                                <fmt:formatNumber value="${student.fine}" type="number"
                                                    minFractionDigits="2" maxFractionDigits="2" />

                                                <% com.library.Student s=(com.library.Student)
                                                    request.getAttribute("student"); if (s !=null && s.getFine()==0.0) {
                                                    %>

                                                    <span class="badge badge--zero">
                                                        No Fine
                                                    </span>

                                                    <% } %>

                                            </dd>

                                        </div>

                                    </dl>

                                    <!-- ── Fine Breakdown ─────────────────────────────── -->
                                    <div class="fine-breakdown">

                                        <h3 class="fine-breakdown__title">
                                            Calculation Breakdown
                                        </h3>

                                        <p class="fine-breakdown__detail">

                                            <% com.library.Student st=(com.library.Student)
                                                request.getAttribute("student"); int days=st.getDueDays(); if (days==0)
                                                { out.print( "Returned on time — no fine applicable." ); } else if (days
                                                <=5) { out.print( days + " days × ₹2/day = ₹" + (days * 2) + ".00" );
                                                out.print( " (Rate: ₹2 per day for 1–5 days)" ); } else if (days <=10) {
                                                out.print( days + " days × ₹5/day = ₹" + (days * 5) + ".00" );
                                                out.print( " (Rate: ₹5 per day for 6–10 days)" ); } else { out.print(
                                                days + " days × ₹10/day = ₹" + (days * 10) + ".00" );
                                                out.print( " (Rate: ₹10 per day for above 10 days)" ); } %>

                                        </p>

                                    </div>

                                </section>

                                <!-- ── Action Buttons ─────────────────────────────────── -->
                                <div class="action-row">

                                    <!-- Add Another Record -->
                                    <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn--primary">

                                        &#43; Add Another Record

                                    </a>

                                    <!-- View All Records -->
                                    <a href="${pageContext.request.contextPath}/viewStudents" class="btn btn--primary">

                                        &#128196; View All Records

                                    </a>

                                    <!-- Print Receipt -->
                                    <button onclick="window.print()" class="btn btn--outline">

                                        &#128438; Print Receipt

                                    </button>

                                </div>

                        </main>

                        <!-- ── Footer ─────────────────────────────────────────────── -->
                        <footer class="site-footer">

                            <p>
                                Library Fine Calculator &copy; 2024
                                &nbsp;|&nbsp;
                                Built with JSP, Servlets &amp; JDBC
                            </p>

                        </footer>

                    </body>

                    </html>