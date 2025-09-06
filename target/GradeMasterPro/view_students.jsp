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
</head>
<body class="container mt-4">
  <h2>All Students</h2>
  <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-secondary mb-3">Back</a>

  <table class="table table-striped">
    <thead>
      <tr>
        <th>#</th><th>Student ID</th><th>Name</th><th>Class</th><th>Grades</th><th>Actions</th>
      </tr>
    </thead>
    <tbody>
    <%
      int i=1;
      if (students != null) {
        for (Student s : students) {
    %>
      <tr>
        <td><%= i++ %></td>
        <td><%= s.getStudentId() %></td>
        <td><%= s.getName() %></td>
        <td><%= s.getStudentClass() %></td>
        <td>
          <ul>
            <% for (Grade g : s.getGrades()) { %>
              <li><%= g.getSubject() %> : <%= g.getScore() %> 
                  <form style="display:inline" method="post" action="${pageContext.request.contextPath}/students">
                    <input type="hidden" name="action" value="deleteGrade"/>
                    <input type="hidden" name="gradeId" value="<%= g.getId() %>"/>
                    <!-- implement deleteGrade handling in servlet if desired -->
                  </form>
              </li>
            <% } %>
          </ul>

          <!-- Add grade form -->
          <form method="post" action="${pageContext.request.contextPath}/students" class="d-flex gap-2">
            <input type="hidden" name="action" value="addGrade"/>
            <input type="hidden" name="studentDbId" value="<%= s.getId() %>"/>
            <input name="subject" placeholder="Subject" required class="form-control form-control-sm" style="width:150px"/>
            <input name="score" placeholder="Score" required class="form-control form-control-sm" style="width:100px"/>
            <button class="btn btn-sm btn-primary">Add</button>
          </form>
        </td>
        <td>
          <a class="btn btn-sm btn-danger" href="${pageContext.request.contextPath}/students?op=delete&id=<%= s.getId() %>">Delete</a>
          <!-- Edit page could be added -->
        </td>
      </tr>
    <% } } %>
    </tbody>
  </table>
</body>
</html>
