<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html><html><head><title>Urban Farming | Login</title><link rel="stylesheet" href="css/style.css"></head>
<body class="login-bg"><main class="login-card"><div class="brand">🌱 Urban Farming</div><h1>Welcome back</h1><p>Sign in to manage your urban farm.</p>
<% if(request.getAttribute("error")!=null){ %><p class="error"><%=request.getAttribute("error")%></p><% } %>
<form method="post" action="login"><label>Email</label><input type="email" name="email" required placeholder="you@example.com"><label>Password</label><input type="password" name="password" required placeholder="Your password"><button type="submit">Sign in</button></form>
<p class="hint">Demo: farmer@farm.local / farm123</p></main></body></html>