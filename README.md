# Astro Syntax Highlighting for Kate

Syntax highlighting for [Astro](https://astro.build/) files in Kate, KWrite, KDevelop, and any other editor using KSyntaxHighlighting.

## Features

- **Frontmatter** (`---` blocks) highlighted as TypeScript
- **`<script>` tags** highlighted as TypeScript
- **`<style>` tags** highlighted as CSS, with support for `lang="scss"` and `lang="sass"`
- **Expression slots** (`{expression}`) highlighted as TypeScript
- **HTML template body** with full tag, attribute, and entity highlighting
- Code folding for common HTML elements, script, style, and frontmatter blocks

## Installation

### Using the install script

```bash
git clone https://github.com/WATERMELOUN3/astro-syntax-kate.git
cd astro-syntax-kate
./install.sh
```

The script lets you choose between:
1. Syntax highlighting only
2. Syntax highlighting + LSP config for Kate
3. Syntax highlighting + LSP config + install astro-ls

### Arch Linux (AUR)

```bash
makepkg -si
```

### Manual

Copy `astro.xml` to your local syntax highlighting directory:

```bash
mkdir -p ~/.local/share/org.kde.syntax-highlighting/syntax/
cp astro.xml ~/.local/share/org.kde.syntax-highlighting/syntax/
```

Restart Kate. `.astro` files will automatically use the Astro highlighting mode.

## LSP Support

To get full language server support (completions, diagnostics, hover, go-to-definition), install the [Astro language server](https://github.com/withastro/language-tools) and add this to `~/.config/kate/lspclient/settings.json`:

```json
{
    "servers": {
        "astro": {
            "command": ["astro-ls", "--stdio"],
            "url": "https://github.com/withastro/language-tools",
            "rootIndicationFileNames": ["astro.config.mjs", "astro.config.ts", "package.json"],
            "highlightingModeRegex": "^Astro$",
            "initializationOptions": {
                "typescript": {
                    "tsdk": "./node_modules/typescript/lib"
                }
            }
        }
    }
}
```

## License

MIT
