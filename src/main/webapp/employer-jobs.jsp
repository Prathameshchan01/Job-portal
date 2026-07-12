<%@page import="com.jobportal.entity.Employer"%>
<%@page import="com.jobportal.entity.Job"%>
<%@page import="java.util.List"%>
<%@page import="com.jobportal.dao.JobDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
Employer e = (Employer)session.getAttribute("employer");
if(e == null){
	response.sendRedirect("login.jsp?role=employer");
	return;
}

JobDao dao = new JobDao();
List<Job> jobs = dao.getJobByEmployer(e.getId());
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>My Posted Jobs | JobPortal</title>
<link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
<main class="panel">
	<h1>My Posted Jobs</h1>

	<%
	for(Job j : jobs){
	%>
		<section class="job-card">
			<h3><%= j.getTitle() %></h3>
			<p>Description: <%= j.getDescription() %></p>
			<p>Skills: <%= j.getSkills() %></p>
			<p>Location: <%= j.getLocation() %></p>
			<p>Salary: <%= String.format("%.0f", j.getSalary()) %> LPA</p>
			<div class="link-row">
				<a class="button-link secondary" href="edit-job.jsp?jobId=<%= j.getId() %>">Edit</a>
				<a class="button-link" href="deleteJob?jobId=<%= j.getId() %>">Delete</a>
			</div>
		</section>
	<%
	}
	%>

	<a href="employer-home.jsp">Back</a>
</main>
</body>
</html>
