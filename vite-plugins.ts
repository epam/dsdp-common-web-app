// Shared Vite plugins used across portal packages.

// Leaflet plugins (leaflet-draw, leaflet-search, etc.) are "browser global"
// scripts that reference L as a bare identifier with no require('leaflet')
// call. Rolldown therefore creates no dependency edge between them and
// Leaflet, whose CJS init is lazily wrapped in __commonJSMin. When the
// vendor chunk executes, Leaflet hasn't been initialized yet so `L` is
// undefined. This plugin injects an explicit import of leaflet into each
// plugin file, forcing Rolldown to initialize Leaflet first and making L
// available in module scope before the plugin's IIFE runs.
export const leafletGlobalPlugin = {
  name: 'leaflet-global-l',
  enforce: 'pre' as const,
  transform(code: string, id: string) {
    if (
      !/node_modules\/(leaflet-draw|leaflet-search|leaflet\.markercluster|leaflet\.featuregroup\.subgroup)\//.test(id)
      || !/\.(js|mjs|cjs)$/.test(id)
    ) {
      return null;
    }
    return {
      code: `import _leafletForPlugin from 'leaflet';\nvar L = _leafletForPlugin;\n${code}`,
      map: null,
    };
  },
};

