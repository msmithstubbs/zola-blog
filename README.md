# Matt Stubbs's blog

Built with Zola 0.18.0 and hosted on Cloudflare Pages.

## Build

Run `sh build.sh`. Local builds and production builds on `main` use
`base_url` from `config.toml`. Other Cloudflare Pages branches use
`CF_PAGES_URL` so preview links stay within their preview deployment.

## Cloudflare Pages

Project: `zola-blog` (hostname `zola-blog-127.pages.dev`).
Production branch: `main`. Output directory: `public`.

Set `ZOLA_VERSION=0.18.0` in both production and preview environment variables;
Cloudflare installs Zola automatically. Do not add an `asdf plugin add` step:
the plugin is already installed by the build environment.

Set the build command to:

```sh
sh build.sh
```

Do not pass `--base-url $CF_PAGES_URL` unconditionally: production also
receives a deployment-specific Pages hostname, which overrides the public
domain in `config.toml` and sends readers to the protected Pages site.
No Cloudflare Access changes are needed.
