package com.jobportal.servlet;

import java.io.IOException;

import com.jobportal.dao.CandidateDao;
import com.jobportal.entity.Candidate;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String name=req.getParameter("UserName");
		String email=req.getParameter("UserEmail");
		String password=req.getParameter("UserPassword");
		String skills=req.getParameter("UserSkills");
		
		Candidate c=new Candidate();
		c.setName(name);
		c.setEmail(email);
		c.setPassword(password);
		c.setSkills(skills);
		
		CandidateDao dc=new CandidateDao();
		dc.saveCandidate(c);
		resp.sendRedirect("login.jsp?role=candidate");
	}
	

}
