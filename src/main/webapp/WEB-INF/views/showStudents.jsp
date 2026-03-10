<%@ page import="java.util.List" %>
<%@ page import="entity.Student" %>

<!DOCTYPE html>
<html>
<head>
<title>All Students</title>
<meta charset="utf-8">

<style>

/* Font */
@import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600&display=swap');

/* Reset */
*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Inter',sans-serif;
}

/* Full screen layout */

html, body{
height:100%;
width:100%;
margin:0;
overflow:hidden;
}

/* App container */

#app{
position:relative;
width:100%;
height:100%;
display:flex;
align-items:center;
justify-content:center;
}

/* Liquid background */

#canvas{
position:fixed;
top:0;
left:0;
width:100%;
height:100%;
z-index:-1;
}

/* Glass container */

.container{
width:90%;
max-width:700px;
background:rgba(255,255,255,0.15);
backdrop-filter:blur(12px);
padding:30px;
border-radius:16px;
box-shadow:0 10px 40px rgba(0,0,0,0.25);
border:1px solid rgba(255,255,255,0.2);
}

/* Heading */

h2{
color:white;
margin-bottom:20px;
}

/* Message */

.message{
background:rgba(255,255,255,0.85);
padding:10px;
border-radius:8px;
margin-bottom:15px;
color:#0f172a;
}

/* Table */

table{
width:100%;
border-collapse:collapse;
background:white;
border-radius:10px;
overflow:hidden;
}

th{
background:#0f172a;
color:white;
padding:12px;
}

td{
padding:12px;
border-bottom:1px solid #eee;
}

tr:hover{
background:#f5f7ff;
}

/* Buttons */

.btn{
padding:6px 12px;
border-radius:6px;
text-decoration:none;
font-size:13px;
margin-right:5px;
transition:0.2s;
}

.delete{
background:#ef4444;
color:white;
}

.delete:hover{
background:#dc2626;
}

.update{
background:#22c55e;
color:white;
}

.update:hover{
background:#16a34a;
}

.add-btn{
display:inline-block;
margin-top:20px;
padding:10px 16px;
border-radius:8px;
background:linear-gradient(135deg,#667eea,#764ba2);
color:white;
text-decoration:none;
transition:0.3s;
}

.add-btn:hover{
transform:translateY(-2px);
box-shadow:0 5px 20px rgba(0,0,0,0.2);
}

</style>

</head>

<body>

<div id="app">

<canvas id="canvas"></canvas>

<div class="container">

<h2>Student List</h2>

<div class="message">${message}</div>

<table>

<tr>
<th>ID</th>
<th>Name</th>
<th>Action</th>
</tr>

<%
List<Student> students = (List<Student>) request.getAttribute("students");

if(students != null){
for(Student s : students){
%>

<tr>
<td><%= s.getId() %></td>
<td><%= s.getName() %></td>
<td>
<a class="btn delete" href="deleteStudent?id=<%= s.getId() %>">Delete</a>
<a class="btn update" href="editStudent?id=<%= s.getId() %>">Update</a>
</td>
</tr>

<%
}
}
%>

</table>

<a class="add-btn" href="addStudentForm">Add Student</a>

</div>

</div>


<!-- Liquid Background Script -->
<script type="module">

import LiquidBackground from "https://cdn.jsdelivr.net/npm/threejs-components@0.0.27/build/backgrounds/liquid1.min.js";

const app = LiquidBackground(document.getElementById("canvas"));

app.loadImage("https://assets.codepen.io/33787/liquid.webp");

app.liquidPlane.material.metalness = 0.75;
app.liquidPlane.material.roughness = 0.25;
app.liquidPlane.uniforms.displacementScale.value = 5;

app.setRain(false);

</script>

</body>
</html>