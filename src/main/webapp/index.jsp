<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>JobPortal</title>
<link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
<main class="page-shell">
	<nav class="top-nav">
		<a class="brand-link" href="index.jsp">JobPortal</a>
		<div>
			<a href="login.jsp">Login</a>
			<a href="register.jsp">Candidate Register</a>
			<a href="employer-register.jsp">Employer Register</a>
		</div>
	</nav>

	<section class="hero-panel">
		<p class="eyebrow">J2EE Job Portal</p>
		<h1>Manage jobs, applications, and hiring status in one simple system.</h1>
		<p class="muted">Built with JSP, Servlets, Hibernate, PostgreSQL, and Maven.</p>
		<div class="action-row">
			<a class="button-link" href="login.jsp">Login</a>
			<a class="button-link secondary" href="view-job.jsp">Browse Jobs</a>
		</div>
	</section>
</main>
</body>
</html>
