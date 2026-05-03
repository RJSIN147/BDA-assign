<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Library Management System</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet"/>
    <style>
        *, *::before, *::after { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Inter', sans-serif;
            min-height: 100vh;
            background: linear-gradient(135deg, #0f0c29, #302b63, #24243e);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #e0e0e0;
        }

        .hero {
            text-align: center;
            max-width: 720px;
            padding: 3rem 2rem;
        }

        .hero h1 {
            font-size: 3rem;
            font-weight: 700;
            background: linear-gradient(90deg, #a78bfa, #38bdf8, #34d399);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 1rem;
        }

        .hero p {
            font-size: 1.15rem;
            color: #b0b0c8;
            margin-bottom: 2.5rem;
            line-height: 1.6;
        }

        .card-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1.5rem;
        }

        .card {
            background: rgba(255, 255, 255, 0.06);
            border: 1px solid rgba(255, 255, 255, 0.12);
            border-radius: 16px;
            padding: 2rem 1.5rem;
            text-decoration: none;
            color: #e0e0e0;
            transition: transform 0.25s ease, box-shadow 0.25s ease, border-color 0.25s ease;
        }

        .card:hover {
            transform: translateY(-6px);
            box-shadow: 0 12px 40px rgba(167, 139, 250, 0.2);
            border-color: rgba(167, 139, 250, 0.4);
        }

        .card .icon {
            font-size: 2.5rem;
            margin-bottom: 0.75rem;
        }

        .card h3 {
            font-size: 1.1rem;
            font-weight: 600;
            margin-bottom: 0.4rem;
        }

        .card span {
            font-size: 0.85rem;
            color: #8888aa;
        }
    </style>
</head>
<body>
    <div class="hero">
        <h1>📚 Library Management</h1>
        <p>A Spring Boot application to manage <strong>Books</strong> and <strong>Authors</strong>
           with full Create, Read &amp; Update support.</p>

        <div class="card-grid">
            <a href="${pageContext.request.contextPath}/authors" class="card">
                <div class="icon">✍️</div>
                <h3>Authors</h3>
                <span>View &amp; manage authors</span>
            </a>
            <a href="${pageContext.request.contextPath}/books" class="card">
                <div class="icon">📖</div>
                <h3>Books</h3>
                <span>View &amp; manage books</span>
            </a>
            <a href="${pageContext.request.contextPath}/books/with-authors" class="card">
                <div class="icon">🔗</div>
                <h3>Books &amp; Authors</h3>
                <span>Inner join view</span>
            </a>
        </div>
    </div>
</body>
</html>
