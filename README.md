<div align="center">

# FERAL

**Multiplayer zombie tag FPS in the browser**

[![Play](https://img.shields.io/badge/play-feral.mdbeaver.com-B22222?style=flat-square)](https://feral.mdbeaver.com)
[![itch.io](https://img.shields.io/badge/itch.io-FERAL-FA5C5C?style=flat-square&logo=itchdotio&logoColor=white)](https://hanseidon.itch.io/feral)
![Status](https://img.shields.io/badge/status-early%20development-F28C28?style=flat-square)
![three.js](https://img.shields.io/badge/three.js-000000?style=flat-square&logo=threedotjs&logoColor=white)
![Server](https://img.shields.io/badge/WebSocket-Node.js-339933?style=flat-square&logo=nodedotjs&logoColor=white)
[![License: MIT](https://img.shields.io/badge/license-MIT-1a1a1a?style=flat-square)](LICENSE)

</div>

> [!NOTE]
> **Early development build — not released yet.** Expect things to change and break.

FERAL is a multiplayer zombie tag FPS that runs in the browser. One player turns into the zombie and hunts everyone else; the survivors just have to make it to the end of the round. It's set in a container yard at night, and rounds last 150 seconds.

Built with three.js, Vite, and a small Node WebSocket server that handles all the game logic.

<details>
<summary><b>한국어 요약</b></summary>
<br>

**FERAL**은 브라우저에서 바로 하는 멀티플레이 좀비 술래잡기 FPS입니다. 매 라운드 한 명이 좀비가 되어 나머지를 사냥하고, 생존자는 150초를 버티면 됩니다. 생존자는 M4 소총과 권총을 쓰는 SWAT, 화살이 무한인 활을 쓰는 헌터 중에서 고를 수 있고, 쓰러지면 팀원이 CPR로 다시 일으켜 줄 수 있습니다. 아직 초기 개발 단계라 서버가 언제든 초기화될 수 있습니다.

</details>

<details>
<summary><b>中文简介</b></summary>
<br>

**FERAL** 是一款直接在浏览器中运行的多人僵尸捉人 FPS。每局随机一名玩家变成僵尸追捕其他人，幸存者只要撑过 150 秒即可。幸存者可选择使用 M4 步枪和手枪的 SWAT，或使用无限箭矢弓的猎人；倒地后队友可以通过心肺复苏把你救起。目前仍处于早期开发阶段，服务器可能随时重置。

</details>

## Characters

Every round, one random player becomes the zombie (never the same person twice in a row). Everyone else picks a survivor class in the lobby.

<table>
  <tr>
    <th width="33%">SWAT</th>
    <th width="33%">Hunter</th>
    <th width="33%">Zombie</th>
  </tr>
  <tr>
    <td align="center"><img src="public/ui/char_gunner.webp" height="300"></td>
    <td align="center"><img src="public/ui/char_hunter.webp" height="300"></td>
    <td align="center"><img src="public/ui/char_zombie.webp" height="300"></td>
  </tr>
  <tr>
    <td valign="top">
      <b>Survivor · Gunner</b><br><br>
      Carries an <b>M4 rifle</b> (full auto, 30 rounds) and a <b>pistol</b> (14 rounds) as backup.
      Lots of damage up close, but ammo runs out. Pick up ammo crates around the map to keep shooting.
    </td>
    <td valign="top">
      <b>Survivor · Archer</b><br><br>
      Uses a <b>bow with unlimited arrows</b>, so no reloading and no ammo hunting.
      Hold to draw and release to fire. A full draw hits hard and flies far, and a full-draw headshot does double damage.
      You move slowly while drawing, so timing matters.
    </td>
    <td valign="top">
      <b>The predator</b><br><br>
      Big, tanky, and slowly regenerates health. Gets tougher the more survivors there are.
      Stuck in place for the first 5 seconds of the round.
      Can <b>super jump</b> and slam the ground for area damage, and go into <b>rage</b> to outrun every survivor and heal fast for a few seconds.
    </td>
  </tr>
</table>

### Getting downed

Survivors don't die right away. At zero health you go down and can still crawl slowly while you bleed out (25 seconds).
A teammate can hold **F** next to you to do CPR and get you back up. Your bleed-out timer pauses while you're getting CPR.
If the zombie hits you while you're down, you bleed out faster.

## Controls

**Everyone**

| Key | Action |
|---|---|
| WASD | Move |
| Shift | Sprint (uses stamina) |
| Mouse | Look around |
| Ctrl + 1 / 2 / 3 | Dance |
| Esc | Menu |

**By character**

| Key | SWAT | Hunter | Zombie |
|---|---|---|---|
| Left click | Shoot (hold for full auto with the rifle) | Hold to draw, release to shoot | Punch |
| R | Reload | (no reload needed) | Rage |
| 1 / 2 | Switch to rifle / pistol | | |
| Space | Jump | Jump | Tap to jump. Hold, then release to super jump |
| Hold F | CPR on a downed teammate | CPR on a downed teammate | |

The settings menu has mouse sensitivity, volume, graphics quality, and a Korean/English toggle. If your laptop runs hot, set graphics to Low.

You can start a solo practice round against bots from the lobby. Practice only puts you in the game; anyone else in the lobby can still start a real match, and you'll get the ready check too.

## PLAY NOW
<p align="center">
  <img src="public/ui/keyart.webp" width="720">
</p>

<p align="center">
  <a href="https://feral.mdbeaver.com">
    <img src="https://img.shields.io/badge/▶_PLAY_NOW-B22222?style=for-the-badge" height="40">
  </a>
  &nbsp;
  <a href="https://hanseidon.itch.io/feral">
    <img src="https://img.shields.io/badge/itch.io-FERAL-FA5C5C?style=for-the-badge&logo=itchdotio&logoColor=white" height="40">
  </a>
</p>

> [!NOTE]
> Early development build. The server might go down or reset at any time.

## Running it locally

```bash
npm install
npm run dev
```

Then open http://localhost:5173. This starts both Vite and the game server (port 3000), and both reload automatically when you change code. You need two players to start a real round; two browser windows on the same machine work fine.

Add `?offline` to the URL if you only want to work on the menus and UI without connecting to the server.

All the balance numbers live in `shared/config.js` and `shared/loadout.js`. Both the server and the client read them.

## Deploying

```bash
npm run pack
```

This builds the client and bundles it with the server into `feral.tgz`. In production, one Node process serves both the static files and the WebSocket on a single port.

The `deploy/` folder has scripts for an Ubuntu box:
- `nginx.sh`: for a box that already runs nginx (the live server does). Adds one nginx site for the game's hostname, gets a certificate with certbot, and installs Node 22 and a systemd service. Other sites are left alone.
- `setup.sh`: for an empty box. Node 22, Caddy for automatic HTTPS, and a systemd service. Don't use it next to nginx, since Caddy takes ports 80 and 443.
- `update.sh`: swaps in a new build

To push a new build to the live server:

```bash
npm run pack
scp feral.tgz ubuntu@<server>:~/
ssh ubuntu@<server> "sudo bash /opt/feral/deploy/update.sh ~/feral.tgz"
```

For itch.io, `npm run pack:itch` builds just the client with the game server's address baked in and zips it to `~/Downloads/feral-itch.zip` (pass a different `wss://…/ws` address to point it elsewhere). The round-start music is left out of that build.

## Project layout

```
shared/   game config, map collision, network protocol (used by server and client)
server/   authoritative game server, rounds, practice bots and their pathfinding
src/      client: input, networking, player, combat, animation, map, audio, UI
public/   models, textures, sounds, UI art
tools/    asset build scripts (turn source FBX/glTF files into the lightweight GLBs in public/)
deploy/   server setup and update scripts
```

The asset build scripts read source files that aren't in this repo. You only need them to rebuild the models, not to run the game.

## Credits

- 3D models and textures: Sketchfab (CC BY 4.0) and Poly Haven (CC0). Full attribution is in [`public/models/CREDITS.md`](public/models/CREDITS.md).
- Character animations: Adobe Mixamo.
- Sound effects: [Freesound](https://freesound.org).
- The round-start music isn't included in this repo for licensing reasons. The game just skips it if the file is missing.

## License

The code is released under the [MIT License](LICENSE). Third-party assets (3D models, textures, animations, sounds) are not covered by it and keep their own licenses; see [Credits](#credits).
