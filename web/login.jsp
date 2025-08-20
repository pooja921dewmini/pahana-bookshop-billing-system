<%@page contentType="text/html" pageEncoding="UTF-8"%> 
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PAHANA Book Shop - Login</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, sans-serif;
            background: linear-gradient(to right, #f8f3ec, #e9dac6);
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
            margin: 0;
        }
        .login-container {
            background-color: #ffffff;
            padding: 2rem;
            width: 350px;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.1);
            text-align: center;
        }
        .system-title {
            font-size: 1.8rem;
            margin-bottom: 1.2rem;
            color: #6b4226;
            font-weight: bold;
        }
        .form-group {
            margin-bottom: 1rem;
            text-align: left;
        }
        label {
            font-size: 0.9rem;
            color: #6b4226;
            display: block;
            margin-bottom: 0.3rem;
        }
        input[type="text"], input[type="password"] {
            width: 100%;
            padding: 0.6rem;
            border: 1px solid #d1bfa7;
            border-radius: 8px;
            outline: none;
            font-size: 1rem;
            transition: border-color 0.3s ease;
        }
        input[type="text"]:focus, input[type="password"]:focus {
            border-color: #b5835a;
        }
        .button-group {
            display: flex;
            justify-content: space-between;
            margin-top: 1rem;
        }
        .btn {
            padding: 0.6rem 1.2rem;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 1rem;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
        }
        .btn-primary {
            background-color: #b5835a;
            color: #fff;
        }
        .btn-primary:hover {
            background-color: #8c5e3c;
        }
        .btn-secondary {
            background-color: #d1bfa7;
            color: #fff;
        }
        .btn-secondary:hover {
            background-color: #b69d80;
        }
        .error-message {
            color: red;
            margin-bottom: 0.8rem;
            font-size: 0.9rem;
        }
    </style>
</head>
<body>
    <div class="login-container">
        <h1 class="system-title">📚 PAHANA Book Store</h1>
        
        <% 
            String error = request.getParameter("error");
            if ("InvalidCredentials".equals(error)) {
        %>
            <div class="error-message">Invalid username or password.</div>
        <% 
            } else if ("ServerError".equals(error)) {
        %>
            <div class="error-message">A server error occurred. Please try again later.</div>
        <%
            }
        %>

        <form action="<%=request.getContextPath()%>/AuthServlet" method="post">
            <div class="form-group">
                <label for="username">Username</label>
                <input type="text" id="username" name="un" placeholder="Enter your username" required>
            </div>
            
            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="pw" placeholder="Enter your password" required>
            </div>
            
            <div class="button-group">
                <a href="register.jsp" class="btn btn-secondary">Register</a>
                <input type="submit" value="Login" class="btn btn-primary">
            </div>
        </form>
    </div>
</body>
</html>
