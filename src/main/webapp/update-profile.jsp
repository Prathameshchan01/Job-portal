<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="com.jobportal.entity.Candidate" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Update Profile | JobPortal</title>
<link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
<%
Candidate c=(Candidate)session.getAttribute("candidate");
if(c==null){
	response.sendRedirect("login.jsp?role=candidate");
	return;
}
%>
<main class="panel">
	<h1>Update Profile</h1>
	<form action="updateProfile" method="post" class="form-stack">
		<label><span>Name</span><input type="text" name="name" value="<%= c.getName() %>" required></label>
		<label><span>Email</span><input type="email" name="email" value="<%= c.getEmail() %>" required></label>
		<label><span>Skills</span><input type="text" name="skills" value="<%= c.getSkills() %>" required></label>
		<button type="submit">Update</button>
	</form>
	<a href="Home.jsp">Back</a>
</main>
</body>
</html>
