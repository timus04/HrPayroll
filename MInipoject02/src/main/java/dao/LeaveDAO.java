package dao;

import model.LeaveRequest;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.Query;
import util.HibernateUtil;

import java.util.List;

public class LeaveDAO {

    // APPLY leave
    public boolean applyLeave(LeaveRequest lr) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;

        try {
            tx = session.beginTransaction();
            session.save(lr);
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


    // GET all leaves
    public List<LeaveRequest> getAllLeaves() {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query q = session.createQuery("FROM LeaveRequest ORDER BY id DESC");
            return q.list();
        } finally {
            session.close();
        }
    }


    // GET leave by ID
    public LeaveRequest getById(int id) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            return (LeaveRequest) session.get(LeaveRequest.class, id);
        } finally {
            session.close();
        }
    }


    // UPDATE leave record
    public boolean update(LeaveRequest lr) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = null;

        try {
            tx = session.beginTransaction();
            session.update(lr);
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


    // GET leaves of one employee
    public List<LeaveRequest> getLeavesByEmployeeId(int empId) {
        Session session = HibernateUtil.getSessionFactory().openSession();
        try {
            Query q = session.createQuery(
                "FROM LeaveRequest WHERE employee.id = :eid ORDER BY id DESC"
            );
            q.setParameter("eid", empId);
            return q.list();

        } finally {
            session.close();
        }
    }


    // COUNT pending leave requests
    public long countPendingLeaves() {
        Session session = HibernateUtil.getSessionFactory().openSession();

        try {
            Query q = session.createQuery("SELECT COUNT(l.id) FROM LeaveRequest l WHERE l.status='PENDING'");
            return (Long) q.uniqueResult();
        } finally {
            session.close();
        }
    }
}
