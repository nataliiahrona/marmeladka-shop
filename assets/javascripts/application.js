// Simple carousel: auto-play + prev/next + dots + pause on hover
document.addEventListener("DOMContentLoaded", () => {
    document.querySelectorAll("[data-carousel]").forEach((root) => {
        const slides = Array.from(root.querySelectorAll("[data-slide]"));
        const dotsWrap = root.querySelector("[data-dots]");
        const prevBtn = root.querySelector("[data-prev]");
        const nextBtn = root.querySelector("[data-next]");
        const intervalMs = parseInt(root.dataset.interval || "4500", 10);

        if (slides.length <= 1) return;

        let idx = 0;
        let timer = null;

        const makeDots = () => {
            if (!dotsWrap) return;
            dotsWrap.innerHTML = "";
            slides.forEach((_, i) => {
                const b = document.createElement("button");
                b.type = "button";
                b.className =
                    "h-2.5 w-2.5 rounded-full border transition " +
                    (i === idx ? "bg-white/90 border-white/80" : "bg-white/30 border-white/40 hover:bg-white/50");
                b.addEventListener("click", () => go(i, true));
                dotsWrap.appendChild(b);
            });
        };

        const render = () => {
            slides.forEach((s, i) => {
                s.classList.toggle("hidden", i !== idx);
            });
            makeDots();
        };

        const go = (next, resetTimer = false) => {
            idx = (next + slides.length) % slides.length;
            render();
            if (resetTimer) {
                stop();
                start();
            }
        };

        const start = () => {
            timer = window.setInterval(() => go(idx + 1), intervalMs);
        };

        const stop = () => {
            if (timer) window.clearInterval(timer);
            timer = null;
        };

        prevBtn?.addEventListener("click", () => go(idx - 1, true));
        nextBtn?.addEventListener("click", () => go(idx + 1, true));

        root.addEventListener("mouseenter", stop);
        root.addEventListener("mouseleave", start);

        render();
        start();
    });
});
