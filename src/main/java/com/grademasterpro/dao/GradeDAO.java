package com.grademasterpro.dao;

import com.grademasterpro.model.Grade;
import com.grademasterpro.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.util.List;

public class GradeDAO {
    public void save(Grade g){
        Transaction tx = null;
        try (Session s = HibernateUtil.getSessionFactory().openSession()){
            tx = s.beginTransaction();
            s.saveOrUpdate(g);
            tx.commit();
        } catch(Exception e){
            if (tx != null) tx.rollback();
            throw e;
        }
    }

    public Grade getById(int id){
        try (Session s = HibernateUtil.getSessionFactory().openSession()){
            return s.get(Grade.class, id);
        }
    }

    public List<Grade> listByStudentId(int studentDbId){
        try (Session s = HibernateUtil.getSessionFactory().openSession()){
            return s.createQuery("from Grade where student.id = :sid", Grade.class)
                    .setParameter("sid", studentDbId).list();
        }
    }

    public void delete(Grade g){
        Transaction tx = null;
        try (Session s = HibernateUtil.getSessionFactory().openSession()){
            tx = s.beginTransaction();
            s.delete(g);
            tx.commit();
        } catch(Exception e){
            if (tx != null) tx.rollback();
            throw e;
        }
    }
}
