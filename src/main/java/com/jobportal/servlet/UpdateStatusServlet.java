package com.jobportal.servlet;

import java.io.IOException;

import com.jobportal.dao.JobApplicationDao;
import com.jobportal.entity.JobApplication;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/updatestatus")
public class UpdateStatusServlet extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	 int applicationId=	Integer.parseInt(req.getParameter("applicationId"));
	 String status=req.getParameter("status");
	 
	 JobApplicationDao dao = new JobApplicationDao();
	 JobApplication app = dao.findApplicationById(applicationId);

		app.setStatus(status);
		dao.updateApplication(app);

		resp.sendRedirect("employer-application.jsp");
	}

}
