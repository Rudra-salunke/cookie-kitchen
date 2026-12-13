<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<header class="site-header">
    <nav class="navbar" aria-label="Main">
        <a class="logo" href="${pageContext.request.contextPath}/">Cookie Grandma</a>

        <ul class="nav-links">
            <li><a href="${pageContext.request.contextPath}/menu">Menu</a></li>

            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <li><a href="${pageContext.request.contextPath}/my-orders">My Orders</a></li>
                    <c:if test="${sessionScope.user.role == 'ADMIN'}">
                        <li><a href="${pageContext.request.contextPath}/admin/dashbord">Admin</a></li>
                    </c:if>
                    <li class="nav-user">Hi, <c:out value="${sessionScope.user.name}"/></li>
                    <li><a href="${pageContext.request.contextPath}/logout">Logout</a></li>
                </c:when>
                <c:otherwise>
                    <li><a href="${pageContext.request.contextPath}/login.jsp">Login</a></li>
                    <li><a href="${pageContext.request.contextPath}/register.jsp">Register</a></li>
                </c:otherwise>
            </c:choose>
        </ul>
    </nav>
    <div class="cloth-band" aria-hidden="true"></div>
</header>