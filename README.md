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

## Photos

All photos live in `assets/images/`:

| Folder | Contents |
| --- | --- |
| `projects/<project>/` | One folder per project. The Ukrainian and English pages of a project share it. |
| `team/` | Team portraits used on the team pages. `team/old-site/` has the older landscape versions. |
| `posts/<post>/` | Photos from the old site's blog posts. |
| `logos/` | Organisation and programme logos. |
| `unsorted/` | Photos from the old site that weren't attached to any page. |

The photos in these folders were downloaded from the old WordPress site.

### Adding photos to a project

1. Put the photos in the project's folder, e.g.
   `assets/images/projects/inclusive-photolaboratory/`.
2. Name them with a number prefix: `01-opening.jpg`, `02-workshop.jpg`, …
   They appear in file-name order. The first one is the cover, and the rest
   form a gallery under the text. Rename a file to change the order.

Use `.jpg`, `.png`, `.gif` or `.webp`, and keep each photo around 2000 px wide
or less.

### A new project

1. Create a folder in `assets/images/projects/`, e.g. `my-new-project/`, and add
   numbered photos as above.
2. In the project's file in `_projects/`, add the folder name to the front
   matter:

   ```yaml
   photos: my-new-project
   ```

The first photo is the cover and is also used as the preview image when the
page is shared on social media. To use a different cover, set
`image: "/assets/images/projects/my-new-project/05-something.jpg"`.

### Black and white

Every photo on the site is shown in black and white, and appears in its original
colour on hover. That rule is at the top of `assets/css/main.css`. The site logo
is excluded. To keep any other image in colour, give it `class="no-bw"`.

On phones and tablets there's no hover, so photos stay black and white.

### Linking an image by hand

Use `relative_url` so the `/culturalgeographies` base path is added:

```liquid
<img src="{{ '/assets/images/team/name.jpg' | relative_url }}" alt="…">
```

`oldsite/` is an archived copy of the previous WordPress site. The new pages
don't use anything in it.
