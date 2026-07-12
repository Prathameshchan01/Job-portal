<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import ="com.jobportal.entity.Employer" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Employer Home | JobPortal</title>
<link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
<%
Employer e= (Employer)session.getAttribute("employer");
if(e==null){
	response.sendRedirect("login.jsp?role=employer");
	return;
}
%>
<main class="panel">
	<a class="brand-link" href="index.jsp">JobPortal</a>
	<h1>Welcome, <%=e.getCompanyName() %></h1>
	<p>Email: <%=e.getEmail() %></p>
	<p>Contact: <%=e.getPhone() %></p>
	<p>Address: <%= e.getAddress() %></p>

	<div class="link-row">
		<a class="button-link secondary" href="post-job.jsp">Post Job</a>
		<a class="button-link secondary" href="employer-application.jsp">View Applications</a>
		<a class="button-link secondary" href="employer-jobs.jsp">My Posted Jobs</a>
		<a class="button-link" href="logout">Logout</a>
	</div>
</main>
</body>
</html>
