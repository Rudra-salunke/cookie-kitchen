<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><c:out value="${product.name}"/> - Cookie Grandma</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Fredoka:wght@400..700&family=Nunito:wght@400..700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

    <%-- TODO: 1, 2, 3 must be the real category ids from your table --%>
    <c:choose>
        <c:when test="${product.categoryId == 7}">
            <c:set var="pageSkin" value="page-classic"/>
            <c:set var="badge" value="Classic"/>
        </c:when>
        <c:when test="${product.categoryId == 9}">
            <c:set var="pageSkin" value="page-gift"/>
            <c:set var="badge" value="Gift Box"/>
        </c:when>
        <c:when test="${product.categoryId == 8}">
            <c:set var="pageSkin" value="page-premium"/>
            <c:set var="badge" value="Premium"/>
        </c:when>
        <c:otherwise>
            <c:set var="pageSkin" value=""/>
            <c:set var="badge" value=""/>
        </c:otherwise>
    </c:choose>
</head>
<body class="product-page ${pageSkin}">

<jsp:include page="/WEB-INF/fragments/navbar-icons.jsp"/>

<main class="product-main">
    <a class="btn back-link" href="${pageContext.request.contextPath}/menu">&larr; Back to menu</a>

    <article class="product-panel">

        <header class="product-title-box">
            <c:if test="${not empty badge}">
                <span class="product-badge">${badge}</span>
            </c:if>
            <h1><c:out value="${product.name}"/></h1>
        </header>

        <div class="product-body">
            <div class="product-photo">
                <img src="<c:out value='${product.imageUrl}'/>" alt="<c:out value='${product.name}'/>">
            </div>

            <div class="product-side">
                <section class="product-description">
                    <h2 class="visually-hidden">Description</h2>
                    <p><c:out value="${product.description}"/></p>
                </section>

                <p class="product-price-box">
                    <fmt:formatNumber value="${product.price}" type="currency" currencySymbol="₹"/>
                </p>

                <div class="product-buy">
                    <c:choose>
                        <c:when test="${not product.available or product.stock <= 0}">
                            <p class="product-stock product-stock--out">Sold out</p>
                        </c:when>

                        <c:when test="${empty sessionScope.user}">
                            <a class="btn" href="${pageContext.request.contextPath}/login.jsp">Log in to add to cart</a>
                        </c:when>

                        <c:otherwise>
                            <c:if test="${product.stock <= 5}">
                                <p class="product-stock product-stock--low">Only ${product.stock} left</p>
                            </c:if>
                            <form class="buy-form" action="${pageContext.request.contextPath}/cart" method="post">
                                <input type="hidden" name="action" value="add">
                                <input type="hidden" name="productId" value="${product.id}">

                                <label for="quantity">Quantity</label>
                                <input type="number" id="quantity" name="quantity" value="1"
                                       min="1" max="${product.stock < 20 ? product.stock : 20}" required>

                                <button type="submit" class="btn">Add to cart</button>
                            </form>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </article>
</main>

</body>
</html>