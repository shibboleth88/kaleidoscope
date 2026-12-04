import { defineConfig } from 'vitest/config';

export default defineConfig({
  // relative URLs, so the built editor works from any folder — the tetrahedron serves it at /graft/<place>/-/
  base: './',
  test: { globals: true, include: ['test/**/*.test.ts'] },
});
