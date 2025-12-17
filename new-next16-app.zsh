#!/usr/bin/env zsh
set -euo pipefail

PROJECT="${1:-my-next-app}"

echo "\n=== Creating project: $PROJECT ==="

# 1. Create project only if it does not exist (idempotent)
if [[ ! -d "$PROJECT" ]]; then
  npx create-next-app@latest "$PROJECT" \
    --typescript \
    --tailwind \
    --eslint \
    --app \
    --import-alias "@/*" \
    --turbopack \
    --use-npm \
    --yes
else
  echo "Project '$PROJECT' already exists — skipping Next.js scaffolding."
fi

cd "$PROJECT"

# 2. Ensure Tailwind v4 is installed (idempotent)
npm install --save-dev tailwindcss@^4 postcss autoprefixer

# 3. Initialize Tailwind if missing (idempotent)
if [[ ! -f "tailwind.config.js" && ! -f "tailwind.config.ts" ]]; then
  npx tailwindcss init -p
else
  echo "Tailwind already initialized — skipping."
fi

# 4. Replace default global styles with Tailwind v4 idiomatic config
cat > app/globals.css <<'EOF'
@import "tailwindcss";

:root {
  --font-sans: ui-sans-serif, system-ui;
}

body {
  font-family: var(--font-sans);
}
EOF

# 5. Create clean, minimal landing page
cat > app/page.tsx <<'EOF'
export default function Home() {
  return (
    <main className="p-8 text-center text-2xl">
      <h1 className="font-bold">Next.js 15 • TypeScript • TailwindCSS 4</h1>
      <p className="opacity-60">Simple, but not simpler.</p>
    </main>
  );
}
EOF

echo "\n🎉 Your project is ready!"
echo "Run it with:"
echo "cd $PROJECT && npm run dev\n"
