<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>GradeMasterPro - Login</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.min.css"/>
  <style>
    body {
      background: url('${pageContext.request.contextPath}/bg.png') no-repeat center center fixed;
      background-size: cover;
      font-family: "Segoe UI", Arial, sans-serif;
      margin: 0;
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
    }
    .login-card {
      background: #ffffffee; /* semi-transparent white */
      padding: 35px 30px;
      border-radius: 12px;
      width: 360px;
      box-shadow: 0 10px 25px rgba(0,0,0,0.25), 0 0 30px rgba(99,102,241,0.3);
      backdrop-filter: blur(6px);
      animation: fadeIn 0.6s ease-out;
    }
    .login-card h2 {
      text-align: center;
      font-size: 26px;
      font-weight: 700;
      margin-bottom: 25px;
      color: #1f2937;
    }
    label {
      font-size: 14px;
      font-weight: 600;
      color: #374151;
      margin-bottom: 5px;
      display: inline-block;
    }
    .form-control {
      border-radius: 8px;
      padding: 10px;
      font-size: 14px;
    }
    .btn-primary {
      background: linear-gradient(90deg, #6366f1, #8b5cf6);
      border: none;
      padding: 10px;
      border-radius: 8px;
      font-weight: 600;
      transition: all 0.3s ease;
    }
    .btn-primary:hover {
      opacity: 0.9;
      transform: translateY(-1px);
    }
    .alert {
      font-size: 14px;
      border-radius: 6px;
      padding: 10px;
    }
    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(-15px); }
      to { opacity: 1; transform: translateY(0); }
    }
  </style>
</head>
<body>

  <div class="login-card">
    <h2>Login</h2>
    <form method="post" action="${pageContext.request.contextPath}/auth">
      <div class="form-group mb-3">
        <label>Username</label>
        <input class="form-control" name="username" required/>
      </div>
      <div class="form-group mb-3">
        <label>Password</label>
        <input type="password" class="form-control" name="password" required/>
      </div>
      <button class="btn btn-primary w-100">Login</button>
      <c:if test="${not empty error}">
        <div class="alert alert-danger mt-3">${error}</div>
      </c:if>
    </form>
  </div>

</body>
</html>
