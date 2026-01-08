<%@ page language="java" %>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Simple Job Web App</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <!-- Navigation Bar -->
  <nav class="navbar">
    <div class="logo">JobPortal</div>
    <ul class="nav-links">
      <li><a href="/home" onclick="showPage('home')">Home</a></li>
      <li><a href="#" onclick="showPage('alljobs')">All Jobs</a></li>
      <li><a href="#" onclick="showPage('contact')">Contact</a></li>
    </ul>
  </nav>

  <!-- Pages -->
  <div id="home" class="page active">
    <h1>Welcome to Job Portal</h1>
     <a href="/alljobs"><button>View All Jobs</button></a>
    <a href="/addjob"><button>Add Job</button></a>
  </div>

  <div id="alljobs" class="page">
    <h2>All Jobs</h2>
  </div>

  <div id="addjob" class="page">
    <h2>Add Job</h2>
    <form id="jobForm">
      <input type="text" id="jobTitle" placeholder="Enter Job Title" required>
      <button type="submit">Add</button>
    </form>
  </div>

  <div id="contact" class="page">
    <h2>Contact Us</h2>
    <p>Email: support@jobportal.com</p>
  </div>

  <script src="script.js"></script>
</body>
</html>