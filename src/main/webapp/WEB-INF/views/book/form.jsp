<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title><c:choose><c:when test="${book.id != null}">Edit Book</c:when><c:otherwise>Add Book</c:otherwise></c:choose> — Library</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet"/>
    <style>
        *{margin:0;padding:0;box-sizing:border-box}
        body{font-family:'Inter',sans-serif;min-height:100vh;background:linear-gradient(135deg,#0f0c29,#302b63,#24243e);color:#e0e0e0;display:flex;align-items:center;justify-content:center;padding:2rem}
        .form-card{background:rgba(255,255,255,.05);border:1px solid rgba(255,255,255,.1);border-radius:20px;padding:2.5rem 2rem;width:100%;max-width:520px}
        .form-card h2{font-size:1.6rem;font-weight:700;margin-bottom:1.5rem;background:linear-gradient(90deg,#38bdf8,#34d399);-webkit-background-clip:text;-webkit-text-fill-color:transparent}
        .form-group{margin-bottom:1.3rem}
        .form-group label{display:block;margin-bottom:.4rem;font-size:.85rem;font-weight:500;color:#b0b0c8}
        .form-group input,.form-group select{width:100%;padding:.7rem 1rem;background:rgba(255,255,255,.07);border:1px solid rgba(255,255,255,.15);border-radius:10px;color:#e0e0e0;font-size:.95rem;outline:none;transition:border-color .2s}
        .form-group input:focus,.form-group select:focus{border-color:#38bdf8}
        .form-group select option{background:#1e1b4b;color:#e0e0e0}
        .error-text{color:#f87171;font-size:.8rem;margin-top:.3rem}
        .btn-group{display:flex;gap:.8rem;margin-top:1.5rem}
        .btn{padding:.65rem 1.6rem;border:none;border-radius:10px;font-size:.9rem;font-weight:600;cursor:pointer;text-decoration:none;text-align:center;transition:all .2s}
        .btn-primary{background:linear-gradient(135deg,#38bdf8,#0ea5e9);color:#fff;flex:1}
        .btn-primary:hover{transform:translateY(-2px);box-shadow:0 6px 20px rgba(14,165,233,.4)}
        .btn-secondary{background:rgba(255,255,255,.08);color:#c0c0d8;border:1px solid rgba(255,255,255,.15);flex:1}
        .btn-secondary:hover{background:rgba(255,255,255,.14)}
        .alert{padding:.9rem 1.2rem;border-radius:10px;margin-bottom:1.5rem;font-size:.9rem;font-weight:500}
        .alert-error{background:rgba(248,113,113,.12);border:1px solid rgba(248,113,113,.3);color:#f87171}
    </style>
</head>
<body>
<div class="form-card">
    <h2><c:choose><c:when test="${book.id != null}">Edit Book</c:when><c:otherwise>Add New Book</c:otherwise></c:choose></h2>
    <c:if test="${not empty errorMessage}"><div class="alert alert-error">${errorMessage}</div></c:if>

    <c:set var="formAction" value="${book.id != null ? pageContext.request.contextPath.concat('/books/update/').concat(book.id) : pageContext.request.contextPath.concat('/books/save')}"/>

    <form:form modelAttribute="book" action="${formAction}" method="post">
        <div class="form-group">
            <label for="title">Title *</label>
            <form:input path="title" id="title" placeholder="Book title"/>
            <form:errors path="title" cssClass="error-text"/>
        </div>
        <div class="form-group">
            <label for="isbn">ISBN *</label>
            <form:input path="isbn" id="isbn" placeholder="978-0000000000"/>
            <form:errors path="isbn" cssClass="error-text"/>
        </div>
        <div class="form-group">
            <label for="price">Price ($) *</label>
            <form:input path="price" id="price" type="number" step="0.01" placeholder="0.00"/>
            <form:errors path="price" cssClass="error-text"/>
        </div>
        <div class="form-group">
            <label for="genre">Genre</label>
            <form:input path="genre" id="genre" placeholder="e.g. Fiction"/>
            <form:errors path="genre" cssClass="error-text"/>
        </div>
        <div class="form-group">
            <label for="author.id">Author *</label>
            <form:select path="author.id" id="author.id">
                <form:option value="" label="— Select Author —"/>
                <c:forEach var="a" items="${authors}">
                    <form:option value="${a.id}" label="${a.name}"/>
                </c:forEach>
            </form:select>
            <form:errors path="author" cssClass="error-text"/>
        </div>
        <div class="btn-group">
            <button type="submit" class="btn btn-primary"><c:choose><c:when test="${book.id != null}">Update</c:when><c:otherwise>Save</c:otherwise></c:choose></button>
            <a href="${pageContext.request.contextPath}/books" class="btn btn-secondary">Cancel</a>
        </div>
    </form:form>
</div>
</body>
</html>
