package com.jobportal.servlet;

import java.io.IOException;

import com.jobportal.dao.EmployerDao;
import com.jobportal.entity.Employer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/employerRegistration")
public class EmployerRegisterServlet extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String name= req.getParameter("empName");
		String email=req.getParameter("empEmail");
		String password=req.getParameter("empPassword");
		long phoneno=Long.parseLong(req.getParameter("empContact"));
		String address=req.getParameter("empAddress");
		
		Employer e=new Employer();
		e.setCompanyName(name);
		e.setEmail(email);
		e.setPassword(password);
		e.setPhone(phoneno);
		e.setAddress(address);
		
		EmployerDao ed=new EmployerDao();
		ed.saveEmployer(e);
		
		resp.sendRedirect("login.jsp?role=employer");
	}
}
