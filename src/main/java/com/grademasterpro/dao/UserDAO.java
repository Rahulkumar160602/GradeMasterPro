package com.grademasterpro.dao;

import com.grademasterpro.model.User;
import com.grademasterpro.util.HibernateUtil;
import org.hibernate.Session;

public class UserDAO {
    public User findByUsername(String username){
        try (Session s = HibernateUtil.getSessionFactory().openSession()){
            return s.createQuery("from User where username = :u", User.class)
                    .setParameter("u", username).uniqueResult();
        }
    }
}
