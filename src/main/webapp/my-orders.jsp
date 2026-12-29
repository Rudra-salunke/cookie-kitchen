<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>My Orders - Cookie Grandma</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Fredoka:wght@400..700&family=Nunito:wght@400..700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<jsp:include page="/WEB-INF/fragments/navbar-icons.jsp"/>

<main class="orders-main">
    <h1 class="orders-title">My Orders</h1>

    <c:if test="${empty orders}">
        <div class="cartc-empty">
            <p>You haven't placed any orders yet.</p>
            <a class="btn btn-primary" href="${pageContext.request.contextPath}/menu">Browse the menu</a>
        </div>
    </c:if>

    <c:forEach var="order" items="${orders}">
        <c:choose>
            <c:when test="${order.status == 'PLACED'}"><c:set var="statusLabel" value="Placed"/></c:when>
            <c:when test="${order.status == 'BAKING'}"><c:set var="statusLabel" value="Baking"/></c:when>
            <c:when test="${order.status == 'OUT_FOR_DELIVERY'}"><c:set var="statusLabel" value="Out for delivery"/></c:when>
            <c:when test="${order.status == 'DELIVERED'}"><c:set var="statusLabel" value="Delivered"/></c:when>
            <c:when test="${order.status == 'CANCELLED'}"><c:set var="statusLabel" value="Cancelled"/></c:when>
            <c:otherwise><c:set var="statusLabel" value="${order.status}"/></c:otherwise>
        </c:choose>

        <article class="order-row order-row--${order.status}">

            <div class="order-info">
                <h2>Order #<c:out value="${order.id}"/></h2>
                <p><fmt:formatDate value="${order.createdAt}" pattern="dd MMM yyyy, hh:mm a"/></p>
                <p>${order.paymentMethod == 'COD' ? 'Pay on delivery' : 'Paid online (demo)'}</p>
                <p class="order-total">
                    <fmt:formatNumber value="${order.total}" type="currency" currencySymbol="₹"/>
                </p>
            </div>

            <div class="order-items">
                <table class="order-table">
                    <thead>
                        <tr><th>Item</th><th>Qty</th><th>Price</th></tr>
                    </thead>
                    <tbody>
                        <c:forEach var="item" items="${itemsByOrder[order.id]}">
                            <tr>
                                <td><c:out value="${item.name}"/></td>
                                <td><c:out value="${item.quantity}"/></td>
                                <td><fmt:formatNumber value="${item.priceAtPurchase}" type="currency" currencySymbol="₹"/></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
                <a class="btn btn-small"
                   href="${pageContext.request.contextPath}/order-success?id=${order.id}">View details</a>
            </div>

            <div class="order-status">
                <p>Status: <strong><c:out value="${statusLabel}"/></strong></p>
                <span class="stamp" aria-hidden="true"><c:out value="${statusLabel}"/></span>
            </div>
        </article>
    </c:forEach>
</main>

</body>
</html>
