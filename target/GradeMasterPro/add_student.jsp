<%@ page import="com.grademasterpro.model.Student" %>
<%@ page session="true" %>
<%
    com.grademasterpro.model.User u = (com.grademasterpro.model.User) session.getAttribute("user");
    if (u == null) { response.sendRedirect(request.getContextPath()+"/login.jsp"); return; }
%>
<html>
<head>
  <title>Add Student</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.min.css"/>
</head>
<body class="container mt-4">
  <h2>Add Student</h2>
  <form method="post" action="${pageContext.request.contextPath}/students">
    <input type="hidden" name="action" value="saveStudent"/>
    <div class="mb-2">
      <label>Student Unique ID</label>
      <input class="form-control" name="studentId" required/>
    </div>
    <div class="mb-2">
      <label>Name</label>
      <input class="form-control" name="name" required/>
    </div>
    <div class="mb-2">
      <label>Class</label>
      <input class="form-control" name="class"/>
    </div>
    <div class="mb-2">
      <label>Date of Birth</label>
      <input type="date" class="form-control" name="dob"/>
    </div>
    <button class="btn btn-primary">Save</button>
  </form>
</body>
</html>
