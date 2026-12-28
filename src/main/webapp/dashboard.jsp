<%@ page import="com.urbanfarming.model.User" %><%@ page contentType="text/html;charset=UTF-8" %>
<% User user=(User)request.getAttribute("user"); %>
<!DOCTYPE html><html><head><title>Dashboard | Urban Farming</title><link rel="stylesheet" href="css/style.css"></head><body>
<header><a class="brand" href="dashboard">🌱 Urban Farming</a><span><%=user.getFullName()%> · <%=user.getRole()%> &nbsp; <a href="logout">Logout</a></span></header>
<main class="container"><p class="eyebrow">OVERVIEW</p><h1>Welcome, <%=user.getFullName()%></h1><p class="muted">Your farm operations at a glance.</p>
<div class="cards"><a class="tile" href="plots"><b>🪴 Farm plots</b><span>View and register growing areas</span></a>
<div class="tile"><b>🌾 Crops</b><span>Planting and crop progress · planned module</span></div>
<div class="tile"><b>🧰 Equipment</b><span>Farm tools and inventory · planned module</span></div>
<div class="tile"><b>📋 Tasks</b><span>Assignments and deadlines · planned module</span></div>
<div class="tile"><b>🧺 Harvests & sales</b><span>Production and income · planned module</span></div>
<div class="tile"><b>📡 IoT monitoring</b><span>Temperature and soil moisture · planned module</span></div>
<div class="tile"><b>🌿 Agronomy advice</b><span>Crop guidance · planned module</span></div>
</div><p class="notice">Role-based access: <%=user.getRole()%>. This starter currently has working login and plot management; other modules are planned for the next development stage.</p>
</main></body></html>