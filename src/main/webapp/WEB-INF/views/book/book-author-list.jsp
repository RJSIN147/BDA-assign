<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Books &amp; Authors — Library Management</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet"/>
    <style>
        *{margin:0;padding:0;box-sizing:border-box}
        body{font-family:'Inter',sans-serif;min-height:100vh;background:linear-gradient(135deg,#0f0c29,#302b63,#24243e);color:#e0e0e0;padding:2rem}
        .container{max-width:1200px;margin:0 auto}
        .page-header{display:flex;justify-content:space-between;align-items:center;margin-bottom:2rem;flex-wrap:wrap;gap:1rem}
        .page-header h1{font-size:2rem;font-weight:700;background:linear-gradient(90deg,#a78bfa,#34d399);-webkit-background-clip:text;-webkit-text-fill-color:transparent}
        .badge{display:inline-block;padding:.3rem .8rem;border-radius:8px;font-size:.75rem;font-weight:600;background:rgba(167,139,250,.15);color:#a78bfa;margin-bottom:1rem}
        .btn{display:inline-block;padding:.6rem 1.4rem;border:none;border-radius:10px;font-size:.9rem;font-weight:600;text-decoration:none;cursor:pointer;transition:all .2s}
        .btn-secondary{background:rgba(255,255,255,.08);color:#c0c0d8;border:1px solid rgba(255,255,255,.15)}
        .btn-secondary:hover{background:rgba(255,255,255,.14)}
        .table-wrapper{background:rgba(255,255,255,.04);border:1px solid rgba(255,255,255,.08);border-radius:16px;overflow:hidden}
        table{width:100%;border-collapse:collapse}
        thead{background:rgba(167,139,250,.1)}
        th{padding:.9rem 1rem;text-align:left;font-size:.8rem;text-transform:uppercase;letter-spacing:.06em;color:#a0a0c0}
        td{padding:.85rem 1rem;font-size:.92rem;border-top:1px solid rgba(255,255,255,.05)}
        tr:hover td{background:rgba(255,255,255,.03)}
    </style>
</head>
<body>
<div class="container">
    <div class="page-header">
        <div>
            <h1>🔗 Books &amp; Authors</h1>
            <span class="badge">INNER JOIN Result</span>
        </div>
        <a href="${pageContext.request.contextPath}/" class="btn btn-secondary">← Home</a>
    </div>
    <div class="table-wrapper">
        <table>
            <thead><tr><th>Book ID</th><th>Title</th><th>ISBN</th><th>Price</th><th>Genre</th><th>Author ID</th><th>Author</th><th>Email</th><th>Nationality</th></tr></thead>
            <tbody>
                <c:forEach var="ba" items="${bookAuthors}">
                    <tr>
                        <td>${ba.bookId}</td><td>${ba.bookTitle}</td><td>${ba.isbn}</td>
                        <td>$${ba.price}</td><td>${ba.genre}</td>
                        <td>${ba.authorId}</td><td>${ba.authorName}</td>
                        <td>${ba.authorEmail}</td><td>${ba.authorNationality}</td>
                    </tr>
                </c:forEach>
                <c:if test="${empty bookAuthors}"><tr><td colspan="9" style="text-align:center;color:#888">No data found.</td></tr></c:if>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>
