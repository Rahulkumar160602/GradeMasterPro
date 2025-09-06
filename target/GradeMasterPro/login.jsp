<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>GradeMasterPro - Login</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.min.css"/>
</head>
<body class="container mt-5">
  <h2>Login</h2>
  <form method="post" action="${pageContext.request.contextPath}/auth">
    <div class="form-group">
      <label>Username</label>
      <input class="form-control" name="username"/>
    </div>
    <div class="form-group">
      <label>Password</label>
      <input type="password" class="form-control" name="password"/>
    </div>
    <br/>
    <button class="btn btn-primary">Login</button>
    <c:if test="${not empty error}">
      <div class="alert alert-danger mt-2">${error}</div>
    </c:if>
  </form>
</body>
</html>
