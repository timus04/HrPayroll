package dao;

import java.util.List;
import org.hibernate.Query;
import org.hibernate.Session;
import org.hibernate.Transaction;
import model.Department;
import util.HibernateUtil;

public class DepartmentDAO {

    public boolean addDepartment(Department d) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.save(d);
            tx.commit();
            return true;

        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
            return false;

        } finally {
            session.close();
        }
    }


    @SuppressWarnings("unchecked")
    public List<Department> getAllDepartments() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            return session.createQuery("FROM Department").list();
        } finally {
            session.close();
        }
    }


    public Department getById(int id) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            return (Department) session.get(Department.class, id);
        } finally {
            session.close();
        }
    }


    public boolean deleteDepartment(int id) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;

        try {
            tx = session.beginTransaction();
            Department d = (Department) session.get(Department.class, id);
            
            if (d != null) session.delete(d);

            tx.commit();
            return true;

        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
            return false;

        } finally {
            session.close();
        }
    }


    // COUNT departments
    public long countDepartments() {
        Session session = HibernateUtil.getSessionFactory().openSession();

        try {
            Query q = session.createQuery("SELECT COUNT(d.id) FROM Department d");
            return (Long) q.uniqueResult();
        } finally {
            session.close();
        }
    }
}
