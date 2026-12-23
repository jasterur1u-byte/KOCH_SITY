import { defineConfig } from 'vite';
export default defineConfig({
  root: 'game',
  base: './',
  build: { outDir: '../app-dist', emptyOutDir: true }
});
