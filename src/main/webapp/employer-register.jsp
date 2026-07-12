<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Employer Register | JobPortal</title>
<link rel="stylesheet" href="assets/css/style.css">
</head>
<body class="auth-page">
<main class="auth-card">
	<a class="brand-link" href="index.jsp">JobPortal</a>
	<h1>Employer Registration</h1>
	<form action="employerRegistration" method="post" class="form-stack">
		<label><span>Company Name</span><input type="text" name="empName" required></label>
		<label><span>Email</span><input type="email" name="empEmail" required></label>
		<label><span>Password</span><input type="password" name="empPassword" required></label>
		<label><span>Contact</span><input type="number" name="empContact" required></label>
		<label><span>Company Address</span><input type="text" name="empAddress" required></label>
		<button type="submit">Create Employer Account</button>
	</form>
	<p class="muted">Already registered? <a href="login.jsp?role=employer">Login</a></p>
</main>
</body>
</html>
