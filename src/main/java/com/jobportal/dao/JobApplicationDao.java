package com.jobportal.dao;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Persistence;

import com.jobportal.entity.JobApplication;

public class JobApplicationDao {
	static EntityManagerFactory emf=Persistence.createEntityManagerFactory("Horizon");
	EntityManager em=emf.createEntityManager();
	EntityTransaction et=em.getTransaction();
	
	public void saveApplication(JobApplication j) {
		et.begin();
		em.persist(j);
		et.commit();
	}
	
	public List<JobApplication> getApplicationsForCandidate(int candidateId){
		return em.createQuery("SELECT s FROM JobApplication s WHERE s.candidate.id = :candidateId",JobApplication.class).setParameter("candidateId", candidateId).getResultList();
		
	}
	public List<JobApplication> getApplicationByJob(int jobId){
		return em.createQuery("SELECT j FROM JobApplication j WHERE j.job.id = :jobId",JobApplication.class).setParameter("jobId", jobId).getResultList();
	}
	public JobApplication findApplication(int candidateId,int jobId) {
		JobApplication app=null;
		try {
			app=em.createQuery("SELECT a FROM JobApplication a WHERE a.candidate.id = :candidateId AND a.job.id = :jobId ",JobApplication.class).setParameter("candidateId", candidateId).setParameter("jobId", jobId).getSingleResult();
			
			
		}catch (Exception e) {
			System.out.println("Application not found");
		}
		return app;
		
	}
	public JobApplication findApplicationById(int id) {
		return em.find(JobApplication.class, id);
		
	}
	
	public void updateApplication(JobApplication j) {
		et.begin();
		em.merge(j);
		et.commit();
		
	}

	public void deleteApplicationsByJob(int jobId) {
		et.begin();
		em.createQuery("DELETE FROM JobApplication j WHERE j.job.id = :jobId")
				.setParameter("jobId", jobId)
				.executeUpdate();
		et.commit();
	}
}
