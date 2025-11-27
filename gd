<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Neon Geometry Dash</title>
<style>
body { margin:0; background:black; color:white; font-family:sans-serif; }
#menu { display:flex; flex-wrap:wrap; gap:10px; padding:20px; }
#menu button { background:#0ff; border:none; color:black; padding:10px 15px; cursor:pointer; font-weight:bold; }
canvas { display:none; background:#111; margin:0 auto; display:block; border:2px solid #0ff; }
</style>
</head>
<body>

<div id="menu">
  <h1>Neon Geometry Dash</h1>
  <div id="levels"></div>
</div>

<canvas id="game" width="900" height="500"></canvas>

<script>
// ================== LEVELS ==================
const LEVELS = {
1:{music:"", speed:8, obstacles:[{x:900,y:440,w:40,h:60},{x:1100,y:440,w:40,h:60},{x:1500,y:440,w:40,h:60},{x:1545,y:440,w:40,h:60},{x:1590,y:440,w:40,h:60},{x:2000,y:440,w:40,h:90},{x:2400,y:440,w:40,h:90},{x:3000,y:440,w:40,h:60},{x:3045,y:440,w:40,h:60},{x:3090,y:440,w:40,h:60}]},
2:{music:"", speed:9, obstacles:[{x:850,y:440,w:40,h:65},{x:1200,y:440,w:40,h:60},{x:1240,y:440,w:40,h:60},{x:1280,y:440,w:40,h:60},{x:1650,y:440,w:40,h:120},{x:1800,y:410,w:40,h:150},{x:2200,y:440,w:40,h:60},{x:2235,y:440,w:40,h:60},{x:2270,y:440,w:40,h:60},{x:2700,y:440,w:40,h:85},{x:3000,y:440,w:40,h:85}]},
3:{music:"", speed:10, obstacles:[{x:900,y:440,w:40,h:70},{x:1250,y:420,w:40,h:90},{x:1600,y:440,w:40,h:70},{x:2000,y:440,w:40,h:60},{x:2045,y:440,w:40,h:60},{x:2090,y:440,w:40,h:60},{x:2500,y:400,w:40,h:110},{x:2800,y:430,w:40,h:80},{x:3100,y:440,w:40,h:80},{x:3500,y:440,w:40,h:60},{x:3540,y:440,w:40,h:60},{x:3580,y:440,w:40,h:60},{x:3620,y:440,w:40,h:60}]},
// ... continue levels 4-22 exactly as LEVELS.js above
22:{music:"", speed:14, obstacles:[{x:900,y:440,w:40,h:100},{x:1300,y:440,w:40,h:60},{x:1340,y:440,w:40,h:60},{x:1380,y:440,w:40,h:60},{x:1420,y:440,w:40,h:60},{x:1800,y:420,w:40,h:100},{x:2200,y:440,w:40,h:60},{x:2240,y:440,w:40,h:60},{x:2280,y:440,w:40,h:60},{x:2320,y:440,w:40,h:60},{x:2700,y:440,w:40,h:150},{x:3200,y:440,w:40,h:70},{x:3240,y:440,w:40,h:70},{x:3280,y:440,w:40,h:70}]}
};

// ================== GAME STATE ==================
const canvas = document.getElementById("game");
const ctx = canvas.getContext("2d");
let currentLevel = null;
let player = null;
let running = false;

// ================== PLAYER ==================
class Player {
  constructor() { this.x=100; this.y=400; this.w=30; this.h=30; this.vy=0; this.gravity=0.7; this.jump=12; }
  update() {
    this.vy += this.gravity;
    this.y += this.vy;
    if(this.y + this.h > 440) { this.y=440-this.h; this.vy=0; }
  }
  jumpAction() { if(this.y + this.h >= 440) this.vy=-this.jump; }
}

// ================== INPUT ==================
window.addEventListener("keydown", e => { if(e.code==="Space") player.jumpAction(); });

// ================== RENDERER ==================
function draw() {
  ctx.fillStyle="#111"; ctx.fillRect(0,0,canvas.width,canvas.height);
  // Player
  ctx.fillStyle="#0ff";
  ctx.fillRect(player.x, player.y, player.w, player.h);
  // Obstacles
  ctx.fillStyle="#f0f";
  currentLevel.obstacles.forEach(o => {
    o.x -= currentLevel.speed;
    ctx.fillRect(o.x,o.y,o.w,o.h);
  });
}

// ================== COLLISION ==================
function checkCollision() {
  return currentLevel.obstacles.some(o => {
    return player.x < o.x + o.w && player.x + player.w > o.x &&
           player.y < o.y + o.h && player.y + player.h > o.y;
  });
}

// ================== GAME LOOP ==================
function loop() {
  if(!running) return;
  player.update();
  draw();
  if(checkCollision()){ alert("Game Over!"); running=false; canvas.style.display="none"; document.getElementById("menu").style.display="flex"; return; }
  requestAnimationFrame(loop);
}

// ================== START LEVEL ==================
function startLevel(num) {
  currentLevel = JSON.parse(JSON.stringify(LEVELS[num])); // clone obstacles
  player = new Player();
  running = true;
  document.getElementById("menu").style.display="none";
  canvas.style.display="block";
  loop();
}

// ================== BUILD MENU ==================
function buildMenu() {
  let div = document.getElementById("levels");
  for(let i=1;i<=22;i++){
    let btn = document.createElement("button");
    btn.innerText="Level "+i;
    btn.onclick=()=>startLevel(i);
    div.appendChild(btn);
  }
}

// ================== INIT ==================
window.onload = buildMenu;

</script>
</body>
</html>
