package com.jobportal.servlet;

import java.io.IOException;

import com.jobportal.dao.JobApplicationDao;
import com.jobportal.dao.JobDao;
import com.jobportal.entity.Employer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/deleteJob")
public class DeleteJobServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		Employer e=(Employer)req.getSession().getAttribute("employer");
		if(e==null) {
			resp.sendRedirect("login.jsp?role=employer");
			return;
		}
		
		int jobId=Integer.parseInt( req.getParameter("jobId"));
		JobApplicationDao applicationDao=new JobApplicationDao();
		applicationDao.deleteApplicationsByJob(jobId);

		JobDao jd=new JobDao();
		jd.deleteJob(jobId);
		resp.sendRedirect("employer-jobs.jsp");
	}

}
