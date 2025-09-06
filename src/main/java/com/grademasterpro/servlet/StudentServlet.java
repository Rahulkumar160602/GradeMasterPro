package com.grademasterpro.servlet;

import com.grademasterpro.model.Student;
import com.grademasterpro.model.Grade;
import com.grademasterpro.model.User;
import com.grademasterpro.service.StudentService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@WebServlet("/students")
public class StudentServlet extends HttpServlet {
    private StudentService service = new StudentService();
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

    private User getCurrentUser(HttpServletRequest req){
        return (User) req.getSession().getAttribute("user");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String op = req.getParameter("op");
        User u = getCurrentUser(req);
        if (u == null) {
            resp.sendRedirect(req.getContextPath()+"/login.jsp");
            return;
        }

        if ("list".equals(op) || op == null) {
            List<Student> students = service.listAllStudents();
            req.setAttribute("students", students);
            req.getRequestDispatcher("/view_students.jsp").forward(req, resp);
            return;
        }

        if ("add".equals(op)){
            req.getRequestDispatcher("/add_student.jsp").forward(req, resp);
            return;
        }

        if ("delete".equals(op)){
            String sid = req.getParameter("id");
            if(sid != null){
                Student s = service.getStudentByDbId(Integer.parseInt(sid));
                if (s != null) {
                    service.deleteStudent(s, u.getUsername());
                }
            }
            resp.sendRedirect(req.getContextPath()+"/students?op=list");
            return;
        }

        resp.sendError(404);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        User u = getCurrentUser(req);
        if (u == null) { resp.sendRedirect(req.getContextPath()+"/login.jsp"); return; }

        String action = req.getParameter("action");
        if ("saveStudent".equals(action)){
            String studentId = req.getParameter("studentId");
            String name = req.getParameter("name");
            String className = req.getParameter("class");
            String dob = req.getParameter("dob");

            Student s = new Student();
            s.setStudentId(studentId);
            s.setName(name);
            s.setStudentClass(className);
            try {
                s.setDateOfBirth(dob != null && !dob.isEmpty() ? sdf.parse(dob) : null);
            } catch (Exception ex){}

            service.addOrUpdateStudent(s, u.getUsername());
            resp.sendRedirect(req.getContextPath()+"/students?op=list");
            return;
        }

        if ("addGrade".equals(action)){
            String studentDbId = req.getParameter("studentDbId");
            String subject = req.getParameter("subject");
            String scoreStr = req.getParameter("score");

            Student s = service.getStudentByDbId(Integer.parseInt(studentDbId));
            if (s != null){
                Grade g = new Grade();
                g.setStudent(s);
                g.setSubject(subject);
                g.setScore(Double.parseDouble(scoreStr));
                service.addGrade(g, u.getUsername());
            }
            resp.sendRedirect(req.getContextPath()+"/students?op=list");
            return;
        }

        resp.sendError(400);
    }
}
