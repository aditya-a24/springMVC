<!DOCTYPE html>
<html>
<head>
<title>Student</title>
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

/* Background */

body{
height:100vh;
display:flex;
align-items:center;
justify-content:center;
overflow:hidden;
}

/* Canvas Background */

#canvas{
position:fixed;
top:0;
left:0;
width:100%;
height:100%;
z-index:-1;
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
animation:fadeIn 0.6s ease;
}

/* Heading */

h1{
color:white;
margin-bottom:30px;
}

/* Buttons */

.btn{
display:inline-block;
padding:12px 20px;
margin:10px;
border-radius:8px;
text-decoration:none;
font-weight:500;
transition:all 0.3s ease;
}

.btn-primary{
background:linear-gradient(135deg,#667eea,#764ba2);
color:white;
}

.btn-primary:hover{
transform:translateY(-3px);
box-shadow:0 10px 25px rgba(0,0,0,0.2);
}

.btn-secondary{
background:white;
color:#0f172a;
}

.btn-secondary:hover{
background:#f1f5f9;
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
<canvas id="canvas"></canvas>

<div class="container">

<h1>Student Management</h1>

<a class="btn btn-primary" href="addStudentForm">Add Student</a>

<a class="btn btn-secondary" href="showStudents">Show Students</a>

</div>

<script type="module">

import TubesCursor from "https://cdn.jsdelivr.net/npm/threejs-components@0.0.19/build/cursors/tubes1.min.js"

const app = TubesCursor(document.getElementById('canvas'), {
  tubes: {
    colors: ["#f967fb", "#53bc28", "#6958d5"],
    lights: {
      intensity: 200,
      colors: ["#83f36e", "#fe8a2e", "#ff008a", "#60aed5"]
    }
  }
})

document.body.addEventListener('click', () => {
  const colors = randomColors(3)
  const lightsColors = randomColors(4)
  app.tubes.setColors(colors)
  app.tubes.setLightsColors(lightsColors)
})

function randomColors(count) {
  return new Array(count)
    .fill(0)
    .map(() => "#" + Math.floor(Math.random() * 16777215).toString(16).padStart(6, '0'))
}

</script>

</body>
</html>