<%@ page import="com.grademasterpro.model.User" %>
<%@ page session="true" %>
<%
    User u = (User) session.getAttribute("user");
    if (u == null) {
        response.sendRedirect(request.getContextPath()+"/login.jsp");
        return;
    }
%>
<html>
<head>
  <title>GradeMasterPro - Home</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.min.css"/>
</head>
<body class="container mt-4">
  <div class="d-flex justify-content-between align-items-center">
    <h1>GradeMasterPro</h1>
    <div>
      Logged in as: <strong><%= u.getUsername() %></strong> (<%= u.getRole() %>)
      <a href="${pageContext.request.contextPath}/auth?action=logout" class="btn btn-sm btn-secondary ms-2">Logout</a>
    </div>
  </div>

  <hr/>
  <a href="${pageContext.request.contextPath}/students?op=list" class="btn btn-primary">View Students</a>
  <a href="${pageContext.request.contextPath}/students?op=add" class="btn btn-success">Add Student</a>

  <div class="mt-4">
    <h4>Class Average</h4>
    <% 
      com.grademasterpro.service.StudentService ss = new com.grademasterpro.service.StudentService();
      double avg = ss.classAverage();
    %>
    <p>Average score (all students & subjects): <strong><%= String.format("%.2f", avg) %></strong></p>
  </div>
</body>
</html>
