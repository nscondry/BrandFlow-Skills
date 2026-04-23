// Runs in the page context via `shot-scraper javascript`.
// Returns a JSON-serializable object describing the visible brand surface.
// Wrapped in a Promise so we can wait for webfonts + a brief settle before
// sampling computed styles (avoids fallback-font readings).
new Promise((resolve) => {
  const compute = () => {
    const visible = Array.from(document.querySelectorAll('*')).filter((el) => {
      const r = el.getBoundingClientRect();
      if (r.width < 4 || r.height < 4) return false;
      const cs = getComputedStyle(el);
      return cs.visibility !== 'hidden' && cs.display !== 'none' && parseFloat(cs.opacity) > 0;
    });

    const counter = () => {
      const m = new Map();
      return {
        add: (v, weight = 1) => { if (v) m.set(v, (m.get(v) || 0) + weight); },
        top: (n = 12) =>
          [...m.entries()]
            .sort((a, b) => b[1] - a[1])
            .slice(0, n)
            .map(([value, weight]) => ({ value, weight: Math.round(weight) })),
      };
    };

    const bg = counter();
    const fg = counter();
    const fonts = counter();
    const sizes = counter();
    const weights = counter();

    for (const el of visible) {
      const cs = getComputedStyle(el);
      const r = el.getBoundingClientRect();
      const area = r.width * r.height;

      const bgc = cs.backgroundColor;
      if (bgc && bgc !== 'rgba(0, 0, 0, 0)' && bgc !== 'transparent') bg.add(bgc, area);

      const hasOwnText = Array.from(el.childNodes).some(
        (n) => n.nodeType === 3 && n.textContent.trim().length > 0
      );
      if (hasOwnText) {
        fg.add(cs.color, area);
        fonts.add(cs.fontFamily, area);
        sizes.add(cs.fontSize, area);
        weights.add(cs.fontWeight, area);
      }
    }

    const headings = ['h1', 'h2', 'h3', 'h4'].flatMap((tag) =>
      Array.from(document.querySelectorAll(tag))
        .slice(0, 3)
        .map((el) => {
          const cs = getComputedStyle(el);
          return {
            tag,
            text: (el.textContent || '').trim().slice(0, 100),
            fontFamily: cs.fontFamily,
            fontSize: cs.fontSize,
            fontWeight: cs.fontWeight,
            lineHeight: cs.lineHeight,
            letterSpacing: cs.letterSpacing,
            color: cs.color,
          };
        })
    );

    const rootStyle = getComputedStyle(document.documentElement);
    const cssCustomProperties = {};
    for (const name of rootStyle) {
      if (name.startsWith('--')) {
        const v = rootStyle.getPropertyValue(name).trim();
        if (v) cssCustomProperties[name] = v;
      }
    }

    const meta = (sel, attr = 'content') =>
      document.querySelector(sel)?.getAttribute(attr) || null;

    const logo =
      document.querySelector(
        'header img, nav img, [class*="logo" i] img, [id*="logo" i] img, a[href="/"] img, a[href="./"] img'
      ) || null;

    resolve({
      url: location.href,
      title: document.title,
      description: meta('meta[name="description"]') || meta('meta[property="og:description"]'),
      favicon: meta('link[rel~="icon"]', 'href'),
      ogImage: meta('meta[property="og:image"]'),
      logoSrc: logo ? logo.src : null,
      backgroundColors: bg.top(),
      textColors: fg.top(),
      fontFamilies: fonts.top(),
      fontSizes: sizes.top(),
      fontWeights: weights.top(),
      headings,
      cssCustomProperties,
    });
  };

  const fontsReady = document.fonts && document.fonts.ready
    ? document.fonts.ready
    : Promise.resolve();
  fontsReady.then(() => setTimeout(compute, 800));
})
