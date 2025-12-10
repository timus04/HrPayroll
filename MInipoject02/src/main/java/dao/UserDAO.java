package dao;

import model.User;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.Query;
import util.HibernateUtil;

public class UserDAO {

    // REGISTER USER
    public boolean register(User user) {
        Session session = null;
        Transaction tx = null;

        try {
            session = HibernateUtil.getSessionFactory().openSession();
            tx = session.beginTransaction();

            session.save(user);

            tx.commit();
            return true;

        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
            return false;

        } finally {
            if (session != null) session.close();
        }
    }

    // LOGIN USER
    public User login(String username, String password) {
        Session session = null;

        try {
            session = HibernateUtil.getSessionFactory().openSession();

            Query query = session.createQuery("from User where username = :u and password = :p");
            query.setParameter("u", username);
            query.setParameter("p", password);

            return (User) query.uniqueResult();

        } catch (Exception e) {
            e.printStackTrace();
            return null;

        } finally {
            if (session != null) session.close();
        }
    }

    // CHECK USERNAME EXISTS
    public boolean usernameExists(String username) {
        Session session = null;

        try {
            session = HibernateUtil.getSessionFactory().openSession();

            Query q = session.createQuery("select count(*) from User where username = :u");
            q.setParameter("u", username);

            Long count = (Long) q.uniqueResult();
            return count != null && count > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;

        } finally {
            if (session != null) session.close();
        }
    }
}
