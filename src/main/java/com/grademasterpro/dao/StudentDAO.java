package com.grademasterpro.dao;

import com.grademasterpro.model.Student;
import com.grademasterpro.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;

import java.util.List;

public class StudentDAO {

    public boolean save(Student s) {
        Transaction tx = null;
        Session session = null;
        try {
            session = HibernateUtil.getSessionFactory().openSession();

            // 🔍 Check if studentId already exists
            Student existing = session.createQuery("from Student where studentId = :sid", Student.class)
                                      .setParameter("sid", s.getStudentId())
                                      .uniqueResult();

            if (existing != null) {
                // Student already exists → return false (no insert/update)
                return false;
            }

            tx = session.beginTransaction();
            session.save(s);
            tx.commit();
            return true;

        } catch (Exception e) {
            if (tx != null && tx.getStatus().canRollback()) {
                try { tx.rollback(); } catch (Exception ex) { ex.printStackTrace(); }
            }
            throw e;
        } finally {
            if (session != null && session.isOpen()) {
                session.close();
            }
        }
    }

    public Student getById(int id) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            return s.get(Student.class, id);
        }
    }

    public Student getByStudentId(String studentId) {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            return s.createQuery("from Student where studentId = :sid", Student.class)
                    .setParameter("sid", studentId)
                    .uniqueResult();
        }
    }

    public List<Student> listAll() {
        try (Session s = HibernateUtil.getSessionFactory().openSession()) {
            return s.createQuery("from Student", Student.class).list();
        }
    }

    public void delete(Student s) {
        Transaction tx = null;
        Session session = null;
        try {
            session = HibernateUtil.getSessionFactory().openSession();
            tx = session.beginTransaction();
            session.delete(s);
            tx.commit();
        } catch (Exception e) {
            if (tx != null && tx.getStatus().canRollback()) {
                try {
                    tx.rollback();
                } catch (Exception ex) {
                    ex.printStackTrace();
                }
            }
            throw e;
        } finally {
            if (session != null && session.isOpen()) {
                session.close();
            }
        }
    }
}
