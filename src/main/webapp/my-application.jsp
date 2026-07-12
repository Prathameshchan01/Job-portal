<%@page import="com.jobportal.entity.Job"%>
<%@page import="com.jobportal.entity.JobApplication"%>
<%@page import="java.util.List"%>
<%@page import="com.jobportal.dao.JobApplicationDao"%>
<%@page import="com.jobportal.entity.Candidate"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>My Applications | JobPortal</title>
<link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
<%
Candidate c =(Candidate) session.getAttribute("candidate");
if(c==null){
	response.sendRedirect("login.jsp?role=candidate");
	return;
}

JobApplicationDao jd = new JobApplicationDao();
List<JobApplication> list=jd.getApplicationsForCandidate(c.getId());
%>
<main class="panel">
	<h1>My Applications</h1>

	<%
	for(JobApplication j:list){
		Job job= j.getJob();
		if(job == null){
	%>
		<section class="job-card">
			<h3>Job no longer available</h3>
			<p>This job was removed by the employer.</p>
			<p>Application status: <%= j.getStatus() %></p>
		</section>
	<%
			continue;
		}
	%>
		<section class="job-card">
			<h3><%= job.getTitle() %></h3>
			<p>Location: <%= job.getLocation() %></p>
			<p>Salary: <%= String.format("%.0f", job.getSalary()) %> LPA</p>
			<p>Application status: <%= j.getStatus() %></p>
		</section>
	<%
	}
	%>

	<a href="Home.jsp">Back</a>
</main>
</body>
</html>
