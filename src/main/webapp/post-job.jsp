<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.jobportal.entity.Employer" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Post Job | JobPortal</title>
<link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
<%
Employer e = (Employer)session.getAttribute("employer");
if(e == null){
	response.sendRedirect("login.jsp?role=employer");
	return;
}
%>
<main class="panel">
	<h1>Post Job</h1>
	<form action="postJob" method="post" class="form-stack">
		<label><span>Title</span><input type="text" name="title" required></label>
		<label><span>Description</span><input type="text" name="describe" required></label>
		<label><span>Skills</span><input type="text" name="skills" required></label>
		<label><span>Location</span><input type="text" name="location" required></label>
		<label><span>Salary in LPA</span><input type="number" name="salary" required></label>
		<button type="submit">Submit</button>
	</form>
	<a href="employer-home.jsp">Back</a>
</main>
</body>
</html>
