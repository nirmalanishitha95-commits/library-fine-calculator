<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>500 – Server Error</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css" />
    <style>
        .error-page { text-align: center; padding: 3rem 1rem; }
        .error-page__code { font-size: 5rem; font-weight: 800; color: #fecaca; line-height: 1; }
        .error-page__title { font-size: 1.5rem; font-weight: 700; color: #374151; margin-top: .5rem; }
        .error-page__msg { color: #6b7280; margin: 1rem 0 2rem; }
        .error-detail { background:#fef2f2; border:1px solid #fecaca; border-radius:.5rem;
                        padding:1rem; text-align:left; font-size:.8rem; color:#dc2626;
                        font-family:monospace; white-space:pre-wrap; max-height:200px;
                        overflow-y:auto; margin-bottom:1.5rem; }
    </style>
</head>
<body>
    <header class="site-header">
        <div class="header-inner">
            <span class="header-icon">&#128218;</span>
            <h1 class="header-title">Library Fine Calculator</h1>
        </div>
    </header>
    <main class="main-content">
        <div class="error-page">
            <div class="error-page__code">500</div>
            <h2 class="error-page__title">Internal Server Error</h2>
            <p class="error-page__msg">
                Something went wrong on the server.<br/>
                Please check Tomcat logs for details.
            </p>
            <%-- Show exception message in development (remove in production) --%>
            <% if (exception != null) { %>
                <div class="error-detail"><%= exception.getMessage() %></div>
            <% } %>
            <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn--primary">
                &#8592; Go to Home
            </a>
        </div>
    </main>
    <footer class="site-footer">
        <p>Library Fine Calculator &copy; 2024</p>
    </footer>
</body>
</html>
