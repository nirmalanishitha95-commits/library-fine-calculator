<%-- ─────────────────────────────────────────────────────────────
     index.jsp  –  Home Page (The Entry Form)
     Purpose  :  Displays the fine calculation form and collects
                 student name, book name, and number of late days.

     Why JSP (not plain HTML)?
       JSP pages run on the server. They can embed Java code using
       scriptlets (<% %>) or Expression Language (${...}).
       Here we use JSP to display error messages sent by the Servlet
       when validation fails (${errorMessage}).

     JSP Directives used:
       <%@ page ... %>   →  page-level settings (content type, encoding)

     Expression Language (EL):
       ${errorMessage}   →  reads request attribute set by Servlet
─────────────────────────────────────────────────────────────── --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Library Fine Calculator</title>

    <!-- Link to our external CSS file for all styling -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/style.css" />

    <!--
        ${pageContext.request.contextPath}
        This EL expression gives the deployment context path of the app.
        If deployed as "LibraryFineCalculator", this becomes:
          /LibraryFineCalculator/style.css
        Using this ensures links work regardless of how Tomcat is configured.
    -->
</head>
<body>

    <!-- ── Page Header ────────────────────────────────────────── -->
    <header class="site-header">
        <div class="header-inner">
            <span class="header-icon">&#128218;</span><!-- book emoji -->
            <h1 class="header-title">Library Fine Calculator</h1>
            <p class="header-subtitle">Calculate &amp; record student late-return fines</p>
        </div>
    </header>

    <!-- ── Main Content ───────────────────────────────────────── -->
    <main class="main-content">

        <!-- Fine Rules Info Card -->
        <section class="info-card">
            <h2 class="info-card__title">Fine Rules</h2>
            <div class="rules-grid">
                <div class="rule-item rule-item--low">
                    <span class="rule-days">1 – 5 days</span>
                    <span class="rule-rate">&#8377; 2 / day</span>
                </div>
                <div class="rule-item rule-item--mid">
                    <span class="rule-days">6 – 10 days</span>
                    <span class="rule-rate">&#8377; 5 / day</span>
                </div>
                <div class="rule-item rule-item--high">
                    <span class="rule-days">Above 10 days</span>
                    <span class="rule-rate">&#8377; 10 / day</span>
                </div>
            </div>
        </section>

        <!-- ── Error Message (shown only when Servlet sets it) ── -->
        <%-- EL: ${not empty errorMessage} is true if the attribute exists --%>
        <%-- This lets us reuse index.jsp for both fresh visits AND errors  --%>
        <% if (request.getAttribute("errorMessage") != null) { %>
            <div class="alert alert--error" role="alert">
                <span class="alert__icon">&#9888;</span>
                <%-- ${errorMessage} prints the String safely --%>
                <span>${errorMessage}</span>
            </div>
        <% } %>

        <!-- ── Fine Calculation Form ──────────────────────────── -->
        <section class="form-card">
            <h2 class="form-card__title">Enter Details</h2>

            <!--
                action="${pageContext.request.contextPath}/calculateFine"
                  → sends the form to FineCalculatorServlet

                method="post"
                  → HTTP POST is used for form submissions that change data
                  → POST data is in the request body (not visible in URL)
                  → Use GET only for queries/searches
            -->
            <form
                action="${pageContext.request.contextPath}/calculateFine"
                method="post"
                class="fine-form"
                novalidate
            >

                <!-- Student Name Field -->
                <div class="form-group">
                    <label for="studentName" class="form-label">
                        Student Name <span class="required">*</span>
                    </label>
                    <input
                        type="text"
                        id="studentName"
                        name="studentName"
                        class="form-input"
                        placeholder="e.g., Rahul Sharma"
                        maxlength="100"
                        required
                        autocomplete="off"
                    />
                    <span class="form-hint">Enter the full name of the student</span>
                </div>

                <!-- Book Name Field -->
                <div class="form-group">
                    <label for="bookName" class="form-label">
                        Book Name <span class="required">*</span>
                    </label>
                    <input
                        type="text"
                        id="bookName"
                        name="bookName"
                        class="form-input"
                        placeholder="e.g., Java Programming by Herbert Schildt"
                        maxlength="150"
                        required
                        autocomplete="off"
                    />
                    <span class="form-hint">Enter the title of the overdue book</span>
                </div>

                <!-- Late Days Field -->
                <div class="form-group">
                    <label for="dueDays" class="form-label">
                        Number of Late Days <span class="required">*</span>
                    </label>
                    <input
                        type="number"
                        id="dueDays"
                        name="dueDays"
                        class="form-input form-input--narrow"
                        placeholder="e.g., 7"
                        min="0"
                        max="365"
                        required
                    />
                    <span class="form-hint">How many days past the due date?</span>
                </div>

                <!-- Live Fine Preview (JavaScript powered) -->
                <div class="fine-preview" id="finePreview" aria-live="polite">
                    <span class="fine-preview__label">Estimated Fine:</span>
                    <span class="fine-preview__amount" id="previewAmount">—</span>
                </div>

                <!-- Submit Button -->
                <button type="submit" class="btn btn--primary btn--full">
                    <span class="btn__icon">&#9654;</span>
                    Calculate &amp; Save Fine
                </button>

            </form>
        </section>

    </main>

    <!-- ── Footer ─────────────────────────────────────────────── -->
    <footer class="site-footer">
        <p>Library Fine Calculator &copy; 2024 &nbsp;|&nbsp; Built with JSP, Servlets &amp; JDBC</p>
    </footer>

    <!-- ── Inline JavaScript for Live Fine Preview ────────────── -->
    <!--
        This small script gives the user instant feedback as they type.
        It mirrors the exact same logic in FineCalculatorServlet.calculateFine().
        NOTE: This is for UX only – the server ALWAYS recalculates authoritatively.
    -->
    <script>
        (function () {
            var daysInput    = document.getElementById('dueDays');
            var previewEl    = document.getElementById('previewAmount');

            function calcFine(days) {
                if (isNaN(days) || days < 0) return null;
                if (days === 0)  return 0;
                if (days <= 5)   return days * 2;
                if (days <= 10)  return days * 5;
                return days * 10;
            }

            daysInput.addEventListener('input', function () {
                var days = parseInt(this.value, 10);
                var fine = calcFine(days);
                if (fine === null) {
                    previewEl.textContent = '—';
                    previewEl.className = 'fine-preview__amount';
                } else {
                    previewEl.textContent = '\u20B9' + fine.toFixed(2);
                    previewEl.className   = fine > 0
                        ? 'fine-preview__amount fine-preview__amount--active'
                        : 'fine-preview__amount fine-preview__amount--zero';
                }
            });
        })();
    </script>

</body>
</html>
