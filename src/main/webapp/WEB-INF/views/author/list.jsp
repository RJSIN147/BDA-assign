<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Authors — Library Management</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet"/>
    <style>
        *, *::before, *::after { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Inter', sans-serif;
            min-height: 100vh;
            background: linear-gradient(135deg, #0f0c29, #302b63, #24243e);
            color: #e0e0e0;
            padding: 2rem;
        }
        .container { max-width: 1000px; margin: 0 auto; }

        /* ── Header ─────────────── */
        .page-header {
            display: flex; justify-content: space-between; align-items: center;
            margin-bottom: 2rem; flex-wrap: wrap; gap: 1rem;
        }
        .page-header h1 {
            font-size: 2rem; font-weight: 700;
            background: linear-gradient(90deg, #a78bfa, #38bdf8);
            -webkit-background-clip: text; -webkit-text-fill-color: transparent;
        }

        /* ── Buttons ────────────── */
        .btn {
            display: inline-block; padding: 0.6rem 1.4rem;
            border: none; border-radius: 10px; font-size: 0.9rem; font-weight: 600;
            text-decoration: none; cursor: pointer; transition: all 0.2s ease;
        }
        .btn-primary {
            background: linear-gradient(135deg, #a78bfa, #7c3aed);
            color: #fff;
        }
        .btn-primary:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(124,58,237,0.4); }
        .btn-secondary {
            background: rgba(255,255,255,0.08); color: #c0c0d8;
            border: 1px solid rgba(255,255,255,0.15);
        }
        .btn-secondary:hover { background: rgba(255,255,255,0.14); }
        .btn-edit {
            background: linear-gradient(135deg, #38bdf8, #0ea5e9);
            color: #fff; padding: 0.4rem 1rem; font-size: 0.82rem;
        }
        .btn-edit:hover { transform: translateY(-2px); box-shadow: 0 4px 14px rgba(14,165,233,0.4); }

        /* ── Messages ───────────── */
        .alert {
            padding: 0.9rem 1.2rem; border-radius: 10px; margin-bottom: 1.5rem;
            font-size: 0.9rem; font-weight: 500;
        }
        .alert-success { background: rgba(52,211,153,0.12); border: 1px solid rgba(52,211,153,0.3); color: #34d399; }
        .alert-error   { background: rgba(248,113,113,0.12); border: 1px solid rgba(248,113,113,0.3); color: #f87171; }

        /* ── Table ──────────────── */
        .table-wrapper {
            background: rgba(255,255,255,0.04); border: 1px solid rgba(255,255,255,0.08);
            border-radius: 16px; overflow: hidden;
        }
        table { width: 100%; border-collapse: collapse; }
        thead { background: rgba(167,139,250,0.1); }
        th {
            padding: 0.9rem 1rem; text-align: left; font-size: 0.8rem;
            text-transform: uppercase; letter-spacing: 0.06em; color: #a0a0c0;
        }
        td { padding: 0.85rem 1rem; font-size: 0.92rem; border-top: 1px solid rgba(255,255,255,0.05); }
        tr:hover td { background: rgba(255,255,255,0.03); }
    </style>
</head>
<body>
<div class="container">
    <div class="page-header">
        <h1>✍️ Authors</h1>
        <div>
            <a href="${pageContext.request.contextPath}/" class="btn btn-secondary">← Home</a>
            <a href="${pageContext.request.contextPath}/authors/new" class="btn btn-primary">+ Add Author</a>
        </div>
    </div>

    <c:if test="${not empty successMessage}">
        <div class="alert alert-success">${successMessage}</div>
    </c:if>
    <c:if test="${not empty errorMessage}">
        <div class="alert alert-error">${errorMessage}</div>
    </c:if>

    <div class="table-wrapper">
        <table>
            <thead>
                <tr>
                    <th>ID</th><th>Name</th><th>Email</th><th>Nationality</th><th>Action</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="author" items="${authors}">
                    <tr>
                        <td>${author.id}</td>
                        <td>${author.name}</td>
                        <td>${author.email}</td>
                        <td>${author.nationality}</td>
                        <td>
                            <a href="${pageContext.request.contextPath}/authors/edit/${author.id}"
                               class="btn btn-edit">Edit</a>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty authors}">
                    <tr><td colspan="5" style="text-align:center;color:#888;">No authors found.</td></tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>
