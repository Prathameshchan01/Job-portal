package com.jobportal.dao;


import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Persistence;

import com.jobportal.entity.Employer;

public class EmployerDao {
	static EntityManagerFactory emf=Persistence.createEntityManagerFactory("Horizon");
	EntityManager em=emf.createEntityManager();
	EntityTransaction et=em.getTransaction();
	
	
	public void saveEmployer(Employer e) {
		et.begin();
		em.persist(e);
		et.commit();
	}
	
	public Employer findEmail(String email) {
		Employer e=null;
		try {
			e=em.createQuery("SELECT e FROM Employer e WHERE e.email = :email",Employer.class).setParameter("email", email).getSingleResult();
		}catch(Exception e1) {
			System.out.println("Employer not found");
			
		}
		return e;
	}
}
