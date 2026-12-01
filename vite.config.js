import { resolve } from "path";
import { defineConfig } from "vite";
import handlebars from "vite-plugin-handlebars";
import HandlebarUpdate from "./hbaTrigger";
import { ViteImageOptimizer } from "vite-plugin-image-optimizer";

const partDirs = [
  "src/partials",
  "src/partials/headers",
  "src/partials/footers",
  "src/partials/sidebars",
];

export default defineConfig({
  plugins: [
    handlebars({
      partialDirectory: partDirs,
      reloadOnPartialChange: true,
    }),
    HandlebarUpdate(),
    // Оптимизация изображений при сборке (Sharp для jpg/png/webp/gif/tiff/avif, SVGO для svg)
    ViteImageOptimizer({
      // Обрабатывать и файлы из public/ (по умолчанию уже true)
      includePublic: true,
      // Выводить статистику сжатия в консоль
      logStats: true,
      // Кэшировать результат, чтобы не пережимать при повторных сборках
      cache: false,
      // SVG — SVGO. Осторожно: viewBox/id используются в стилях и скриптах
      svg: {
        multipass: true,
        plugins: [
          {
            name: "preset-default",
            params: {
              overrides: {
                removeViewBox: false,
                cleanupIds: { minify: false, remove: false },
                cleanupNumericValues: false,
                convertPathData: false,
              },
            },
          },
          "sortAttrs",
          {
            name: "addAttributesToSVGElement",
            params: { attributes: [{ xmlns: "http://www.w3.org/2000/svg" }] },
          },
        ],
      },
      // Растровые форматы — Sharp
      png: { quality: 90, compressionLevel: 9 },
      jpg: { quality: 90, progressive: true },
      jpeg: { quality: 90, progressive: true },
      webp: { quality: 90 },
      gif: {},
    }),
  ],
  server: {},
  build: {
    outDir: "dist",
    emptyOutDir: true,
    // Минификация JS. Возможные значения:
    //   'esbuild'      — быстрый минификатор (дефолт был раньше)
    //   'oxc'          — минификатор на Oxc, дефолт Vite 8 (быстрее esbuild)
    //   'terser'       — самый агрессивный, требует: npm i -D terser
    //   false          — отключить минификацию (удобно при отладке)
    minify: "oxc",
    // Минификация CSS отдельно от JS. Возможные значения:
    //   'lightningcss' — нативный минификатор, дефолт Vite 8
    //   'esbuild'      — минификатор esbuild
    //   false          — отключить минификацию CSS
    cssMinify: "lightningcss",
    rollupOptions: {
      input: {
        main: resolve(__dirname, "src/js/main.js"),
        style: resolve(__dirname, "src/styles/global.scss"),
        index: resolve(__dirname, "index.html"),
        contacts: resolve(__dirname, "pages/contacts.html"),
        blog: resolve(__dirname, "pages/blog.html"),
        events: resolve(__dirname, "pages/events.html"),
        comparison: resolve(__dirname, "pages/comparison.html"),
        solutions: resolve(__dirname, "pages/solutions.html"),
        solution: resolve(__dirname, "pages/solution.html"),
        'solution-category': resolve(__dirname, "pages/solution-category.html"),
        payservices: resolve(__dirname, "pages/payservices.html"),
        devices: resolve(__dirname, "pages/devices.html"),
        device: resolve(__dirname, "pages/device.html"),
        search: resolve(__dirname, "pages/search.html"),
        technology: resolve(__dirname, "pages/technology.html"),
        lbs: resolve(__dirname, "pages/lbs.html"),
        can: resolve(__dirname, "pages/can.html"),
        'easy-keeper': resolve(__dirname, "pages/easy-keeper.html"),
        'ai-configurator': resolve(__dirname, "pages/ai-configurator.html"),
        cases: resolve(__dirname, "pages/cases.html"),
        case: resolve(__dirname, "pages/case.html"),
        notFound: resolve(__dirname, "pages/404.html"),
        software: resolve(__dirname, "pages/software.html"),
        peripherals: resolve(__dirname, "pages/peripherals.html"),
        configurator: resolve(__dirname, "pages/configurator.html"),
        'easy-logic-school': resolve(__dirname, "pages/easy-logic-school.html"),
        'easy-logic-templates': resolve(__dirname, "pages/easy-logic-templates.html"),
        reviews: resolve(__dirname, "pages/reviews.html"),
        careers: resolve(__dirname, "pages/careers.html"),
        vacancy: resolve(__dirname, "pages/vacancy.html"),
        support: resolve(__dirname, "pages/support.html"),
        company: resolve(__dirname, "pages/company.html"),
        partners: resolve(__dirname, "pages/partners.html"),
        documents: resolve(__dirname, "pages/documents.html"),
        'marketing-materials': resolve(__dirname, "pages/marketing-materials.html"),
        knowledge: resolve(__dirname, "pages/knowledge.html"),
        'easy-logic-school-ru': resolve(__dirname, "pages/easy-logic-school-ru.html"),
        'beta-testing': resolve(__dirname, "pages/beta-testing.html"),
        service: resolve(__dirname, "pages/service.html"),
      },
      output: {
        entryFileNames: `js/[name].js`,
        chunkFileNames: `js/[name].js`,
        assetFileNames: `css/[name].[ext]`,
      },
    },
  },
});
