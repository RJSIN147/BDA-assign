<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"    uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>
        <c:choose>
            <c:when test="${author.id != null}">Edit Author</c:when>
            <c:otherwise>Add Author</c:otherwise>
        </c:choose>
        — Library Management
    </title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet"/>
    <style>
        *, *::before, *::after { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Inter', sans-serif; min-height: 100vh;
            background: linear-gradient(135deg, #0f0c29, #302b63, #24243e);
            color: #e0e0e0; display: flex; align-items: center; justify-content: center; padding: 2rem;
        }
        .form-card {
            background: rgba(255,255,255,0.05); border: 1px solid rgba(255,255,255,0.1);
            border-radius: 20px; padding: 2.5rem 2rem; width: 100%; max-width: 520px;
        }
        .form-card h2 {
            font-size: 1.6rem; font-weight: 700; margin-bottom: 1.5rem;
            background: linear-gradient(90deg, #a78bfa, #38bdf8);
            -webkit-background-clip: text; -webkit-text-fill-color: transparent;
        }

        .form-group { margin-bottom: 1.3rem; }
        .form-group label {
            display: block; margin-bottom: 0.4rem; font-size: 0.85rem;
            font-weight: 500; color: #b0b0c8;
        }
        .form-group input {
            width: 100%; padding: 0.7rem 1rem; background: rgba(255,255,255,0.07);
            border: 1px solid rgba(255,255,255,0.15); border-radius: 10px;
            color: #e0e0e0; font-size: 0.95rem; outline: none;
            transition: border-color 0.2s;
        }
        .form-group input:focus { border-color: #a78bfa; }

        .error-text { color: #f87171; font-size: 0.8rem; margin-top: 0.3rem; }

        .btn-group { display: flex; gap: 0.8rem; margin-top: 1.5rem; }
        .btn {
            padding: 0.65rem 1.6rem; border: none; border-radius: 10px;
            font-size: 0.9rem; font-weight: 600; cursor: pointer;
            text-decoration: none; text-align: center; transition: all 0.2s;
        }
        .btn-primary {
            background: linear-gradient(135deg, #a78bfa, #7c3aed); color: #fff; flex: 1;
        }
        .btn-primary:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(124,58,237,0.4); }
        .btn-secondary {
            background: rgba(255,255,255,0.08); color: #c0c0d8;
            border: 1px solid rgba(255,255,255,0.15); flex: 1;
        }
        .btn-secondary:hover { background: rgba(255,255,255,0.14); }

        .alert {
            padding: 0.9rem 1.2rem; border-radius: 10px; margin-bottom: 1.5rem;
            font-size: 0.9rem; font-weight: 500;
        }
        .alert-error { background: rgba(248,113,113,0.12); border: 1px solid rgba(248,113,113,0.3); color: #f87171; }
    </style>
</head>
<body>
<div class="form-card">
    <h2>
        <c:choose>
            <c:when test="${author.id != null}">Edit Author</c:when>
            <c:otherwise>Add New Author</c:otherwise>
        </c:choose>
    </h2>

    <c:if test="${not empty errorMessage}">
        <div class="alert alert-error">${errorMessage}</div>
    </c:if>

    <c:set var="formAction"
           value="${author.id != null
               ? pageContext.request.contextPath.concat('/authors/update/').concat(author.id)
               : pageContext.request.contextPath.concat('/authors/save')}" />

    <form:form modelAttribute="author" action="${formAction}" method="post">
        <div class="form-group">
            <label for="name">Name *</label>
            <form:input path="name" id="name" placeholder="Author's full name"/>
            <form:errors path="name" cssClass="error-text"/>
        </div>
        <div class="form-group">
            <label for="email">Email</label>
            <form:input path="email" id="email" placeholder="author@example.com"/>
            <form:errors path="email" cssClass="error-text"/>
        </div>
        <div class="form-group">
            <label for="nationality">Nationality</label>
            <form:input path="nationality" id="nationality" placeholder="e.g. British"/>
            <form:errors path="nationality" cssClass="error-text"/>
        </div>
        <div class="btn-group">
            <button type="submit" class="btn btn-primary">
                <c:choose>
                    <c:when test="${author.id != null}">Update</c:when>
                    <c:otherwise>Save</c:otherwise>
                </c:choose>
            </button>
            <a href="${pageContext.request.contextPath}/authors" class="btn btn-secondary">Cancel</a>
        </div>
    </form:form>
</div>
</body>
</html>
