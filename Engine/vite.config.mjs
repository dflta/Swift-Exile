// Builds Engine/engine.ts into one script (Engine/dist/engine.js) using upstream's sources and
// node_modules. Plain object with no imports, so it needs nothing installed next to it.
// Run from upstream/renderer: npx vite build --config ../../Engine/vite.config.mjs
const repo = new URL("..", import.meta.url).pathname;
const renderer = repo + "upstream/renderer/";
// A few upstream modules imported by the config pull in .vue files; load upstream's Vue plugin.
const { default: vue } = await import(renderer + "node_modules/@vitejs/plugin-vue/dist/index.mjs");

// upstream's poe.ninja lookup (Prices.ts findPriceByQuery) cuts an entry out of the raw overview
// text up to the next "}}", assuming every entry ends with a nested object (its sparkline). Entries
// without one, like Exalted Orb since the 1.0 data, make it cut into the next entry, so JSON.parse
// throws and the whole trade search fails ("Unexpected non-whitespace character after JSON").
// Read exactly one object by matching braces instead. The build fails if upstream's code changes,
// so this is revisited rather than silently skipped.
const PRICES_LOOKUP = `      const endPos = lines.indexOf(endSearchString, startPos);

      const info: NinjaDenseExchangeInfo | NinjaDenseStashInfo = JSON.parse(
        lines.slice(startPos, endPos + endSearchString.length),
      );`;
const PRICES_LOOKUP_FIX = `      const info: NinjaDenseExchangeInfo | NinjaDenseStashInfo = JSON.parse(
        swiftExileObjectAt(lines, startPos),
      );`;
const OBJECT_AT = `
/** SwiftExile: the JSON object that starts at \`start\` (matching braces, skipping strings). */
function swiftExileObjectAt(text: string, start: number): string {
  let depth = 0;
  let inString = false;
  for (let i = start; i < text.length; i++) {
    const c = text[i];
    if (inString) {
      if (c === "\\\\") i++;
      else if (c === '"') inString = false;
    } else if (c === '"') inString = true;
    else if (c === "{") depth++;
    else if (c === "}" && --depth === 0) return text.slice(start, i + 1);
  }
  return text.slice(start);
}
`;
const fixPricesLookup = {
  name: "swiftexile-fix-prices-lookup",
  enforce: "pre",
  transform(code, id) {
    if (!id.endsWith("/src/web/background/Prices.ts")) return null;
    const source = code.replace(/\r\n/g, "\n");
    if (!source.includes(PRICES_LOOKUP)) {
      throw new Error("Prices.ts changed upstream: review the findPriceByQuery fix in Engine/vite.config.mjs");
    }
    return source.replace(PRICES_LOOKUP, PRICES_LOOKUP_FIX) + OBJECT_AT;
  },
};

export default {
  root: renderer,
  base: "/",
  // Absolute asset paths in pulled-in .vue files (e.g. /images/...) resolve against upstream public/;
  // nothing from it is copied (the engine page reads data from the renderer folder at runtime).
  publicDir: renderer + "public",
  logLevel: "warn",
  plugins: [fixPricesLookup, vue()],
  resolve: {
    alias: [
      // No UI in the engine: see Engine/widget-registry-stub.ts.
      { find: /^\.\/overlay\/widget-registry\.js$/, replacement: repo + "Engine/widget-registry-stub.ts" },
      { find: /^@ipc\//, replacement: repo + "upstream/ipc/" },
      { find: /^@\//, replacement: renderer + "src/" },
      { find: /^vue$/, replacement: renderer + "node_modules/vue" },
    ],
    extensions: [".ts", ".js", ".vue", ".json"],
  },
  define: {
    "import.meta.vitest": "undefined",
    "process.env.NODE_ENV": JSON.stringify("production"),
  },
  build: {
    outDir: repo + "Engine/dist",
    emptyOutDir: true,
    copyPublicDir: false,
    target: "esnext",
    sourcemap: false,
    minify: true,
    lib: {
      entry: repo + "Engine/engine.ts",
      formats: ["iife"],
      name: "SwiftExileEngine",
      fileName: () => "engine.js",
    },
  },
};
