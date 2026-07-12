package com.jobportal.dao;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Persistence;

import com.jobportal.entity.Job;

public class JobDao {
	static EntityManagerFactory emf=Persistence.createEntityManagerFactory("Horizon");
	EntityManager em=emf.createEntityManager();
	EntityTransaction et=em.getTransaction();
	
	public void saveJob(Job j) {
		et.begin();
		em.persist(j);
		et.commit();
		
	}
	public List<Job> getAllJob(){
		return em.createQuery("SELECT j FROM Job j",Job.class).getResultList();
		
	}
	
	public Job findJobById(int id) {
		return em.find(Job.class, id);
	}
	
	public List<Job> getJobByEmployer(int employerId){
		return em.createQuery("SELECT j FROM Job j WHERE j.employer.id = :employerId",Job.class).setParameter("employerId", employerId).getResultList();
	}
	public List<Job> searchJob(String keyword){
		return em.createQuery("SELECT j FROM Job j WHERE "+"LOWER(j.title) LIKE LOWER(:keyword) OR "+
				"LOWER(j.skills) LIKE LOWER(:keyword) OR " +
				"LOWER(j.location) LIKE LOWER(:keyword)",
				Job.class).setParameter("keyword","%"+keyword+"%").getResultList();
		
	}
	public void deleteJob(int id) {
		Job j=em.find(Job.class, id);
		
		if(j!=null) {
			et.begin();
			em.remove(j);
			et.commit();
		}
	}
	public void updateJob(Job j) {
		et.begin();
		em.merge(j);
		et.commit();
	}
}
