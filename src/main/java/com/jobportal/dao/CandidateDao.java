package com.jobportal.dao;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Persistence;

import com.jobportal.entity.Candidate;

public class CandidateDao {
	static EntityManagerFactory emf=Persistence.createEntityManagerFactory("Horizon");
	EntityManager em=emf.createEntityManager();
	EntityTransaction et=em.getTransaction();
	
	
	public void saveCandidate(Candidate c) {
		et.begin();
		em.persist(c);
		et.commit();
	}
	
	public Candidate findEmail(String email) {
		Candidate c=null;
		try {
			c=em.createQuery("SELECT c FROM Candidate c WHERE c.email= :email",Candidate.class).setParameter("email", email).getSingleResult();
		}catch(Exception e) {
			System.out.println("Candidate not found");
		}
		return c;
	}
	
	public void updateCandidate(Candidate c) {
		et.begin();
		em.merge(c);
		et.commit();
		
	}
	
	public Candidate findCandidateById(int id) {
		return em.find(Candidate.class, id);
		
	}
}
