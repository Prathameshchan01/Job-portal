<%@page import="com.jobportal.entity.Candidate"%>
<%@page import="com.jobportal.entity.Job"%>
<%@page import="com.jobportal.dao.JobDao"%>
<%@page import="com.jobportal.dao.JobApplicationDao"%>
<%@page import="com.jobportal.entity.JobApplication"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Available Jobs | JobPortal</title>
<link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
<%
Candidate c=(Candidate)session.getAttribute("candidate");
if(c==null){
	response.sendRedirect("login.jsp?role=candidate");
	return;
}

JobDao jd=new JobDao();
String keyword=request.getParameter("keyword");
List<Job> jobs;
if(keyword==null || keyword.trim().isEmpty()){
	jobs=jd.getAllJob();
}else{
	jobs=jd.searchJob(keyword);
}
JobApplicationDao appDao=new JobApplicationDao();
%>
<main class="panel">
	<h1>Available Jobs</h1>
	<form action="view-job.jsp" method="get" class="search-form">
		<input type="text" name="keyword" placeholder="Search by title, skill, or location" value="<%= keyword == null ? "" : keyword %>">
		<input type="submit" value="Search">
	</form>

	<%
	for(Job j:jobs){
	%>
		<section class="job-card">
			<h3><%= j.getTitle() %></h3>
			<p>Description: <%= j.getDescription() %></p>
			<p>Skills: <%= j.getSkills() %></p>
			<p>Location: <%= j.getLocation() %></p>
			<p>Salary: <%= String.format("%.0f",j.getSalary()) %> LPA</p>
			<%
			JobApplication app=appDao.findApplication(c.getId(), j.getId());
			if(app==null){
			%>
				<a class="button-link" href="applyJob?jobId=<%= j.getId() %>">Apply</a>
			<%
			}else{
			%>
				<button disabled="disabled">Applied</button>
			<%
			}
			%>
		</section>
	<%
	}
	%>

	<a href="Home.jsp">Back</a>
</main>
</body>
</html>
