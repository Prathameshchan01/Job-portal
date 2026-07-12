package com.jobportal.servlet;

import java.io.IOException;

import com.jobportal.dao.CandidateDao;
import com.jobportal.entity.Candidate;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/updateProfile")
public class UpdateProfileServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		Candidate c= (Candidate)req.getSession().getAttribute("candidate");
		if(c==null) {
			resp.sendRedirect("login.jsp?role=candidate");
			return;
		}
		
		c.setName(req.getParameter("name"));
		c.setEmail(req.getParameter("email"));
		c.setSkills(req.getParameter("skills"));
		CandidateDao cd=new CandidateDao();
		cd.updateCandidate(c);
		req.getSession().setAttribute("candidate",c );
		resp.sendRedirect("Home.jsp");
	}
}
