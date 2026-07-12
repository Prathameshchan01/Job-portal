package com.jobportal.servlet;

import java.io.IOException;

import com.jobportal.dao.CandidateDao;
import com.jobportal.entity.Candidate;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String email=req.getParameter("loginEmail");
		String password=req.getParameter("LoginPassword");
		CandidateDao cd=new CandidateDao();
		Candidate c=cd.findEmail(email);
		
		if(c!=null && c.getPassword().equals(password)) {
			req.getSession().setAttribute("candidate", c);
			resp.sendRedirect("Home.jsp");
		}else {
			resp.sendRedirect("login.jsp?role=candidate");
		}
	}
}
