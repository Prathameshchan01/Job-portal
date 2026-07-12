<%@page import="com.jobportal.dao.JobApplicationDao"%>
<%@page import="com.jobportal.entity.Job"%>
<%@page import="java.util.List"%>
<%@page import="com.jobportal.entity.JobApplication"%>
<%@page import="com.jobportal.entity.Candidate"%>
<%@page import="com.jobportal.dao.JobDao"%>
<%@page import="com.jobportal.entity.Employer"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Applications Received | JobPortal</title>
<link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
<%
Employer e=(Employer)session.getAttribute("employer");
if(e==null){
	response.sendRedirect("login.jsp?role=employer");
	return;
}

JobDao jd = new JobDao();
JobApplicationDao ja=new JobApplicationDao();
List<Job> j	=jd.getJobByEmployer(e.getId());
%>
<main class="panel">
	<h1>Applications Received</h1>
	<%
	for(Job job:j ){
	%>
		<section class="job-card">
			<h3><%=job.getTitle()%></h3>
			<%
			List<JobApplication> apps= ja.getApplicationByJob(job.getId());
			for(JobApplication app : apps){
				Candidate c = app.getCandidate();
				if(c == null){
			%>
				<p>Candidate record no longer available.</p>
				<p>Status: <%= app.getStatus() %></p>
				<hr>
			<%
					continue;
				}
			%>
				<p>Candidate: <%= c.getName() %></p>
				<p>Email: <%= c.getEmail() %></p>
				<p>Skills: <%= c.getSkills() %></p>
				<p>Status: <%= app.getStatus() %></p>
				<form action="updatestatus" method="post" class="status-form">
					<input type="hidden" name="applicationId" value="<%=app.getId()%>">
					<select name="status">
						<option value="Applied">Applied</option>
						<option value="Shortlisted">Shortlisted</option>
						<option value="Rejected">Rejected</option>
						<option value="Selected">Selected</option>
					</select>
					<input type="submit" value="Update Status">
				</form>
				<hr>
			<%
			}
			%>
		</section>
	<%
	}
	%>

	<a href="employer-home.jsp">Back</a>
</main>
</body>
</html>
