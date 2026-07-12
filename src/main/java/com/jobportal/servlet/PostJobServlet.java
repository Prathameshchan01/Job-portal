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

@WebServlet("/postJob")
public class PostJobServlet extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		Employer e = (Employer) req.getSession().getAttribute("employer");

		if(e == null) {
			resp.sendRedirect("login.jsp?role=employer");
			return;
		}
		String title=req.getParameter("title");
		String describe=req.getParameter("describe");
		String skills=req.getParameter("skills");
		String location=req.getParameter("location");
		double salary=Double.parseDouble(req.getParameter("salary"));
	
		
		Job j= new Job();
		j.setTitle(title);
		j.setDescription(describe);
		j.setSkills(skills);
		j.setLocation(location);
		j.setSalary(salary);
		j.setEmployer(e);
		
		JobDao jd=new JobDao();
		jd.saveJob(j);
		
		resp.sendRedirect("employer-home.jsp");
	
		
	}
	
	

}
