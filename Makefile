# telnetquiz: mobile/ (Android, Kotlin) + cms/ (TanStack Start CMS + tts-api)
# cms     -> http://localhost:3000
# tts-api -> http://localhost:8000

CMS_ENV := cms/.env
TTS_ENV := cms/tts-api/.env

.PHONY: help setup dev dev-cms dev-tts apk apk-release mobile-test cms

help:
	@echo "make setup        - install cms and tts-api deps, copy env templates"
	@echo "make dev          - run cms and tts-api together (Ctrl-C stops all)"
	@echo "make dev-cms      - run only the cms dev server"
	@echo "make dev-tts      - run only the tts-api"
	@echo "make apk          - build the debug APK (needs mobile/api.properties and google-services.json)"
	@echo "make apk-release  - build the unsigned release APK"
	@echo "make mobile-test  - run the Android unit tests"
	@echo "make cms t=<target> - run any cms/Makefile target, e.g. make cms t=seed:content"

# Copies env templates only when the file does not exist yet. Fill in the
# Supabase, Google OAuth and Cloudflare R2 values before using the cms.
setup:
	@[ -f $(CMS_ENV) ] || { cp $(CMS_ENV).example $(CMS_ENV); echo "created $(CMS_ENV): fill in its values"; }
	@[ -f $(TTS_ENV) ] || cp $(TTS_ENV).example $(TTS_ENV)
	cd cms && bun install
	cd cms/tts-api && uv sync

dev:
	$(MAKE) -C cms dev

dev-cms:
	$(MAKE) -C cms dev:cms

dev-tts:
	$(MAKE) -C cms dev:tts

apk:
	cd mobile && ./gradlew assembleDebug

apk-release:
	cd mobile && ./gradlew assembleRelease

mobile-test:
	cd mobile && ./gradlew testDebugUnitTest

cms:
	$(MAKE) -C cms $(t)
