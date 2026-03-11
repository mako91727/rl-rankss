<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Rocket League Rank Leaderboard</title>

<style>
body{
    font-family: Arial;
    background:#0f172a;
    color:white;
    text-align:center;
}

h1{
    color:#22c55e;
}

.container{
    background:#1e293b;
    padding:20px;
    width:420px;
    margin:auto;
    border-radius:10px;
}

input,select,button{
    padding:10px;
    margin:8px;
    width:85%;
    border-radius:6px;
    border:none;
}

button{
    background:#22c55e;
    color:white;
    font-weight:bold;
    cursor:pointer;
}

button:hover{
    background:#16a34a;
}

table{
    margin:auto;
    margin-top:25px;
    border-collapse:collapse;
    width:80%;
}

th,td{
    border:1px solid #334155;
    padding:10px;
}

.rankIcon{
    width:40px;
    vertical-align:middle;
}
</style>
</head>

<body>

<h1>🚀 Rocket League Rank Board</h1>

<div class="container">

<input id="name" placeholder="Discord Name">

<select id="rank">
<option value="bronze">Bronze</option>
<option value="silver">Silver</option>
<option value="gold">Gold</option>
<option value="platinum">Platinum</option>
<option value="diamond">Diamond</option>
<option value="champion">Champion</option>
<option value="grandchampion">Grand Champion</option>
<option value="ssl">Supersonic Legend</option>
</select>

<br>

<button onclick="submitRank()">Submit Rank</button>

</div>

<table>
<thead>
<tr>
<th>Player</th>
<th>Rank</th>
</tr>
</thead>
<tbody id="leaderboard"></tbody>
</table>

<script>

const rankImages = {
bronze:"https://static.wikia.nocookie.net/rocketleague/images/5/5b/Bronze_Rank_Icon.png",
silver:"https://static.wikia.nocookie.net/rocketleague/images/6/6b/Silver_Rank_Icon.png",
gold:"https://static.wikia.nocookie.net/rocketleague/images/2/2b/Gold_Rank_Icon.png",
platinum:"https://static.wikia.nocookie.net/rocketleague/images/8/8a/Platinum_Rank_Icon.png",
diamond:"https://static.wikia.nocookie.net/rocketleague/images/4/4e/Diamond_Rank_Icon.png",
champion:"https://static.wikia.nocookie.net/rocketleague/images/7/70/Champion_Rank_Icon.png",
grandchampion:"https://static.wikia.nocookie.net/rocketleague/images/e/e0/Grand_Champion_Rank_Icon.png",
ssl:"https://static.wikia.nocookie.net/rocketleague/images/9/9f/Supersonic_Legend_Rank_Icon.png"
}

let players = JSON.parse(localStorage.getItem("rlRanks")) || [];

function render(){

let board = document.getElementById("leaderboard");
board.innerHTML="";

players.forEach(p=>{

let row=document.createElement("tr");

row.innerHTML=`
<td>${p.name}</td>
<td>
<img class="rankIcon" src="${rankImages[p.rank]}">
${p.rank}
</td>
`;

board.appendChild(row);

})

}

function submitRank(){

let name=document.getElementById("name").value;
let rank=document.getElementById("rank").value;

if(name===""){
alert("Enter your Discord name!");
return;
}

players.push({name,rank});

localStorage.setItem("rlRanks",JSON.stringify(players));

render();

}

render();

</script>

</body>
</html>
