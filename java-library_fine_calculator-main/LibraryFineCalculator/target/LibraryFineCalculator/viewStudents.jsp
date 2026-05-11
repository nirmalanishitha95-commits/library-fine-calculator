<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt"  prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>All Student Records – Library Fine Calculator</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css" />
    <style>
        /* ── Extra styles for the records table ── */
        .records-section {
            max-width: 1100px;
            margin: 2rem auto;
            padding: 0 1rem;
        }
        .records-section h2 {
            font-size: 1.5rem;
            font-weight: 700;
            margin-bottom: 1.2rem;
            color: #1e293b;
        }
        .table-wrapper {
            overflow-x: auto;
            border-radius: 12px;
            box-shadow: 0 4px 24px rgba(0,0,0,0.08);
        }
        table {
            width: 100%;
            border-collapse: collapse;
            background: #fff;
            font-size: 0.95rem;
        }
        thead {
            background: linear-gradient(135deg, #4f46e5, #7c3aed);
            color: #fff;
        }
        thead th {
            padding: 14px 18px;
            text-align: left;
            font-weight: 600;
            letter-spacing: 0.03em;
            white-space: nowrap;
        }
        tbody tr {
            border-bottom: 1px solid #f1f5f9;
            transition: background 0.15s;
        }
        tbody tr:hover {
            background: #f8faff;
        }
        tbody td {
            padding: 13px 18px;
            color: #374151;
        }
        .fine-cell {
            font-weight: 700;
            color: #dc2626;
        }
        .fine-cell.zero {
            color: #16a34a;
        }
        .badge-zero {
            background: #dcfce7;
            color: #15803d;
            padding: 2px 10px;
            border-radius: 999px;
            font-size: 0.78rem;
            font-weight: 600;
            margin-left: 6px;
        }
        .empty-state {
            text-align: center;
            padding: 3rem 1rem;
            color: #94a3b8;
        }
        .empty-state p {
            font-size: 1.1rem;
            margin-bottom: 1rem;
        }
        .total-row td {
            font-weight: 700;
            background: #f1f5f9;
            color: #1e293b;
        }
        .action-bar {
            display: flex;
            gap: 1rem;
            margin-bottom: 1.5rem;
            flex-wrap: wrap;
            align-items: center;
        }
        .count-badge {
            margin-left: auto;
            background: #e0e7ff;
            color: #4338ca;
            padding: 4px 14px;
            border-radius: 999px;
            font-size: 0.85rem;
            font-weight: 600;
        }
        @media print {
            .action-bar, .site-header a, .btn { display: none !important; }
        }
    </style>
</head>
<body>

    <!-- ── Page Header ── -->
    <header class="site-header">
        <div class="header-inner">
            <span class="header-icon">&#128218;</span>
            <h1 class="header-title">Library Fine Calculator</h1>
            <p class="header-subtitle">All Student Fine Records</p>
        </div>
    </header>

    <!-- ── Main Content ── -->
    <main class="main-content">
        <section class="records-section">

            <div class="action-bar">
                <a href="${pageContext.request.contextPath}/index.jsp"
                   class="btn btn--primary">&#43; Add New Record</a>
                <button onclick="window.print()" class="btn btn--outline">&#128438; Print</button>
                <span class="count-badge">
                    Total Records: ${students.size()}
                </span>
            </div>

            <!-- Error message if DB failed -->
            <c:if test="${not empty errorMessage}">
                <div class="alert alert--error" role="alert">
                    <span class="alert__icon">&#9888;</span>
                    <span>${errorMessage}</span>
                </div>
            </c:if>

            <h2>Student Records</h2>

            <c:choose>
                <c:when test="${empty students}">
                    <div class="empty-state">
                        <p>&#128218; No records found in the database.</p>
                        <a href="${pageContext.request.contextPath}/index.jsp"
                           class="btn btn--primary">Add First Record</a>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="table-wrapper">
                        <table>
                            <thead>
                                <tr>
                                    <th>#</th>
                                    <th>Student Name</th>
                                    <th>Book Name</th>
                                    <th>Late Days</th>
                                    <th>Fine Amount</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:set var="totalFine" value="0" />
                                <c:forEach var="s" items="${students}" varStatus="loop">
                                    <tr>
                                        <td>${s.id}</td>
                                        <td>&#128100; ${s.studentName}</td>
                                        <td>&#128218; ${s.bookName}</td>
                                        <td>${s.dueDays} day(s)</td>
                                        <td class="fine-cell ${s.fine == 0 ? 'zero' : ''}">
                                            &#8377;
                                            <fmt:formatNumber value="${s.fine}"
                                                type="number"
                                                minFractionDigits="2"
                                                maxFractionDigits="2" />
                                            <c:if test="${s.fine == 0}">
                                                <span class="badge-zero">No Fine</span>
                                            </c:if>
                                        </td>
                                    </tr>
                                    <c:set var="totalFine" value="${totalFine + s.fine}" />
                                </c:forEach>
                                <!-- Total Row -->
                                <tr class="total-row">
                                    <td colspan="4" style="text-align:right; padding-right:18px;">
                                        Total Fine Collected
                                    </td>
                                    <td class="fine-cell">
                                        &#8377;
                                        <fmt:formatNumber value="${totalFine}"
                                            type="number"
                                            minFractionDigits="2"
                                            maxFractionDigits="2" />
                                    </td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </c:otherwise>
            </c:choose>

        </section>
    </main>

    <!-- ── Footer ── -->
    <footer class="site-footer">
        <p>Library Fine Calculator &copy; 2024 &nbsp;|&nbsp; Built with JSP, Servlets &amp; JDBC</p>
    </footer>

</body>
</html>
