import type { APIRoute } from 'astro';
import { locales } from '../i18n';

export const GET: APIRoute = ({ site }) => {
  const urls = locales.map((locale) => `  <url><loc>${new URL(`/${locale}/`, site)}</loc></url>`);
  return new Response(
    `<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n${urls.join('\n')}\n</urlset>\n`,
    { headers: { 'Content-Type': 'application/xml' } },
  );
};
