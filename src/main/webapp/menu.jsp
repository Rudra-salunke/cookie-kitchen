<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Menu - Cookie Grandma</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Fredoka:wght@400..700&family=Nunito:wght@400..700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<jsp:include page="/WEB-INF/fragments/navbar-icons.jsp"/>

<main class="menu">
    <h1 class="menu-title">Our Cookies</h1>

    <form class="search-bar" method="get" action="${pageContext.request.contextPath}/menu" role="search">
        <label for="search" class="visually-hidden">Search cookies</label>
        <input type="search" id="search" name="search" placeholder="Search cookies..."
               value="<c:out value='${query}'/>">
        <button type="submit" class="btn">Search</button>
    </form>

    <nav class="category-filter" aria-label="Filter by category">
        <a href="${pageContext.request.contextPath}/menu"
           class="${empty selectedCategory && empty query ? 'active' : ''}">All</a>
        <c:forEach var="cat" items="${categories}">
            <a href="${pageContext.request.contextPath}/menu?category=${cat.id}"
               class="${selectedCategory == cat.id ? 'active' : ''}">
                <c:out value="${cat.name}"/>
            </a>
        </c:forEach>
    </nav>

    <c:choose>
        <c:when test="${empty products}">
            <p class="menu-empty">No products found.</p>
        </c:when>
        <c:otherwise>
            <section class="product-grid" aria-label="Cookies">
                <c:forEach var="p" items="${products}">

                    <%-- TODO: 1, 2, 3 must be the real category ids from your table --%>
                    <c:choose>
                        <c:when test="${p.categoryId == 7}">
                            <c:set var="cardClass" value="product-card--classic"/>
                            <c:set var="badge" value="Classic"/>
                        </c:when>
                        <c:when test="${p.categoryId == 9}">
                            <c:set var="cardClass" value="product-card--gift"/>
                            <c:set var="badge" value="Gift Box"/>
                        </c:when>
                        <c:when test="${p.categoryId == 8}">
                            <c:set var="cardClass" value="product-card--premium"/>
                            <c:set var="badge" value="Premium"/>
                        </c:when>
                        <c:otherwise>
                            <c:set var="cardClass" value=""/>
                            <c:set var="badge" value=""/>
                        </c:otherwise>
                    </c:choose>

                    <article class="product-card ${cardClass}${(not p.available or p.stock <= 0) ? ' product-card--soldout' : ''}">
                        <div class="product-image">
                            <img src="<c:out value='${p.imageUrl}'/>" alt="<c:out value='${p.name}'/>" loading="lazy">
                        </div>

                        <div class="product-info">
                            <c:if test="${not empty badge}">
                                <span class="product-badge">${badge}</span>
                            </c:if>
                            <h2 class="product-name"><c:out value="${p.name}"/></h2>
                            <p class="product-price">
                                <fmt:formatNumber value="${p.price}" type="currency" currencySymbol="₹"/>
                            </p>

                            <c:choose>
                                <c:when test="${not p.available or p.stock <= 0}">
                                    <p class="product-stock product-stock--out">Sold out</p>
                                </c:when>
                                <c:when test="${p.stock <= 5}">
                                    <p class="product-stock product-stock--low">Only ${p.stock} left</p>
                                </c:when>
                            </c:choose>

                            <a class="btn" href="${pageContext.request.contextPath}/product?id=${p.id}">View details</a>
                        </div>
                    </article>
                </c:forEach>
            </section>
        </c:otherwise>
    </c:choose>
</main>

<%-- The cookie monster: decoration only --%>
<div class="monster" id="monster" aria-hidden="true">
    <span class="monster-count">Eaten: <span id="monster-score">0</span></span>
    <svg viewBox="0 0 160 146" xmlns="http://www.w3.org/2000/svg">
        <path class="monster-part" d="M16 104 Q-4 96 4 72 Q20 84 28 98 Z"/>
        <polygon class="monster-spike" points="32,56 44,18 58,48"/>
        <polygon class="monster-spike" points="58,44 72,8 86,40"/>
        <polygon class="monster-spike" points="86,42 100,14 112,50"/>
        <ellipse class="monster-part" cx="78" cy="92" rx="64" ry="44"/>
        <ellipse class="monster-part" cx="48" cy="134" rx="18" ry="7"/>
        <ellipse class="monster-part" cx="108" cy="134" rx="18" ry="7"/>
        <circle class="monster-eye" cx="98" cy="68" r="11"/>
        <circle class="monster-pupil" cx="102" cy="68" r="5"/>
        <ellipse class="monster-mouth" id="monster-mouth" cx="118" cy="98" rx="20" ry="13"/>
    </svg>
</div>

<script defer src="${pageContext.request.contextPath}/js/cookie-monster.js"></script>
</body>
</html>