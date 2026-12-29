<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Cookie Grandma</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Fredoka:wght@400..700&family=Nunito:wght@400..700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<jsp:include page="/WEB-INF/fragments/navbar-icons.jsp"/>

<main class="home">
<div class="cookie-pile" aria-hidden="true">
    <div><span></span></div>
    <div><span></span><span></span></div>
    <div><span></span><span></span><span></span></div>
</div>
    <h1 class="home-title">Warm cookies, just like grandma's</h1>

    <section class="category-grid" aria-label="Cookie categories">

        <%-- TODO: replace 1, 2, 3 with the real ids from SELECT id, name FROM categories --%>
        <a class="category-card category-classic"
           href="${pageContext.request.contextPath}/menu?category=7">
            <span class="card-icon" aria-hidden="true"></span>
            <h2>Classic</h2>
            <p>Golden, soft and chewy. The tea-time favourites.</p>
            <span class="card-cta">Shop now</span>
        </a>

        <a class="category-card category-gift"
           href="${pageContext.request.contextPath}/menu?category=9">
            <span class="card-icon" aria-hidden="true"></span>
            <h2>Gift Box</h2>
            <p>A box of cookies, ready to give.</p>
            <span class="card-cta">Shop now</span>
        </a>

        <a class="category-card category-premium"
           href="${pageContext.request.contextPath}/menu?category=8">
            <span class="card-icon" aria-hidden="true"></span>
            <h2>Premium</h2>
            <p>Our fanciest recipes, baked in small batches.</p>
            <span class="card-cta">Shop now</span>
        </a>

    </section>

    <section class="story-box">
        <p>Every cookie is baked the way grandma did it: slowly, with real butter,
           and always with a pot of tea nearby. Pull up a chair.</p>
    </section>
</main>

</body>
</html>