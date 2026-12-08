<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>NUMBER PENAL</title>

<style>
body{
    background: linear-gradient(135deg, #001f3f, #000814);
    color:#fff;
    font-family:Arial, sans-serif;
    text-align:center;
    margin:0;
    padding:0;
}
.container{
    max-width:420px;
    margin:20px auto;
    padding:20px;
    background: rgba(0, 30, 60, 0.85);
    border: 2px solid #00d2ff;
    border-radius:15px;
    box-shadow: 0 0 20px rgba(0, 210, 255, 0.5);
}
.box{
    background: rgba(0, 0, 0, 0.4);
    border: 1px solid #00d2ff;
    border-radius: 10px;
    padding: 12px;
    margin: 10px 0;
    box-shadow: inset 0 0 10px rgba(0, 210, 255, 0.3);
}
.glow-text{
    text-shadow: 0 0 8px #00ffff, 0 0 20px #00ffff;
}
.big{color:#00ff88; text-shadow: 0 0 10px #00ff88;}
.small{color:#ff004c; text-shadow: 0 0 10px #ff004c;}
.high{color:#00ff88;}
.medium{color:#ffcc00;}
.low{color:#ff004c;}
table{width:100%;margin-top:15px;border-collapse:collapse;}
th,td{border:1px solid #004080;padding:6px;font-size:12px;background:rgba(0,10,30,0.6);}
.win{color:#00ff88;}
.loss{color:#ff004c;}

.nav-bar{
    display: flex;
    justify-content: space-between;
    margin-top: 20px;
}
.nav-btn{
    background: #00d2ff;
    color: #000;
    border: none;
    padding: 10px 20px;
    border-radius: 8px;
    font-weight: bold;
    cursor: pointer;
    box-shadow: 0 0 10px #00d2ff;
    transition: 0.2s;
}
.nav-btn:hover{
    background: #fff;
    box-shadow: 0 0 15px #fff;
}
.page{
    display: none;
}
.page.active{
    display: block;
}
.key-screen {
    margin-top: 15px;
    padding: 10px;
    background: rgba(0,0,0,0.6);
    border: 1px dashed #00d2ff;
    border-radius: 8px;
}
</style>
</head>

<body>

<div class="container">

    <!-- HOME PAGE -->
    <div id="homePage" class="page active">
        <h2 class="glow-text">NUMBER PENAL</h2>

        <div class="box glow-text">
            👑𝗣𝗥𝗢𝗙𝗜𝗧✨: <span id="win">0</span> |
            🤣𝗡𝗢𝗢𝗕🌚: <span id="loss">0</span> |
            ACCURACY: <span id="acc">0%</span>
        </div>

        <div class="box glow-text">NEXT: <span id="next">----</span></div>
        <div class="box glow-text" id="timer">00:00</div>

        <div class="box">
            <h1 id="pred" class="glow-text">---</h1>
            <div>CONFIDENCE: <span id="conf">-</span></div>
            <div>NUMBER: <span id="num">-</span></div>
        </div>

        <div class="box key-screen">
            LICENSE KEY: <span id="keyDisplay" style="color:#00ff88; font-weight:bold;">TOXIC00</span>
        </div>
    </div>

    <!-- HISTORY PAGE -->
    <div id="historyPage" class="page">
        <h2 class="glow-text">HISTORY LOG</h2>
        <table>
            <thead>
            <tr>
                <th>PERIOD</th>
                <th>PRED</th>
                <th>RESULT</th>
                <th>STATUS</th>
            </tr>
            </thead>
            <tbody id="historyTable"></tbody>
        </table>
    </div>

    <!-- NAVIGATION BUTTONS -->
    <div class="nav-bar">
        <button class="nav-btn" onclick="switchPage('home')">HOME</button>
        <button class="nav-btn" onclick="switchPage('history')">HISTORY</button>
    </div>

</div>

<script>

let history=[], bs=[];
let last="";
let win=0, loss=0;
let pred="", number=0;
let confidence="LOW";

start();

function switchPage(pageName){
    const home = document.getElementById("homePage");
    const hist = document.getElementById("historyPage");
    if(pageName === 'home'){
        home.classList.add("active");
        hist.classList.remove("active");
    } else {
        home.classList.remove("active");
        hist.classList.add("active");
    }
}

function start(){

setInterval(async()=>{

try{

let res = await fetch("https://draw.ar-lottery01.com/WinGo/WinGo_1M/GetHistoryIssuePage.json");
let data = await res.json();
let latest = data.data.list[0];

let num = parseInt(latest.number);
let bigsmall = num>=5?"BIG":"SMALL";

let t = 60-new Date().getSeconds();
timer.innerText="00:"+(t<10?"0"+t:t);

if(latest.issueNumber!==last){

if(last!=""){
result(num,bigsmall);
}

last=latest.issueNumber;

history.unshift(num);
bs.unshift(bigsmall);

if(history.length>30){
history.pop();
bs.pop();
}

ai(latest.issueNumber);
}

}catch(e){}

},1000);

}


// 🧠 ULTRA AI ENGINE
function ai(period){

next.innerText=(BigInt(period)+1n).toString();

let last10 = bs.slice(0,10);
let big = last10.filter(x=>x==="BIG").length;
let small = last10.filter(x=>x==="SMALL").length;

// 🔥 TREND AI
let trend = big>small?"BIG":"SMALL";

// 🔥 STREAK AI
let streak=1;
for(let i=1;i<bs.length;i++){
if(bs[i]===bs[0]) streak++;
else break;
}

// 🔥 PATTERN AI (zig-zag detect)
let flipPattern = 0;
for(let i=0;i<bs.length-1;i++){
if(bs[i]!==bs[i+1]) flipPattern++;
}

// 🎯 FINAL DECISION
let scoreBIG=0, scoreSMALL=0;

// Trend weight
if(trend==="BIG") scoreBIG+=2;
else scoreSMALL+=2;

// Streak breaker
if(streak>=3){
if(bs[0]==="BIG") scoreSMALL+=3;
else scoreBIG+=3;
}

// Pattern flip logic
if(flipPattern>5){
scoreBIG+=1;
scoreSMALL+=1;
}

// FINAL PICK
pred = scoreBIG>scoreSMALL?"BIG":"SMALL";

// 🎯 CONFIDENCE
let diff = Math.abs(scoreBIG-scoreSMALL);
if(diff>=3) confidence="HIGH";
else if(diff==2) confidence="MEDIUM";
else confidence="LOW";

conf.innerText=confidence;
conf.className=confidence.toLowerCase();

// 🎰 SMART NUMBER (weighted)
let pool = pred==="BIG"?[5,6,7,8,9]:[0,1,2,3,4];

let freq = {};
pool.forEach(n=>freq[n]=0);

history.forEach(n=>{
if(freq[n]!==undefined) freq[n]++;
});

// pick least frequent (anti-pattern)
number = Object.keys(freq).sort((a,b)=>freq[a]-freq[b])[0];

predEl.innerText=pred;
predEl.className=pred==="BIG"?"big glow-text":"small glow-text";
numEl.innerText=number;

}


// RESULT
function result(n, real){

let status = pred===real?"👑𝗣𝗥𝗢𝗙𝗜𝗧✨":"🤣𝗡𝗢𝗢𝗕🌚";

if(status==="👑𝗣𝗥𝗢𝗙𝗜𝗧✨") win++;
else loss++;

let total = win+loss;
let acc = total>0 ? ((win/total)*100).toFixed(1) : 0;

document.getElementById("win").innerText=win;
document.getElementById("loss").innerText=loss;
document.getElementById("acc").innerText=acc+"%";

// TABLE
let row = `
<tr>
<td>${last.slice(-4)}</td>
<td>${pred} (${number})</td>
<td>${n}</td>
<td class="${status==="👑PROFIT✨"?"win":"loss"}">${status}</td>
</tr>
`;

historyTable.insertAdjacentHTML("afterbegin",row);

}

const predEl=document.getElementById("pred");
const numEl=document.getElementById("num");

</script>

</body>
</html>

