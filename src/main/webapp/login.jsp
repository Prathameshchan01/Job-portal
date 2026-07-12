<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
String role = request.getParameter("role");
if(role == null || role.trim().isEmpty()){
	role = "candidate";
}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Login | JobPortal</title>
<link rel="stylesheet" href="assets/css/style.css">
</head>
<body class="auth-page">
<main class="auth-card">
	<a class="brand-link" href="index.jsp">JobPortal</a>
	<h1>Login</h1>
	<p class="muted">Use the same page for candidate and employer access.</p>

	<% if(request.getParameter("error") != null){ %>
		<div class="alert error">Invalid email or password.</div>
	<% } %>

	<form action="commonLogin" method="post" class="form-stack">
		<label>
			<span>Login as</span>
			<select name="role">
				<option value="candidate" <%= "candidate".equals(role) ? "selected" : "" %>>Candidate</option>
				<option value="employer" <%= "employer".equals(role) ? "selected" : "" %>>Employer</option>
			</select>
		</label>

		<label>
			<span>Email</span>
			<input type="email" name="email" required>
		</label>

		<label>
			<span>Password</span>
			<input type="password" name="password" required>
		</label>

		<button type="submit">Login</button>
	</form>

	<div class="inline-links">
		<a href="register.jsp">Candidate Register</a>
		<a href="employer-register.jsp">Employer Register</a>
	</div>
</main>
</body>
</html>
