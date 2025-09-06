package com.grademasterpro.model;

import java.util.Set;
import java.util.HashSet;
import java.util.Date;

public class Student {
    private Integer id;
    private String studentId;
    private String name;
    private String studentClass;
    private Date dateOfBirth;

    private Set<Grade> grades = new HashSet<>();

    public Student() {}

    // getters and setters
    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getStudentId() { return studentId; }
    public void setStudentId(String studentId) { this.studentId = studentId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getStudentClass() { return studentClass; }
    public void setStudentClass(String studentClass) { this.studentClass = studentClass; }

    public Date getDateOfBirth() { return dateOfBirth; }
    public void setDateOfBirth(Date dateOfBirth) { this.dateOfBirth = dateOfBirth; }

    public Set<Grade> getGrades() { return grades; }
    public void setGrades(Set<Grade> grades) { this.grades = grades; }

    public void addGrade(Grade g){
        g.setStudent(this);
        this.grades.add(g);
    }
}
