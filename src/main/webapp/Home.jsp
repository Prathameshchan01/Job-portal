<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.jobportal.entity.Candidate" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Candidate Home | JobPortal</title>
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
	<a class="brand-link" href="index.jsp">JobPortal</a>
	<h1>Welcome, <%= c.getName() %></h1>
	<p>Email: <%= c.getEmail() %></p>
	<p>Skills: <%= c.getSkills() %></p>

	<div class="link-row">
		<a class="button-link secondary" href="update-profile.jsp">Update Profile</a>
		<a class="button-link secondary" href="view-job.jsp">View Jobs</a>
		<a class="button-link secondary" href="my-application.jsp">My Applications</a>
		<a class="button-link" href="logout">Logout</a>
	</div>
</main>
</body>
</html>
