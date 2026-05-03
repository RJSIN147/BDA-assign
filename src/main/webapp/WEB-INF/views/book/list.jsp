<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Books — Library Management</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet"/>
    <style>
        *{margin:0;padding:0;box-sizing:border-box}
        body{font-family:'Inter',sans-serif;min-height:100vh;background:linear-gradient(135deg,#0f0c29,#302b63,#24243e);color:#e0e0e0;padding:2rem}
        .container{max-width:1100px;margin:0 auto}
        .page-header{display:flex;justify-content:space-between;align-items:center;margin-bottom:2rem;flex-wrap:wrap;gap:1rem}
        .page-header h1{font-size:2rem;font-weight:700;background:linear-gradient(90deg,#38bdf8,#34d399);-webkit-background-clip:text;-webkit-text-fill-color:transparent}
        .btn{display:inline-block;padding:.6rem 1.4rem;border:none;border-radius:10px;font-size:.9rem;font-weight:600;text-decoration:none;cursor:pointer;transition:all .2s}
        .btn-primary{background:linear-gradient(135deg,#38bdf8,#0ea5e9);color:#fff}
        .btn-primary:hover{transform:translateY(-2px);box-shadow:0 6px 20px rgba(14,165,233,.4)}
        .btn-secondary{background:rgba(255,255,255,.08);color:#c0c0d8;border:1px solid rgba(255,255,255,.15)}
        .btn-secondary:hover{background:rgba(255,255,255,.14)}
        .btn-edit{background:linear-gradient(135deg,#a78bfa,#7c3aed);color:#fff;padding:.4rem 1rem;font-size:.82rem}
        .btn-edit:hover{transform:translateY(-2px);box-shadow:0 4px 14px rgba(124,58,237,.4)}
        .alert{padding:.9rem 1.2rem;border-radius:10px;margin-bottom:1.5rem;font-size:.9rem;font-weight:500}
        .alert-success{background:rgba(52,211,153,.12);border:1px solid rgba(52,211,153,.3);color:#34d399}
        .alert-error{background:rgba(248,113,113,.12);border:1px solid rgba(248,113,113,.3);color:#f87171}
        .table-wrapper{background:rgba(255,255,255,.04);border:1px solid rgba(255,255,255,.08);border-radius:16px;overflow:hidden}
        table{width:100%;border-collapse:collapse}
        thead{background:rgba(56,189,248,.1)}
        th{padding:.9rem 1rem;text-align:left;font-size:.8rem;text-transform:uppercase;letter-spacing:.06em;color:#a0a0c0}
        td{padding:.85rem 1rem;font-size:.92rem;border-top:1px solid rgba(255,255,255,.05)}
        tr:hover td{background:rgba(255,255,255,.03)}
    </style>
</head>
<body>
<div class="container">
    <div class="page-header">
        <h1>📖 Books</h1>
        <div>
            <a href="${pageContext.request.contextPath}/" class="btn btn-secondary">← Home</a>
            <a href="${pageContext.request.contextPath}/books/new" class="btn btn-primary">+ Add Book</a>
        </div>
    </div>
    <c:if test="${not empty successMessage}"><div class="alert alert-success">${successMessage}</div></c:if>
    <c:if test="${not empty errorMessage}"><div class="alert alert-error">${errorMessage}</div></c:if>
    <div class="table-wrapper">
        <table>
            <thead><tr><th>ID</th><th>Title</th><th>ISBN</th><th>Price</th><th>Genre</th><th>Author</th><th>Action</th></tr></thead>
            <tbody>
                <c:forEach var="book" items="${books}">
                    <tr>
                        <td>${book.id}</td><td>${book.title}</td><td>${book.isbn}</td>
                        <td>$${book.price}</td><td>${book.genre}</td><td>${book.author.name}</td>
                        <td><a href="${pageContext.request.contextPath}/books/edit/${book.id}" class="btn btn-edit">Edit</a></td>
                    </tr>
                </c:forEach>
                <c:if test="${empty books}"><tr><td colspan="7" style="text-align:center;color:#888">No books found.</td></tr></c:if>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>
