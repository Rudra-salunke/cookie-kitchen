<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Register - Cookie Grandma</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Fredoka:wght@400..700&family=Nunito:wght@400..700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="auth-page">
<div class="cookie-rain" aria-hidden="true"></div>

<main class="auth-card">
    <h1>Create account</h1>

    <form class="auth-form" method="post" action="${pageContext.request.contextPath}/register">
        <c:if test="${not empty error}">
            <p class="flash flash--error" role="alert"><c:out value="${error}"/></p>
        </c:if>

        <div class="form-row">
            <div class="form-field">
                <label for="name">Name</label>
                <input type="text" id="name" name="name" value="<c:out value='${param.name}'/>" required>
            </div>
            <div class="form-field">
                <label for="phone">Phone (optional)</label>
                <input type="tel" id="phone" name="phone" value="<c:out value='${param.phone}'/>">
            </div>
        </div>
        <div class="form-row">
            <div class="form-field">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" value="<c:out value='${param.email}'/>" required>
            </div>
            <div class="form-field">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" required>
            </div>
        </div>

        <label class="terms">
            <input type="checkbox" name="chk1" value="check1" required>
            Agree to terms and conditions.
        </label>

        <button type="submit" name="submit" value="Register" class="btn btn-primary">Register</button>
    </form>

    <p class="auth-switch">Have an account?
        <a href="${pageContext.request.contextPath}/login.jsp">Log in</a></p>
</main>

<script src="${pageContext.request.contextPath}/js/cookie-rain.js" defer></script>
<script src="${pageContext.request.contextPath}/js/validate.js" defer></script>
</body>
</html>