#!/bin/bash
# usage: build.sh "Họ tên" MSSV
cd "$(dirname "$0")"
NAME="$1"; ID="$2"
cat > r.html <<H
<html><meta charset=utf-8><style>body{font-family:sans-serif;font-size:13px;margin:20px}table{border-collapse:collapse;width:100%}td,th{border:1px solid #888;padding:4px;font-size:11px;word-break:break-all}img{width:100%}</style><body>
<h2>Blockchain Lab 03 – Speedrun Ethereum (Challenge 0–5)</h2>
<p><b>Họ tên:</b> $NAME &nbsp; <b>MSSV:</b> $ID</p>
<p><b>GitHub repo:</b> <a href="https://github.com/thngoc17/blockchain-lab-3">https://github.com/thngoc17/blockchain-lab-3</a></p>
<p><b>Builder address:</b> 0x1d29…A0D2 (Speedrun Ethereum)</p>
<table><tr><th>#</th><th>Challenge</th><th>Thư mục</th><th>Contract (Sepolia)</th><th>Demo</th></tr>
<tr><td>0</td><td>Tokenization</td><td>challenge-tokenization</td><td>YourCollectible 0x851bbcaedadd74cf5a60bca91ea1ad88597f3376</td><td><a href="https://tokenizationj.vercel.app">tokenizationj.vercel.app</a></td></tr>
<tr><td>1</td><td>Crowdfunding</td><td>challenge-crowdfunding</td><td>CrowdFund 0x544a86c88747f19527803983b0bd12094d35e33f</td><td><a href="https://crowdfunding-pied-one.vercel.app">crowdfunding-pied-one.vercel.app</a></td></tr>
<tr><td>2</td><td>Token Vendor</td><td>challenge-token-vendor</td><td>Vendor 0xf2ab20efb9f79ad409149ef09d9985b7f9f81dc6</td><td><a href="https://tokenvendor-ecru.vercel.app">tokenvendor-ecru.vercel.app</a></td></tr>
<tr><td>3</td><td>Dice Game</td><td>challenge-dice-game</td><td>RiggedRoll 0x58924cda4a2c1b83802de5f8506303d8066fdbdf</td><td><a href="https://dicegame-five-phi.vercel.app">dicegame-five-phi.vercel.app</a></td></tr>
<tr><td>4</td><td>Build a DEX</td><td>challenge-dex</td><td>DEX 0x16cbbb62e5556ebce76b2202edcbfe9f976c75ac</td><td><a href="https://dex-eight-henna.vercel.app">dex-eight-henna.vercel.app</a></td></tr>
<tr><td>5</td><td>Oracles</td><td>challenge-oracles</td><td>WhitelistOracle 0x84118053f3bfe6e5c6810388d036d4dd1218799f<br>StakingOracle 0xea92b1855613e72add04da6a721d8e3b7014ceea<br>OptimisticOracle 0x978f1b2c9e8d1abebffc8f59cbbdf6f8af7f28bc</td><td><a href="https://oracles-iota.vercel.app">oracles-iota.vercel.app</a></td></tr></table>
<h3>Screenshot submission (tất cả ACCEPTED)</h3><img src="image.png"></body></html>
H
google-chrome --headless --no-sandbox --disable-gpu --no-pdf-header-footer --print-to-pdf="$ID.pdf" r.html 2>&1 | tail -1
