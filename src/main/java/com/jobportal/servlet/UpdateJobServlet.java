package com.jobportal.servlet;

import java.io.IOException;

import com.jobportal.dao.JobDao;
import com.jobportal.entity.Employer;
import com.jobportal.entity.Job;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/updateJob")
public class UpdateJobServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		Employer e = (Employer) req.getSession().getAttribute("employer");

		if(e == null) {
			resp.sendRedirect("login.jsp?role=employer");
			return;
		}

		int jobId = Integer.parseInt(req.getParameter("jobId"));

		JobDao dao = new JobDao();
		Job j = dao.findJobById(jobId);

		j.setTitle(req.getParameter("title"));
		j.setDescription(req.getParameter("describe"));
		j.setSkills(req.getParameter("skills"));
		j.setLocation(req.getParameter("location"));
		j.setSalary(Double.parseDouble(req.getParameter("salary")));

		dao.updateJob(j);

		resp.sendRedirect("employer-jobs.jsp");
	}
}
