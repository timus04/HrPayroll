package dao;

import model.Employee;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.Query;        // Hibernate 4.x
import util.HibernateUtil;

import java.util.List;

public class EmployeeDAO {

    // ADD employee
    public boolean save(Employee emp) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.save(emp);
            tx.commit();
            return true;
        } catch(Exception e) {
            if(tx!=null) tx.rollback();
            e.printStackTrace();
            return false;
        } finally {
            session.close();
        }
    }

    // UPDATE employee
    public boolean update(Employee emp) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            session.update(emp);
            tx.commit();
            return true;
        } catch(Exception e) {
            if(tx!=null) tx.rollback();
            e.printStackTrace();
            return false;
        } finally {
            session.close();
        }
    }

    // 👉 EXTRA METHOD (AS YOU REQUESTED)
    public boolean updateEmployee(Employee emp) {
        return update(emp);  // wrapper method
    }

    // DELETE employee
    public boolean delete(int id) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;
        try {
            tx = session.beginTransaction();
            Employee e = (Employee) session.get(Employee.class, id);
            if(e != null) {
                session.delete(e);
            }
            tx.commit();
            return true;
        } catch(Exception e) {
            if(tx!=null) tx.rollback();
            e.printStackTrace();
            return false;
        } finally {
            session.close();
        }
    }

    // GET by ID
    public Employee getById(int id) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            return (Employee) session.get(Employee.class, id);
        } finally {
            session.close();
        }
    }

    // GET ALL employees
    public List<Employee> getAllEmployees() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query q = session.createQuery("FROM Employee ORDER BY id DESC");
            return q.list();
        } finally {
            session.close();
        }
    }

    // FIND by email
    public Employee findByEmail(String email) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query q = session.createQuery("FROM Employee WHERE email = :email");
            q.setParameter("email", email);
            return (Employee) q.uniqueResult();
        } finally {
            session.close();
        }
    }

    // COUNT employees
    public long countEmployees() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query q = session.createQuery("SELECT COUNT(e.id) FROM Employee e");
            return (Long) q.uniqueResult();
        } finally {
            session.close();
        }
    }
}
