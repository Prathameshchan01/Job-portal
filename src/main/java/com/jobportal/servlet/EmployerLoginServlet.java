package com.jobportal.servlet;

import java.io.IOException;

import com.jobportal.dao.EmployerDao;
import com.jobportal.entity.Employer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/employerLogin")
public class EmployerLoginServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String email =req.getParameter("empEmail");
		String password= req.getParameter("empPassword");
		
		EmployerDao emp=new EmployerDao();
		Employer e=emp.findEmail(email);
		if(e!=null && e.getPassword().equals(password)) {
			req.getSession().setAttribute("employer", e);
			resp.sendRedirect("employer-home.jsp");
		}else {
			resp.sendRedirect("login.jsp?role=employer");
		}
	}

}
