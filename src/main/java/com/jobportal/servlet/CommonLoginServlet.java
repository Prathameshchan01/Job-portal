package com.jobportal.servlet;

import java.io.IOException;

import com.jobportal.dao.CandidateDao;
import com.jobportal.dao.EmployerDao;
import com.jobportal.entity.Candidate;
import com.jobportal.entity.Employer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/commonLogin")
public class CommonLoginServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String role = req.getParameter("role");
		String email = req.getParameter("email");
		String password = req.getParameter("password");

		if ("employer".equals(role)) {
			EmployerDao dao = new EmployerDao();
			Employer employer = dao.findEmail(email);

			if (employer != null && employer.getPassword().equals(password)) {
				req.getSession().removeAttribute("candidate");
				req.getSession().setAttribute("employer", employer);
				resp.sendRedirect("employer-home.jsp");
			} else {
				resp.sendRedirect("login.jsp?role=employer&error=true");
			}
			return;
		}

		CandidateDao dao = new CandidateDao();
		Candidate candidate = dao.findEmail(email);

		if (candidate != null && candidate.getPassword().equals(password)) {
			req.getSession().removeAttribute("employer");
			req.getSession().setAttribute("candidate", candidate);
			resp.sendRedirect("Home.jsp");
		} else {
			resp.sendRedirect("login.jsp?role=candidate&error=true");
		}
	}
}
