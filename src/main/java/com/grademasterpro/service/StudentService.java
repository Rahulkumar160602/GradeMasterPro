package com.grademasterpro.service;

import com.grademasterpro.dao.StudentDAO;
import com.grademasterpro.dao.GradeDAO;
import com.grademasterpro.dao.AuditDAO;
import com.grademasterpro.model.Student;
import com.grademasterpro.model.Grade;
import com.grademasterpro.model.Audit;

import java.util.List;
import java.util.DoubleSummaryStatistics;

public class StudentService {
    private StudentDAO studentDAO = new StudentDAO();
    private GradeDAO gradeDAO = new GradeDAO();
    private AuditDAO auditDAO = new AuditDAO();

    public String addOrUpdateStudent(Student s, String currentUser) {
        // student save in its own session
        boolean success = studentDAO.save(s);

        if (!success) {
            return "⚠️ Student with ID " + s.getStudentId() + " already exists!";
        }

        // audit save in its own session
        Audit audit = new Audit();
        audit.setUsername(currentUser);
        audit.setAction("SAVE_STUDENT");
        audit.setDetails("Saved student: " + s.getStudentId());
        auditDAO.save(audit);

        return "✅ Student saved successfully!";
    }

    public void addGrade(Grade g, String currentUser) {
        // grade save in its own session
        gradeDAO.save(g);

        // audit save in its own session
        Audit audit = new Audit();
        audit.setUsername(currentUser);
        audit.setAction("ADD_GRADE");
        audit.setDetails("Grade for studentId=" + g.getStudent().getStudentId() +
                         ", subject=" + g.getSubject() +
                         ", score=" + g.getScore());
        auditDAO.save(audit);

        // TODO: trigger email notification (JavaMail) and chart update (JFreeChart)
    }

    public List<Student> listAllStudents() {
        return studentDAO.listAll();
    }

    public Student getStudentByStudentId(String studentId) {
        return studentDAO.getByStudentId(studentId);
    }

    public Student getStudentByDbId(int id) {
        return studentDAO.getById(id);
    }

    public void deleteStudent(Student s, String currentUser) {
        // student delete in its own session
        studentDAO.delete(s);

        // audit save in its own session
        Audit audit = new Audit();
        audit.setUsername(currentUser);
        audit.setAction("DELETE_STUDENT");
        audit.setDetails("Deleted student: " + s.getStudentId());
        auditDAO.save(audit);
    }

    public double classAverage() {
        List<Student> students = listAllStudents();
        DoubleSummaryStatistics stats = students.stream()
                .flatMap(st -> st.getGrades().stream())
                .mapToDouble(Grade::getScore)
                .summaryStatistics();
        return stats.getCount() == 0 ? 0.0 : stats.getAverage();
    }

    // Other methods: search, filter, top students etc.
}
