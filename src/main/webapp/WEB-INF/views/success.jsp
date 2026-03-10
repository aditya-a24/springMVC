<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<title>Success</title>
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

/* Full screen */

html,body{
height:100%;
width:100%;
margin:0;
}

/* Vanta Background */

#vanta-bg{
position:fixed;
top:0;
left:0;
width:100%;
height:100%;
z-index:-1;
}

/* Center Layout */

body{
display:flex;
align-items:center;
justify-content:center;
}

/* Glass Card */

.container{
background:rgba(255,255,255,0.15);
backdrop-filter:blur(12px);
padding:40px;
border-radius:16px;
text-align:center;
box-shadow:0 10px 40px rgba(0,0,0,0.2);
border:1px solid rgba(255,255,255,0.2);
width:350px;
animation:fadeIn 0.6s ease;
}

/* Message */

.message{
color:white;
font-size:22px;
margin-bottom:30px;
}

/* Buttons */

.btn{
display:block;
text-decoration:none;
padding:12px;
margin-top:10px;
border-radius:8px;
font-weight:500;
transition:all 0.3s ease;
}

.btn-primary{
background:linear-gradient(135deg,#667eea,#764ba2);
color:white;
}

.btn-secondary{
background:white;
color:#0f172a;
}

.btn:hover{
transform:translateY(-2px);
box-shadow:0 8px 20px rgba(0,0,0,0.2);
}

/* Animation */

@keyframes fadeIn{
from{
opacity:0;
transform:translateY(15px);
}
to{
opacity:1;
transform:translateY(0);
}

</style>

</head>

<body>

<!-- Vanta Background -->
<div id="vanta-bg"></div>

<div class="container">

<div class="message">
${message}
</div>

<a class="btn btn-primary" href="addStudentForm">
Add Another Student
</a>

<a class="btn btn-secondary" href="showStudents">
View All Students
</a>

</div>

<!-- Vanta Scripts -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/three.js/r134/three.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/vanta@latest/dist/vanta.globe.min.js"></script>

<script>

VANTA.GLOBE({
  el: "#vanta-bg",
  mouseControls: true,
  touchControls: true,
  gyroControls: false,
  minHeight: 200,
  minWidth: 200,
  scale: 1,
  scaleMobile: 1,
  color: 0x667eea,
  color2: 0xffffff,
  backgroundColor: 0x0f172a
})

</script>

</body>
</html>