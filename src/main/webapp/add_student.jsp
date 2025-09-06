<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.grademasterpro.model.Student" %>
<%@ page session="true" %>
<%
    com.grademasterpro.model.User u = (com.grademasterpro.model.User) session.getAttribute("user");
    if (u == null) { response.sendRedirect(request.getContextPath()+"/login.jsp"); return; }
%>
<!doctype html>
<html>
<head>
  <meta charset="UTF-8"/>
  <title>Add Student</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/bootstrap.min.css"/>
  <style>
    /* Page background */
    body {
      background: linear-gradient(135deg, #74ebd5 0%, #9face6 100%);
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      font-family: "Segoe UI", Arial, sans-serif;
      margin: 0;
      padding: 40px 12px;
    }

    /* Card */
    .card {
      background: #ffffff;
      padding: 36px 28px;
      border-radius: 14px;
      box-shadow: 0 12px 30px rgba(10, 20, 40, 0.12);
      width: 420px;
      transition: transform 0.18s ease, box-shadow 0.18s ease;
    }
    .card:hover { transform: translateY(-6px); box-shadow: 0 18px 45px rgba(10,20,40,0.16); }

    h2 {
      text-align: center;
      font-weight: 600;
      color: #1f2937;
      margin: 0 0 18px 0;
      font-size: 22px;
    }

    label {
      display: block;
      margin-bottom: 6px;
      color: #334155;
      font-weight: 500;
      font-size: 13px;
    }

    .form-control {
      width: 100%;
      padding: 10px 12px;
      border-radius: 8px;
      border: 1px solid #d1d5db;
      font-size: 14px;
      box-sizing: border-box;
      transition: border-color 0.15s ease, box-shadow 0.15s ease;
    }
    .form-control:focus {
      outline: none;
      border-color: #6c63ff;
      box-shadow: 0 0 0 6px rgba(108,99,255,0.12);
    }

    .mb-3 { margin-bottom: 16px; }

    .btn-save {
      display: inline-block;
      width: 100%;
      padding: 12px;
      font-size: 15px;
      font-weight: 600;
      color: #fff;
      background: linear-gradient(90deg,#6c63ff,#4b46d6);
      border: none;
      border-radius: 10px;
      cursor: pointer;
      transition: transform 0.12s ease, box-shadow 0.12s ease;
    }
    .btn-save:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(75,70,214,0.18); }

    /* Responsive */
    @media (max-width: 480px) {
      .card { width: 100%; padding: 28px; }
      h2 { font-size: 20px; }
    }
  </style>
</head>
<body>
  <div class="card" role="region" aria-label="Add Student form">
    <h2>Add Student</h2>
    <form method="post" action="${pageContext.request.contextPath}/students" autocomplete="off">
      <input type="hidden" name="action" value="saveStudent"/>

      <div class="mb-3">
        <label for="studentId">Student Unique ID</label>
        <input id="studentId" name="studentId" class="form-control" required />
      </div>

      <div class="mb-3">
        <label for="name">Name</label>
        <input id="name" name="name" class="form-control" required />
      </div>

      <div class="mb-3">
        <label for="clazz">Class</label>
        <input id="clazz" name="class" class="form-control" />
      </div>

      <div class="mb-3">
        <label for="dob">Date of Birth</label>
        <input id="dob" type="date" name="dob" class="form-control" />
      </div>

      <button type="submit" class="btn-save">Save</button>
    </form>
  </div>
</body>
</html>
