package com.grademasterpro.dao;

import com.grademasterpro.model.Audit;
import com.grademasterpro.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;

public class AuditDAO {
	public void save(Audit audit) {
	    Transaction tx = null;
	    try (Session session = HibernateUtil.getSessionFactory().openSession()) {
	        tx = session.beginTransaction();
	        session.save(audit);
	        tx.commit();
	    } catch (Exception e) {
	        if (tx != null && tx.isActive()) {
	            tx.rollback(); // rollback only if still active
	        }
	        e.printStackTrace();
	    }
	}

}
