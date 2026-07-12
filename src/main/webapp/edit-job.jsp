<%@page import="com.jobportal.entity.Employer"%>
<%@page import="com.jobportal.entity.Job"%>
<%@page import="com.jobportal.dao.JobDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
Employer e = (Employer)session.getAttribute("employer");
if(e == null){
	response.sendRedirect("login.jsp?role=employer");
	return;
}

int jobId = Integer.parseInt(request.getParameter("jobId"));
JobDao dao = new JobDao();
Job j = dao.findJobById(jobId);
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Edit Job | JobPortal</title>
<link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
<main class="panel">
	<h1>Edit Job</h1>
	<form action="updateJob" method="post" class="form-stack">
		<input type="hidden" name="jobId" value="<%= j.getId() %>">
		<label><span>Title</span><input type="text" name="title" value="<%= j.getTitle() %>" required></label>
		<label><span>Description</span><input type="text" name="describe" value="<%= j.getDescription() %>" required></label>
		<label><span>Skills</span><input type="text" name="skills" value="<%= j.getSkills() %>" required></label>
		<label><span>Location</span><input type="text" name="location" value="<%= j.getLocation() %>" required></label>
		<label><span>Salary in LPA</span><input type="number" name="salary" value="<%= String.format("%.0f", j.getSalary()) %>" required></label>
		<button type="submit">Update Job</button>
	</form>
	<a href="employer-jobs.jsp">Back</a>
</main>
</body>
</html>
