package model;

import javax.persistence.*;
import java.util.Date;

@Entity
@Table(name = "leaves")
public class LeaveRequest {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "employee_id")
    private Employee employee;

    private String leaveType;

    @Temporal(TemporalType.DATE)
    private Date fromDate;

    @Temporal(TemporalType.DATE)
    private Date toDate;

    private String reason;
    private String status;

    public LeaveRequest() {}

    public LeaveRequest(Employee employee, String leaveType, Date fromDate, Date toDate, String reason, String status) {
        this.employee = employee;
        this.leaveType = leaveType;
        this.fromDate = fromDate;
        this.toDate = toDate;
        this.reason = reason;
        this.status = status;
    }

    // Getters & Setters
    public int getId() { return id; }
    public Employee getEmployee() { return employee; }
    public void setEmployee(Employee e) { this.employee = e; }
    public String getLeaveType() { return leaveType; }
    public void setLeaveType(String type) { this.leaveType = type; }
    public Date getFromDate() { return fromDate; }
    public void setFromDate(Date d) { this.fromDate = d; }
    public Date getToDate() { return toDate; }
    public void setToDate(Date d) { this.toDate = d; }
    public String getReason() { return reason; }
    public void setReason(String r) { this.reason = r; }
    public String getStatus() { return status; }
    public void setStatus(String s) { this.status = s; }

	public LeaveRequest(int id, Employee employee, String leaveType, Date fromDate, Date toDate, String reason,
			String status) {
		super();
		this.id = id;
		this.employee = employee;
		this.leaveType = leaveType;
		this.fromDate = fromDate;
		this.toDate = toDate;
		this.reason = reason;
		this.status = status;
	}

	@Override
	public String toString() {
		return "LeaveRequest [id=" + id + ", employee=" + employee + ", leaveType=" + leaveType + ", fromDate="
				+ fromDate + ", toDate=" + toDate + ", reason=" + reason + ", status=" + status + "]";
	}
    
    
    
}
