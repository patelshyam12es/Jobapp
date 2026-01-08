<%@ page language="java" %>
<html>
<head>
    <title>All Jobs</title> <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="jobpost.css">
     <link rel="stylesheet" href="style.css">
</head>
<body>
    <!-- Navigation Bar -->
    <nav class="navbar">
        <div class="logo">JobPortal</div>
        <ul class="nav-links">
            <li><a href="/">Home</a></li>
            <li><a href="/addjob">Add Job</a></li>
            <li><a href="/contact">Contact</a></li>
        </ul>
    </nav>

    <h2 style="text-align:center;">📋 All Job Posts</h2>

    <!-- Loop through jobs list -->
    <div class="job-list">
        <c:forEach var="job" items="${jobs}">
            <div class="job-card">

                <p><strong>ID:</strong> ${job.postId}</p>
                <p><strong>Description:</strong> ${job.postDescription}</p>
                <p><strong>Experience:</strong> ${job.requirementExperience}</p>
                <p><strong>Technology:</strong> ${job.technology}</p>
                <p></p>
            </div>
        </c:forEach>
    </div>
</body>
</html>