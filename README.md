# Культурні географії / Cultural Geographies

Jekyll site for the NGO, published on GitHub Pages at
<https://culturalgeos-ngo.github.io/culturalgeographies/>.

## Building and previewing locally

This setup needs no Xcode command-line tools and no Homebrew. Ruby comes from
micromamba, and the one gem that would need a C compiler is replaced by a stub.

### One-time setup

1. Have micromamba installed at `~/.local/bin/micromamba`.
2. Create a Ruby environment named `jekyll`. Use Ruby 3.3, the version GitHub
   Pages builds with:

   ```bash
   ~/.local/bin/micromamba create -y -n jekyll -c conda-forge "ruby=3.3"
   ```

Gems are installed into `vendor/bundle` the first time you build, so there's
nothing else to install.

### Build

```bash
.local-build/build.sh
```

The site is written to `_site/`.

### Preview

```bash
.local-build/build.sh serve
```

Then open <http://localhost:4000/culturalgeographies/>. Pages are rebuilt
when you save a file; reload the browser to see changes. Stop it with Ctrl+C.

## How the local build works

| Path | Purpose |
| --- | --- |
| `Gemfile` | Used by GitHub Pages. Leave it as is. |
| `.local-build/Gemfile` | Local-only Gemfile. It pins Jekyll 3.10 and the plugins to the versions GitHub Pages runs. |
| `.local-build/em-websocket-stub/` | Empty stand-in for `em-websocket`, which needs a C compiler to install. |
| `.local-build/build.sh` | Points Bundler at the local Gemfile, installs gems if needed, then runs `jekyll build` or `jekyll serve`. |
| `vendor/bundle/` | Installed gems. Ignored by git and excluded from the site. |

Things to know:

- **No live reload.** `em-websocket` is only used by `jekyll serve --livereload`, so don't pass that flag.
- **Harmless warnings.** Each build prints Ruby 3.3 warnings about `base64` and `bigdecimal`, plus an end-of-life notice from the old Ruby Sass gem. They don't affect the output.
- **Adding a plugin.** Add it to both `Gemfile` and `.local-build/Gemfile`, and only use plugins that GitHub Pages supports.
- **`exclude` in `_config.yml`.** Listing anything under `exclude:` replaces Jekyll's default exclusions, so `vendor` has to stay on the list or the build will fail.

## Images

All site images live under `assets/images/` (`team/` and `projects/`).
Reference them through `relative_url` so the `/culturalgeographies` base path is
added:

```liquid
<img src="{{ '/assets/images/team/name.jpg' | relative_url }}" alt="…">
```

In front matter, write `image: "/assets/images/projects/name.jpg"`. The
layouts add the base path themselves.

`oldsite/` is an archived copy of the previous WordPress site. The new pages
don't use anything in it.
