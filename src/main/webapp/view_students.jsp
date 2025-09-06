<%@ page import="java.util.List" %>
<%@ page import="com.grademasterpro.model.Student" %>
<%@ page import="com.grademasterpro.model.Grade" %>
<%@ page session="true" %>
<%
    com.grademasterpro.model.User u = (com.grademasterpro.model.User) session.getAttribute("user");
    if (u == null) { response.sendRedirect(request.getContextPath()+"/login.jsp"); return; }
    List<Student> students = (List<Student>) request.getAttribute("students");
%>
<html>
<head>
  <title>Students</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.min.css"/>
  <style>
    body {
      /* Neon gradient background */
      background: linear-gradient(135deg, #0f0c29, #302b63, #24243e);
      font-family: "Segoe UI", Arial, sans-serif;
      margin: 0;
      padding: 30px;
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: flex-start;
    }
    .wrapper {
      background: #ffffffee; /* semi-transparent white */
      border-radius: 14px;
      padding: 28px;
      max-width: 1100px;
      width: 100%;
      margin: auto;
      box-shadow: 0 8px 25px rgba(0,0,0,0.25), 0 0 30px rgba(99,102,241,0.4);
    }
    h2 {
      margin: 0;
      font-size: 26px;
      color: #1f2937;
      font-weight: 700;
    }
    .topbar {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 22px;
    }
    .table {
      border-radius: 10px;
      overflow: hidden;
      box-shadow: 0 3px 12px rgba(0,0,0,0.08);
    }
    .table th {
      background: linear-gradient(90deg, #6366f1, #8b5cf6);
      color: #fff;
      font-weight: 600;
      text-align: center;
      vertical-align: middle;
    }
    .table td {
      background: #fafafa;
      vertical-align: middle;
    }
    .table tr:nth-child(even) td {
      background: #f3f6fb;
    }
    .grade-list {
      margin: 0;
      padding-left: 18px;
    }
    .grade-list li {
      margin-bottom: 3px;
      font-size: 14px;
    }
    .grade-form {
      margin-top: 10px;
    }
    .grade-form input {
      font-size: 13px;
      border-radius: 6px;
    }
    .btn-sm {
      padding: 5px 12px;
      font-size: 13px;
      border-radius: 6px;
    }
    /* Back button style */
    .btn-secondary.btn-sm {
      background: linear-gradient(90deg, #06b6d4, #3b82f6);
      border: none;
      color: #fff;
      font-weight: 600;
      transition: 0.3s ease;
    }
    .btn-secondary.btn-sm:hover {
      opacity: 0.9;
    }
  </style>
</head>
<body>

  <div class="wrapper">
    <div class="topbar">
      <h2>All Students</h2>
      <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-secondary btn-sm">Back</a>
    </div>

    <table class="table table-bordered table-hover">
      <thead>
        <tr>
          <th>#</th>
          <th>Student ID</th>
          <th>Name</th>
          <th>Class</th>
          <th>Grades</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody>
      <%
        int i=1;
        if (students != null && !students.isEmpty()) {
          for (Student s : students) {
      %>
        <tr>
          <td class="text-center"><%= i++ %></td>
          <td class="text-center"><%= s.getStudentId() %></td>
          <td><%= s.getName() %></td>
          <td class="text-center"><%= s.getStudentClass() %></td>
          <td>
            <ul class="grade-list">
              <% for (Grade g : s.getGrades()) { %>
                <li>
                  <strong><%= g.getSubject() %></strong>: <%= g.getScore() %>
                  <form method="post" action="${pageContext.request.contextPath}/students" style="display:inline">
                    <input type="hidden" name="action" value="deleteGrade"/>
                    <input type="hidden" name="gradeId" value="<%= g.getId() %>"/>
                  </form>
                </li>
              <% } %>
            </ul>
            <form method="post" action="${pageContext.request.contextPath}/students" class="grade-form d-flex flex-wrap gap-2">
              <input type="hidden" name="action" value="addGrade"/>
              <input type="hidden" name="studentDbId" value="<%= s.getId() %>"/>
              <input name="subject" placeholder="Subject" required class="form-control form-control-sm" style="width:140px"/>
              <input name="score" placeholder="Score" required class="form-control form-control-sm" style="width:90px"/>
              <button class="btn btn-sm btn-primary">Add</button>
            </form>
          </td>
          <td class="text-center">
            <a class="btn btn-sm btn-danger" href="${pageContext.request.contextPath}/students?op=delete&id=<%= s.getId() %>"
               onclick="return confirm('Delete this student?');">Delete</a>
          </td>
        </tr>
      <% } } else { %>
        <tr><td colspan="6" class="text-center">No students found.</td></tr>
      <% } %>
      </tbody>
    </table>
  </div>

</body>
</html>
