<%-- 
    Document   : register
    Created on : 19 Sep, 2025, 3:48:01 PM
    Author     : admin
--%>
<%-- 
    Document   : register
    Created on : 20 Sep, 2025
    Author     : admin
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Registration</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f4f6f9;
        }

        /* Navbar */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #007BFF;
            padding: 15px 30px;
            color: white;
        }
        .navbar h2 {
            margin: 0;
            font-size: 22px;
            font-weight: bold;
        }
        .navbar ul {
            list-style: none;
            margin: 0;
            padding: 0;
            display: flex;
        }
        .navbar ul li {
            margin-left: 20px;
        }
        .navbar ul li a {
            color: white;
            text-decoration: none;
            font-weight: bold;
        }
        .navbar ul li a:hover {
            text-decoration: underline;
        }

        /* Form Container */
        .form-container {
            background: white;
            padding: 30px;
            margin: 50px auto;
            border-radius: 10px;
            width: 600px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
        }
        h2 {
            text-align: center;
            color: #007BFF;
        }
        table {
            width: 100%;
            border-spacing: 15px;
        }
        td {
            color: black;
            font-weight: bold;
        }
        input, select {
            width: 95%;
            padding: 8px;
            border-radius: 5px;
            border: 1px solid #ccc;
        }
        button {
            margin-top: 20px;
            width: 100%;
            padding: 12px;
            background: #007BFF;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
        }
        button:hover {
            background: #0056b3;
        }
    </style>
</head>
<body>

    <!-- Navbar -->
    <div class="navbar">
        <h2>☁ Trojan Detection System</h2>
        <ul>
            <li><a href="index.jsp">Home</a></li>
            <li><a href="login.jsp?role=USER">User</a></li>
            <li><a href="login.jsp?role=ADMIN">Admin</a></li>
            <li><a href="#">Cloud</a></li>
        </ul>
    </div>

    <!-- Registration Form -->
    <div class="form-container">
        <h2>User Registration</h2>
        <form action="registerservlet" method="post">
            <table>
                <tr>
                    <td>User Name:</td>
                    <td><input type="text" name="name" required pattern="[A-Za-z]+" title="Name should not contain numbers"/></td>
                </tr>
                <tr>
                    <td>Password:</td>
                    <td><input type="password" name="password" required pattern="(?=.*\d)(?=.*[a-z]).{8,}" title="Must contain at least one number and lowercase letter, and at least 8 characters"/></td>
                </tr>
                <tr>
                    <td>Email Address:</td>
                    <td><input type="email" name="email" required title="Enter a valid Gmail address (e.g. abc@gmail.com)" pattern="[a-zA-Z0-9._%+-]+@gmail\.com$" /></td>
                </tr>
                <tr>
                    <td>Mobile Number:</td>
                    <td><input type="text" name="mobile" required pattern="[6789][0-9]{9}" title="Must be a valid 10-digit Indian number"/></td>
                </tr>
                
                <tr>
                    <td>Date of Birth:</td>
                    <td><input type="date" name="dob" required/></td>
                </tr>
                <tr>
                    <td>Gender:</td>
                    <td>
                        <select name="gender" required>
                            <option value="">--Select--</option>
                            <option value="Male">Male</option>
                            <option value="Female">Female</option>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td>Pincode:</td>
                    <td><input type="text" name="pincode" required pattern="[0-9]{6}" title="Pincode must be 6 digits"/></td>
                </tr>
                <tr>
                    <td>Location:</td>
                    <td><input type="text" name="location" required pattern="[A-Za-z ]+" title="Only letters allowed"/></td>
                </tr>
                
                
            </table>
            <button type="submit">Register</button>
        </form>
    </div>

</body>
</html>
