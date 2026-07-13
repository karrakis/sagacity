import { createInertiaApp } from "@inertiajs/react";
import { createRoot } from "react-dom/client";

void createInertiaApp({
  resolve: (name) => {
    const pages = import.meta.glob("../pages/**/*.tsx", {
      eager: true,
    }) as Record<string, { default: unknown }>;
    return pages[`../pages/${name}.tsx`];
  },

  setup({ el, App, props }) {
    createRoot(el).render(<App {...props} />);
  },
});
