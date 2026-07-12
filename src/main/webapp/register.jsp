<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Candidate Register | JobPortal</title>
<link rel="stylesheet" href="assets/css/style.css">
</head>
<body class="auth-page">
<main class="auth-card">
	<a class="brand-link" href="index.jsp">JobPortal</a>
	<h1>Candidate Registration</h1>
	<form action="register" method="post" class="form-stack">
		<label><span>Name</span><input type="text" name="UserName" required></label>
		<label><span>Email</span><input type="email" name="UserEmail" required></label>
		<label><span>Password</span><input type="password" name="UserPassword" required></label>
		<label><span>Skills</span><input type="text" name="UserSkills" required></label>
		<button type="submit">Create Account</button>
	</form>
	<p class="muted">Already have account? <a href="login.jsp?role=candidate">Login</a></p>
</main>
</body>
</html>
