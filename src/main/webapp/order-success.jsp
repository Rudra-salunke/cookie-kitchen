<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Order placed - Cookie Grandma</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Fredoka:wght@400..700&family=Nunito:wght@400..700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="success-page">

<jsp:include page="/WEB-INF/fragments/navbar-icons.jsp"/>


<main class="checkout-main success-main">

    <section class="receipt" aria-labelledby="success-heading">
        <div class="success-cookie" aria-hidden="true">✓</div>
        <h1 class="receipt-title" id="success-heading">Order placed!</h1>
        <p class="receipt-sub">Order #<c:out value="${order.id}"/> &middot;
            <fmt:formatDate value="${order.createdAt}" type="both" dateStyle="medium" timeStyle="short"/></p>

        <div class="success-tags">
            <span class="product-badge">
                <c:choose>
                    <c:when test="${order.status == 'PLACED'}">Placed</c:when>
                    <c:when test="${order.status == 'BAKING'}">Baking</c:when>
                    <c:when test="${order.status == 'OUT_FOR_DELIVERY'}">Out for delivery</c:when>
                    <c:when test="${order.status == 'DELIVERED'}">Delivered</c:when>
                    <c:when test="${order.status == 'CANCELLED'}">Cancelled</c:when>
                    <c:otherwise><c:out value="${order.status}"/></c:otherwise>
                </c:choose>
            </span>
            <span class="product-badge">
                <c:choose>
                    <c:when test="${order.paymentMethod == 'COD'}">Pay on delivery</c:when>
                    <c:otherwise>Paid online (demo)</c:otherwise>
                </c:choose>
            </span>
        </div>

        <ul class="receipt-list">
            <c:forEach var="item" items="${items}">
                <li class="receipt-line success-line">
                    <span class="receipt-line-name">
                        <c:out value="${item.name}"/>
                        <span class="receipt-line-detail">
                            <c:out value="${item.quantity}"/> &times;
                            <fmt:formatNumber value="${item.priceAtPurchase}" type="currency" currencySymbol="₹"/>
                        </span>
                    </span>
                    <p class="receipt-line-total">
                        <fmt:formatNumber value="${item.subtotal}" type="currency" currencySymbol="₹"/>
                    </p>
                </li>
            </c:forEach>
        </ul>

        <div class="receipt-total">
            <span>Total</span>
            <strong><fmt:formatNumber value="${order.total}" type="currency" currencySymbol="₹"/></strong>
        </div>
    </section>

    <section class="checkout-box">
        <h2>Delivering to</h2>
        <p>
            <c:out value="${address.line1}"/><br>
            <c:if test="${not empty address.line2}">
                <c:out value="${address.line2}"/><br>
            </c:if>
            <c:out value="${address.city}"/> - <c:out value="${address.pincode}"/>
        </p>
        <div class="success-actions">
            <a class="btn btn-primary" href="${pageContext.request.contextPath}/my-orders">View my orders</a>
            <a class="btn" href="${pageContext.request.contextPath}/menu">Continue shopping</a>
        </div>
    </section>
</main>

<script src="${pageContext.request.contextPath}/js/cookie-rain.js" defer></script>
</body>
</html>
