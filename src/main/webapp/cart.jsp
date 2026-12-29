<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Your Cart - Cookie Grandma</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Fredoka:wght@400..700&family=Nunito:wght@400..700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<jsp:include page="/WEB-INF/fragments/navbar-icons.jsp"/>

<main class="cartc-main">
    <h1 class="cartc-title">Your Cart</h1>

    <c:if test="${not empty flash}">
        <p class="flash" role="status"><c:out value="${flash}"/></p>
    </c:if>

    <c:choose>
        <c:when test="${empty cartItems}">
            <section class="cartc-empty">
                <p>Your cart is empty. The oven is warm, though.</p>
                <a class="btn btn-primary" href="${pageContext.request.contextPath}/menu">Browse the menu</a>
            </section>
        </c:when>

        <c:otherwise>
            <c:set var="hasProblem" value="false"/>

            <div class="cartc-layout">

                <ul class="cartc-list">
                    <c:forEach var="item" items="${cartItems}">

                        <%-- category ids: Classic 7, Premium 8, Gift Box 9 (same as menu and product pages) --%>
                        <c:choose>
                            <c:when test="${item.categoryId == 7}">
                                <c:set var="skin" value="cartc-card--classic"/>
                                <c:set var="badge" value="Classic"/>
                            </c:when>
                            <c:when test="${item.categoryId == 9}">
                                <c:set var="skin" value="cartc-card--gift"/>
                                <c:set var="badge" value="Gift Box"/>
                            </c:when>
                            <c:when test="${item.categoryId == 8}">
                                <c:set var="skin" value="cartc-card--premium"/>
                                <c:set var="badge" value="Premium"/>
                            </c:when>
                            <c:otherwise>
                                <c:set var="skin" value=""/>
                                <c:set var="badge" value=""/>
                            </c:otherwise>
                        </c:choose>

                        <li class="cartc-card ${skin}">
                            <img class="cartc-img"
                                 src="<c:out value='${item.imageUrl}'/>"
                                 alt="<c:out value='${item.name}'/>">

                            <div class="cartc-body">
                                <c:if test="${not empty badge}">
                                    <span class="product-badge">${badge}</span>
                                </c:if>
                                <h2 class="cartc-name"><c:out value="${item.name}"/></h2>
                                <p class="cartc-unit">
                                    <fmt:formatNumber value="${item.unitPrice}" type="currency" currencySymbol="₹"/> each
                                </p>

                                <c:if test="${!item.available}">
                                    <p class="cartc-problem">Unavailable. Please remove this item.</p>
                                    <c:set var="hasProblem" value="true"/>
                                </c:if>
                                <c:if test="${item.available && item.quantity > item.stock}">
                                    <p class="cartc-problem">
                                        Only <c:out value="${item.stock}"/> left. Please reduce the quantity.
                                    </p>
                                    <c:set var="hasProblem" value="true"/>
                                </c:if>

                                <div class="cartc-controls">
                                    <form class="cartc-qty" method="post" action="${pageContext.request.contextPath}/cart">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="cartItemId" value="${item.id}">
                                        <label class="visually-hidden" for="qty-${item.id}">
                                            Quantity for <c:out value="${item.name}"/>
                                        </label>
                                        <input type="number" id="qty-${item.id}" name="quantity"
                                               value="${item.quantity}" min="1"
                                               max="${item.stock >= 1 && item.stock < 20 ? item.stock : 20}" required>
                                        <button type="submit" class="btn btn-small">Update</button>
                                    </form>

                                    <form method="post" action="${pageContext.request.contextPath}/cart">
                                        <input type="hidden" name="action" value="remove">
                                        <input type="hidden" name="cartItemId" value="${item.id}">
                                        <button type="submit" class="btn btn-small btn-ghost"
                                                aria-label="Remove <c:out value='${item.name}'/>">Remove</button>
                                    </form>
                                </div>
                            </div>

                            <p class="cartc-subtotal">
                                <fmt:formatNumber value="${item.subtotal}" type="currency" currencySymbol="₹"/>
                            </p>
                        </li>
                    </c:forEach>
                </ul>

                <aside class="cartc-summary" aria-labelledby="summary-heading">
                    <h2 id="summary-heading">Order summary</h2>

                    <dl class="cartc-lines">
                        <dt>Different cookies</dt>
                        <dd>${cartItems.size()}</dd>
                    </dl>

                    <p class="cartc-total">
                        <span>Total</span>
                        <strong><fmt:formatNumber value="${GrandTotal}" type="currency" currencySymbol="₹"/></strong>
                    </p>

                    <%-- the summary comes after the list, so hasProblem is already set here --%>
                    <c:choose>
                        <c:when test="${hasProblem}">
                            <button type="button" class="btn btn-primary cartc-checkout" disabled>
                                Fix the items to check out
                            </button>
                        </c:when>
                        <c:otherwise>
                            <a class="btn btn-primary cartc-checkout"
                               href="${pageContext.request.contextPath}/checkout">Proceed to checkout</a>
                        </c:otherwise>
                    </c:choose>

                    <a class="btn cartc-continue" href="${pageContext.request.contextPath}/menu">Continue shopping</a>
                </aside>

            </div>
        </c:otherwise>
    </c:choose>
</main>

</body>
</html>
