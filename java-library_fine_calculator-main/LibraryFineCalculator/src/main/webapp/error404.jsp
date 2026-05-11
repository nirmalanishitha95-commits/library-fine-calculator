<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>404 – Page Not Found</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css" />
    <style>
        .error-page { text-align: center; padding: 3rem 1rem; }
        .error-page__code { font-size: 5rem; font-weight: 800; color: #e5e7eb; line-height: 1; }
        .error-page__title { font-size: 1.5rem; font-weight: 700; color: #374151; margin-top: .5rem; }
        .error-page__msg { color: #6b7280; margin: 1rem 0 2rem; }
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
            <div class="error-page__code">404</div>
            <h2 class="error-page__title">Page Not Found</h2>
            <p class="error-page__msg">
                The page you requested does not exist.<br/>
                Check the URL or go back to the home page.
            </p>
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
