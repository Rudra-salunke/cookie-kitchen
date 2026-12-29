<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Log in - Cookie Grandma</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Fredoka:wght@400..700&family=Nunito:wght@400..700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="auth-page">
<div class="cookie-rain" aria-hidden="true"></div>

<main class="auth-card">
    <h1>Welcome back</h1>

    <form class="auth-form" method="post" action="${pageContext.request.contextPath}/login">
        <c:if test="${not empty error}">
            <p class="flash flash--error" role="alert"><c:out value="${error}"/></p>
        </c:if>

        <div class="form-field">
            <label for="email">Email</label>
            <input type="email" id="email" name="email" value="<c:out value='${param.email}'/>" required>
        </div>
        <div class="form-field">
            <label for="password">Password</label>
            <input type="password" id="password" name="password" required>
        </div>

        <button type="submit" class="btn btn-primary">Log in</button>
    </form>

    <p class="auth-switch">New here?
        <a href="${pageContext.request.contextPath}/register.jsp">Create an account</a></p>
</main>

<script src="${pageContext.request.contextPath}/js/cookie-rain.js" defer></script>
<script src="${pageContext.request.contextPath}/js/validate.js" defer></script>
</body>
</html>