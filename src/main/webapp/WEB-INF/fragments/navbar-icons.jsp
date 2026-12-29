<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<header class="site-header">
    <nav class="navbar" aria-label="Main">
        <a class="logo" href="${pageContext.request.contextPath}/">Cookie Grandma</a>

        <div class="icon-nav">
            <a class="icon-link" href="${pageContext.request.contextPath}/" aria-label="Home" title="Home">🏠</a>
            <a class="icon-link" href="${pageContext.request.contextPath}/menu" aria-label="Menu" title="Menu">🍪</a>
            <a class="icon-link cart-link" href="${pageContext.request.contextPath}/cart"
               aria-label="Cart, ${empty cartCount ? 0 : cartCount} items" title="Cart">🛒
                <c:if test="${cartCount > 0}"><span class="cart-badge">${cartCount}</span></c:if>
            </a>
            <a class="icon-link" href="${pageContext.request.contextPath}/my-orders" aria-label="My orders" title="My orders">📦</a>

            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <details class="profile">
                        <summary class="profile-circle" aria-label="Account menu">
                            <c:out value="${fn:toUpperCase(fn:substring(sessionScope.user.name, 0, 1))}"/>
                        </summary>
                        <div class="profile-menu">
                            <p class="profile-name"><c:out value="${sessionScope.user.name}"/></p>
                            <c:if test="${sessionScope.user.role == 'ADMIN'}">
                                <a href="${pageContext.request.contextPath}/admin/dashbord">Admin</a>
                            </c:if>
                            <a href="${pageContext.request.contextPath}/logout">Logout</a>
                        </div>
                    </details>
                </c:when>
                <c:otherwise>
                    <a class="profile-circle" href="${pageContext.request.contextPath}/login.jsp"
                       aria-label="Log in" title="Log in">👤</a>
                </c:otherwise>
            </c:choose>
        </div>
    </nav>
    <div class="cloth-band" aria-hidden="true"></div>
</header>