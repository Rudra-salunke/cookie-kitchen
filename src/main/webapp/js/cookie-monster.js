function setupCookieMonster() {
    const monster = document.getElementById("monster");
    const mouth = document.getElementById("monster-mouth");
    const score = document.getElementById("monster-score");

    // null-check everything before using it
    if (!monster || !mouth || !score) {
        return;
    }

    // respect reduced motion: no cookies, no monster
    if (window.matchMedia("(prefers-reduced-motion: reduce)").matches) {
        return;
    }

    const MAX_ACTIVE = 30;      // cookies on screen at once
    const GRAVITY = 900;        // px per second squared
    const MAX_FALL = 700;       // top falling speed, px per second
    const SPIN = 140;           // degrees per second
    const MIN_SPEED = 120;      // px per second, when the cookie is right next to it
    const MAX_SPEED = 900;      // px per second, the top speed
    const SPEED_GAIN = 2;       // extra px/s for every px of distance  // px per second
    const EAT_X = 36;           // how close the cookie must be to the mouth
    const EAT_Y = 50;
    const MAX_AGE = 20;         // seconds, so a cookie can never get stuck

    const cookies = [];
    let monsterX = 16;
    let eaten = 0;
    let running = false;
    let lastTime = 0;

    function placeMonster() {
        const max = Math.max(0, window.innerWidth - monster.offsetWidth);
        monsterX = Math.min(Math.max(monsterX, 0), max);
        monster.style.transform = "translateX(" + monsterX + "px)";
    }

    function chomp() {
        monster.classList.remove("chomp");
        void monster.offsetWidth;          // restart the animation
        monster.classList.add("chomp");
    }

    monster.addEventListener("animationend", function () {
        monster.classList.remove("chomp");
    });

    function frame(time) {
        const dt = Math.min((time - lastTime) / 1000, 0.05);
        lastTime = time;
        const ground = window.innerHeight - 14;

        // 1. cookies fall straight down and spin
        cookies.forEach(function (c) {
            c.age += dt;
            if (c.y < ground) {
                c.vy = Math.min(c.vy + GRAVITY * dt, MAX_FALL);
                c.y = Math.min(c.y + c.vy * dt, ground);
                c.angle += SPIN * dt;
            }
            c.el.style.transform =
                "translate(" + c.x + "px, " + c.y + "px) rotate(" + c.angle + "deg)";
        });

        // 2. eat any cookie that reached the mouth (or give up on old ones)
        const box = mouth.getBoundingClientRect();
        const mouthX = box.left + box.width / 2;
        const mouthY = box.top + box.height / 2;

        for (let i = cookies.length - 1; i >= 0; i--) {
            const c = cookies[i];
            const close = Math.abs(c.x - mouthX) < EAT_X && Math.abs(c.y - mouthY) < EAT_Y;
            if (close) {
                eaten++;
                score.textContent = eaten;
                chomp();
            }
            if (close || c.age > MAX_AGE) {
                c.el.remove();
                cookies.splice(i, 1);
            }
        }

        // 3. the monster walks toward the nearest cookie
        if (cookies.length > 0) {
            let target = cookies[0];
            cookies.forEach(function (c) {
                if (Math.abs(c.x - mouthX) < Math.abs(target.x - mouthX)) {
                    target = c;
                }
            });

            // face the cookie, judged from the body centre so it can't flip back and forth
            const center = monsterX + monster.offsetWidth / 2;
            monster.classList.toggle("facing-left", target.x < center);

            const distance = Math.abs(target.x - mouthX);
            const speed = Math.min(MAX_SPEED, MIN_SPEED + distance * SPEED_GAIN);
            const step = speed * dt;
            const diff = target.x - mouthX;
            monsterX += Math.max(-step, Math.min(step, diff));
            placeMonster();
        }

        if (cookies.length > 0) {
            requestAnimationFrame(frame);
        } else {
            running = false;
        }
    }

    function dropCookie(x, y) {
        const el = document.createElement("div");
        el.className = "click-cookie";
        document.body.appendChild(el);

        // keep the cookie where the mouth can actually reach it
        const clampedX = Math.min(Math.max(x, 30), window.innerWidth - 30);

        cookies.push({ el: el, x: clampedX, y: y, vy: 60, angle: 0, age: 0 });

        if (!running) {
            running = true;
            lastTime = performance.now();
            requestAnimationFrame(frame);
        }
    }

    document.addEventListener("click", function (event) {
        // close the profile dropdown when clicking outside it
        document.querySelectorAll("details.profile[open]").forEach(function (d) {
            if (!d.contains(event.target)) {
                d.removeAttribute("open");
            }
        });

        // ignore clicks on anything interactive
        if (event.target.closest("a, button, input, select, textarea, label, summary, details")) {
            return;
        }
        if (cookies.length >= MAX_ACTIVE) {
            return;
        }
        dropCookie(event.clientX, event.clientY);
    });

    window.addEventListener("resize", placeMonster);
    placeMonster();
}

setupCookieMonster();