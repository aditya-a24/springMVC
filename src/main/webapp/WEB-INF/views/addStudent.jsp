<!DOCTYPE html>
<html>
<head>
<title>Add Student</title>
<meta charset="utf-8">

<style>

/* Google Font */
@import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600&display=swap');

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Inter',sans-serif;
}

/* Vanta background container */

#vanta-bg{
position:fixed;
top:0;
left:0;
width:100%;
height:100%;
z-index:-1;
}

/* Center layout */

body{
height:100vh;
display:flex;
align-items:center;
justify-content:center;
}

/* Glass card */

.container{
background:rgba(255,255,255,0.15);
backdrop-filter:blur(12px);
padding:40px;
border-radius:16px;
width:350px;
box-shadow:0 10px 40px rgba(0,0,0,0.2);
border:1px solid rgba(255,255,255,0.2);
animation:fadeIn 0.6s ease;
}

/* Heading */

h2{
text-align:center;
color:white;
margin-bottom:25px;
}

/* Form */

label{
color:white;
font-size:14px;
display:block;
margin-bottom:6px;
}

input{
width:100%;
padding:10px;
border-radius:8px;
border:none;
outline:none;
margin-bottom:20px;
background:rgba(255,255,255,0.9);
}

input:focus{
box-shadow:0 0 0 2px #667eea;
}

/* Button */

button{
width:100%;
padding:12px;
border:none;
border-radius:8px;
background:linear-gradient(135deg,#667eea,#764ba2);
color:white;
font-weight:500;
cursor:pointer;
transition:all 0.3s ease;
}

button:hover{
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
}

</style>

</head>

<body>

<!-- Animated Background -->
<div id="vanta-bg"></div>

<div class="container">

<h2>Add Student</h2>

<form action="saveStudent" method="post">

<label>Student Name</label>
<input type="text" name="name" required>

<button type="submit">Save Student</button>

</form>

</div>


<!-- Vanta Scripts -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/three.js/r134/three.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/vanta@latest/dist/vanta.birds.min.js"></script>

<script>

VANTA.BIRDS({
  el: "#vanta-bg",
  mouseControls: true,
  touchControls: true,
  gyroControls: false,
  minHeight: 200,
  minWidth: 200,
  scale: 1,
  scaleMobile: 1,
  backgroundColor: 0x0f172a,
  color1: 0xff00ff,
  color2: 0x00ffff,
  birdSize: 1.2,
  wingSpan: 20,
  speedLimit: 5
})

</script>

</body>
</html>