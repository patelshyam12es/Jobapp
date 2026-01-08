<%@ page language="java" %>
<html>
<head>
    <title>Error - JobPortal</title>
    <link rel="stylesheet" href="error.css">
</head>
<body>
    <!-- Navigation Bar -->
    <nav class="navbar">
        <div class="logo">JobPortal</div>
        <ul class="nav-links">
            <li><a href="/">Home</a></li>
            <li><a href="/alljobs">All Jobs</a></li>
            <li><a href="/contact">Contact</a></li>
        </ul>
    </nav>

    <!-- Error Message -->
    <div class="error-card">
        <h2>⚠️ Oops! Something went wrong</h2>
        <p>We couldn’t process your request right now.</p>
        <p>Please try again later or go back to the home page.</p>
        <a href="/" class="retry-btn">Go Home</a>
    </div>
</body>
</html>