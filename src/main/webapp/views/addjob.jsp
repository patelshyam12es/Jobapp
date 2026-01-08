<%@ page language="java" %>

<html>
<head>
    <title>Add Job</title>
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



    <form action="/success" method="post">
        <h1>Add Job :</h1>
        <label for="postId">Post ID:</label><br>
        <input type="text" id="postId" name="postId" required><br><br>

        <label for="postProfile">Post Profile:</label><br>
        <input type="text" id="postProfile" name="postProfile" required><br><br>

        <label for="postDescription">Post Description:</label><br>
        <textarea id="postDescription" name="postDescription" rows="5" cols="40" required></textarea><br><br>

        <label for="requirementExperience">Requirement Experience:</label><br>
        <input type="text" id="requirementExperience" name="requirementExperience" required><br><br>

        <label for="technology">Technology:</label><br>
        <select id="technology" name="technology" required>
            <option value="Java">Java</option>
            <option value="Spring Boot">Spring Boot</option>
            <option value="JavaScript">JavaScript</option>
            <option value="Python">Python</option>
        </select><br><br>

        <button type="submit">Submit</button>
    </form>
</body>
</html>