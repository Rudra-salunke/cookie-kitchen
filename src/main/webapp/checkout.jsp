<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Checkout - Cookie Grandma</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Fredoka:wght@400..700&family=Nunito:wght@400..700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<jsp:include page="/WEB-INF/fragments/navbar-icons.jsp"/>

<main class="checkout-main">

    <a class="btn back-link" href="${pageContext.request.contextPath}/cart">&larr; Back to cart</a>

    <c:if test="${not empty flash}">
        <p class="flash" role="status"><c:out value="${flash}"/></p>
    </c:if>

    <%-- the receipt --%>
    <section class="receipt" aria-labelledby="checkout-heading">
        <h1 class="receipt-title" id="checkout-heading">Checkout</h1>
        <p class="receipt-sub">Cookie Grandma &middot; order slip</p>

        <ul class="receipt-list">
            <c:forEach var="item" items="${cartItems}">
                <li class="receipt-line">
                    <span class="receipt-line-name">
                        <c:out value="${item.name}"/>
                        <span class="receipt-line-detail">
                            <c:out value="${item.quantity}"/> &times;
                            <fmt:formatNumber value="${item.unitPrice}" type="currency" currencySymbol="₹"/>
                        </span>
                    </span>
                    <p class="receipt-line-total">
                        <fmt:formatNumber value="${item.subtotal}" type="currency" currencySymbol="₹"/>
                    </p>
                </li>
            </c:forEach>
        </ul>

        <div class="receipt-total">
            <span>TOTAL</span>
            <strong><fmt:formatNumber value="${grandTotal}" type="currency" currencySymbol="₹"/></strong>
        </div>
    </section>

    <%-- the delivery box --%>
    <form class="checkout-box" method="post" action="${pageContext.request.contextPath}/checkout"
          aria-labelledby="delivery-heading">
        <h2 id="delivery-heading">Delivery details</h2>

        <input type="hidden" name="token" value="${token}">

        <div class="form-field">
            <label for="line1">Address Line 1 <span class="req" aria-hidden="true">*</span></label>
            <input type="text" id="line1" name="line1" required maxlength="255"
                   autocomplete="address-line1">
        </div>

        <div class="form-field">
            <label for="line2">Address Line 2</label>
            <input type="text" id="line2" name="line2" maxlength="255"
                   autocomplete="address-line2">
        </div>

        <div class="form-row">
            <div class="form-field">
                <label for="city">City <span class="req" aria-hidden="true">*</span></label>
                <input type="text" id="city" name="city" required maxlength="80"
                       autocomplete="address-level2">
            </div>

            <div class="form-field">
                <label for="pincode">Pincode <span class="req" aria-hidden="true">*</span></label>
                <input type="text" id="pincode" name="pincode" required
                       pattern="\d{6}" maxlength="6" inputmode="numeric"
                       autocomplete="postal-code" title="6 digits"
                       aria-describedby="pincode-hint">
                <p class="form-hint" id="pincode-hint">6 digits, for example 380001</p>
            </div>
        </div>

        <fieldset class="pay-options">
            <legend>Payment</legend>
            <label class="pay-option">
                <input type="radio" name="paymentMethod" value="COD" checked>
                <span>Cash on delivery</span>
            </label>
            <label class="pay-option">
                <input type="radio" name="paymentMethod" value="ONLINE">
                <span>Online (demo)</span>
            </label>
        </fieldset>
        <p class="pay-note">No card details are collected on this page.</p>

        <button type="submit" id="submitBtn" class="btn btn-primary checkout-submit">Place Order</button>
    </form>

</main>
<script src="${pageContext.request.contextPath}/js/validate.js" defer></script>
</body>
</html>
