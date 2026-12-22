# telnetquiz

Mobile network quiz app for vocational school students, plus the admin CMS that manages its content. Thesis project.

| Folder | What it is | Was |
|---|---|---|
| `mobile/` | Android app (Kotlin, Gradle) | `telnetquiz` |
| `cms/` | Admin CMS (Bun + Vite) and `cms/tts-api` (FastAPI, uv) | `telnetquiz-cms` |

`telnetquiz-cms` is archived. Its full commit history lives here under `cms/`.

## Run locally

Needs Bun, uv, and for the app JDK 17 with the Android SDK.

```sh
make setup   # install cms + tts-api deps, copy env templates
make dev     # cms (:3000) + tts-api (:8000), Ctrl-C stops all
make apk     # debug APK
```

`setup` copies the env templates only. Fill in the Supabase, Google OAuth and Cloudflare R2 values in the cms and tts-api env files; tts-api will not start with an empty R2 endpoint. The app build needs `mobile/api.properties` and `mobile/app/google-services.json`, the same files CI writes from secrets.

Open `mobile/` in Android Studio. `make cms t=<target>` runs any `cms/Makefile` target, for example `make cms t=populate-content`.

## Releases

| Tag | Workflow | Result |
|---|---|---|
| `mobile-v1.2.3` | `mobile-release.yaml` | signed APK on a GitHub release |
| `cms-v1.2.3` | `cms-publish-deploy.yml` | GHCR images tagged `1.2.3`, then deploy |

Pushes to `dev` that touch `mobile/` build a debug APK. Pushes to `master` that touch the cms build and deploy it with the `latest` tag.
