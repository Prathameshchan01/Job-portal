package com.jobportal.servlet;

import java.io.IOException;

import com.jobportal.dao.JobApplicationDao;
import com.jobportal.dao.JobDao;
import com.jobportal.entity.Candidate;
import com.jobportal.entity.Job;
import com.jobportal.entity.JobApplication;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/applyJob")
public class ApplyJobServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		Candidate c=(Candidate)req.getSession().getAttribute("candidate");
		if(c==null) {
			resp.sendRedirect("login.jsp?role=candidate");
			return;
		}
		
		int jobId=Integer.parseInt(req.getParameter("jobId"));
		JobDao jobDao=new JobDao();
		Job job=jobDao.findJobById(jobId);
		if(job==null) {
			resp.sendRedirect("view-job.jsp");
			return;
		}

		JobApplicationDao j=new JobApplicationDao();
		JobApplication oldApp=j.findApplication(c.getId(), jobId);
		if(oldApp!=null) {
			resp.sendRedirect("view-job.jsp");
			return;
		}
		
		JobApplication jd=new JobApplication();
		jd.setCandidate(c);
		jd.setJob(job);
		jd.setStatus("Applied");
		
		
		j.saveApplication(jd);
		
		resp.sendRedirect("view-job.jsp");
	}

}
