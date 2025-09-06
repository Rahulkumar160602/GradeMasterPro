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
  <style>
    /* Fancy neon gradient background */
    body {
      margin: 0;
      padding: 40px 20px;
      font-family: "Segoe UI", Arial, sans-serif;
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: flex-start;
      background: linear-gradient(270deg, #ff00cc, #3333ff, #00ffcc, #ff9900);
      background-size: 800% 800%;
      animation: gradientShift 20s ease infinite;
      -webkit-font-smoothing: antialiased;
      -moz-osx-font-smoothing: grayscale;
    }

    @keyframes gradientShift {
      0% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
      100% { background-position: 0% 50%; }
    }

    /* Dashboard card */
    .dashboard-card {
      background: #ffffff;
      border-radius: 12px;
      padding: 24px;
      box-shadow: 0 6px 22px rgba(0, 0, 0, 0.2);
      max-width: 960px;
      width: 100%;
    }

    .header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      gap: 12px;
      flex-wrap: wrap;
    }

    .app-title {
      font-size: 26px;
      font-weight: 700;
      color: #213547;
      margin: 0;
    }

    .user-info {
      font-size: 14px;
      color: #4b5563;
      text-align: right;
    }

    .user-info strong {
      color: #111827;
    }

    .actions {
      margin-top: 18px;
      display:flex;
      gap:12px;
      flex-wrap:wrap;
    }

    .btn-action {
      min-width: 150px;
      padding: 10px 16px;
      font-weight: 600;
      border-radius: 8px;
    }

    .stat-card {
      background: #f7fafc;
      border-radius: 10px;
      padding: 16px;
      margin-top: 20px;
      border: 1px solid rgba(99,102,241,0.04);
    }

    .stat-card h4 {
      margin: 0 0 8px 0;
      font-size: 18px;
      color: #1f2937;
    }

    .stat-value {
      font-size: 20px;
      font-weight: 700;
      color: #16a34a;
    }

    hr.divider {
      border: none;
      border-top: 1px solid #e6eef7;
      margin: 18px 0;
    }

    /* Responsive small screens */
    @media (max-width: 575px) {
      .dashboard-card { padding: 18px; }
      .app-title { font-size: 22px; }
      .btn-action { min-width: 120px; padding: 8px 12px; }
      body { padding: 20px 12px; }
    }
  </style>
</head>
<body>

  <div class="dashboard-card">

    <!-- Header -->
    <div class="header">
      <h1 class="app-title">GradeMasterPro</h1>

      <div class="user-info">
        Logged in as: <strong><%= u.getUsername() %></strong>
        (<span style="color:#2563eb;"><%= u.getRole() %></span>)
        <a href="${pageContext.request.contextPath}/auth?action=logout"
           class="btn btn-sm btn-outline-secondary" style="margin-left:10px; vertical-align:middle;">
           Logout
        </a>
      </div>
    </div>

    <hr class="divider"/>

    <!-- Actions -->
    <div class="actions">
      <a href="${pageContext.request.contextPath}/students?op=list"
         class="btn btn-primary btn-action">View Students</a>

      <a href="${pageContext.request.contextPath}/students?op=add"
         class="btn btn-success btn-action">Add Student</a>
    </div>

    <!-- Statistics -->
    <div class="stat-card">
      <h4>Class Average</h4>
      <%
        com.grademasterpro.service.StudentService ss = new com.grademasterpro.service.StudentService();
        double avg = ss.classAverage();
      %>
      <p style="margin:6px 0 0 0; font-size:15px; color:#374151;">
        Average score (all students and subjects):
        <span class="stat-value"><%= String.format("%.2f", avg) %></span>
      </p>
    </div>

  </div>

</body>
</html>
