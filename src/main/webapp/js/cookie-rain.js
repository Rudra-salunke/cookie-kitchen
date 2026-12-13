function createCookieRain() {
    const container = document.querySelector(".cookie-rain");
    if (!container) {
        return;
    }
    const reduceMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
    if (reduceMotion) {
        return;
    }
    const COUNT_DESKTOP = 35;
    const COUNT_MOBILE = 20;
    const flavors = ["chococokie","classecookie","blueberrycookie"];
    const count = window.innerWidth < 600 ? COUNT_MOBILE : COUNT_DESKTOP;
    function random(min, max) {
        return Math.random() * (max - min) + min;
    }
    for (let i = 0; i < count; i++) {
        const cookie = document.createElement("div");


        const flavor = flavors[Math.floor(Math.random() * flavors.length)];
        cookie.classList.add("falling-cookie", flavor);


        cookie.style.left = Math.round(random(0, 110)) + "%";

        cookie.style.setProperty("--size", Math.round(random(30, 70)) + "px");
        cookie.style.setProperty("--duration", random(6, 14).toFixed(1) + "s");
        cookie.style.setProperty("--delay", random(-14, 0).toFixed(1) + "s");
        const zones = [
            { x: [22, 40], y: [22, 40] },
            { x: [56, 74], y: [24, 42] },
            { x: [24, 42], y: [58, 74] },
            { x: [56, 72], y: [58, 72] }
        ];

        zones.forEach(function (zone, index) {
            const n = index + 1;
            cookie.style.setProperty("--x" + n, Math.round(random(zone.x[0], zone.x[1])) + "%");
            cookie.style.setProperty("--y" + n, Math.round(random(zone.y[0], zone.y[1])) + "%");
        });

        container.appendChild(cookie);
    }
}
createCookieRain();