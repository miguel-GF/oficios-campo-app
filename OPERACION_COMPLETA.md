# Operación completa · Jale (oficios-campo-app)

Cómo levantarlo, sus variables y secretos, servicios conectados y cómo publicarlo. Vigente al **14-dic-2026**.

> **Aquí no hay secretos.** Cada variable dice *dónde vive* su valor. Nunca pegues valores reales en este archivo.

## 1. Qué es

App Android *offline-first* para trabajadores de oficio: cotizaciones, clientes, abonos y recibos no fiscales, PDF y saldos sin señal. El dictado se transcribe en el teléfono; la IA pasa por el gateway central.

**Tecnología:** Flutter + SQLite (en el teléfono) · FastAPI (`backend/`, con `Dockerfile`, detrás de Cloudflare con verificación de origen) · portal web de acceso con Neon Auth (`auth_portal/`) · Stripe (suscripción) · `cloudflare/` y `supabase/`.

## 2. Levantar en tu PC

Flutter **3.44.8** fijado en `.fvmrc`. Siempre con FVM (ver `C:\laragon\www\GUIA_FVM_PARA_IAS.md`):

```powershell
fvm flutter --version        # debe decir 3.44.8
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter run              # en un emulador o celular conectado
```

Backend: `backend\.venv\Scripts\python.exe -m pytest -q backend`. Android: build con directorio explícito (ver `AGENTS.md`).

## 3. Variables de entorno y secretos

**App (`.env.example`):** `JALE_API_URL`, `JALE_AUTH_PORTAL_URL`, `JALE_DISTRIBUTION`, `PLAY_INTEGRITY_CLOUD_PROJECT_NUMBER`.

**Portal de acceso (`auth_portal/.env`):** `NEON_AUTH_BASE_URL`, `NEON_AUTH_COOKIE_SECRET` (**secreto**), `AUTH_BRIDGE_SECRET` (**secreto**), `JALE_API_INTERNAL_URL`.

**Backend (`backend/.env`):**

| Grupo | Variables |
|---|---|
| Entorno | `APP_ENV`, `ENABLE_API_DOCS`, `DATABASE_URL` (**secreto**, Neon) |
| Acceso | `AUTH_PORTAL_URL`, `AUTH_BRIDGE_SECRET` (**secreto**), `INSTALLATION_PEPPER` (**secreto**), `ORIGIN_VERIFY_SECRET` (**secreto**) |
| IA | `AI_BACKEND`, `AI_GATEWAY_URL`, `AI_GATEWAY_TOKEN` (**secreto**), `AI_GATEWAY_TIMEOUT_SECONDS`, `OPENAI_API_KEY` (**secreto**), `OPENAI_MODEL` |
| Integridad de Android | `GOOGLE_CLOUD_PROJECT_NUMBER`, `GOOGLE_SERVICE_ACCOUNT_JSON` (**secreto**), `PLAY_ANDROID_PACKAGE`, `PLAY_CERTIFICATE_SHA256`, `PLAY_VERSION_CODES`, `DIRECT_ANDROID_PACKAGE`, `DIRECT_CERTIFICATE_SHA256`, `DIRECT_VERSION_CODES` |
| Pagos | Llaves de Stripe (ver `backend/.env.example`) |

Valores reales: `.env` locales (no versionados) y los secretos del servicio en la nube en producción.

## 4. Servicios externos y accesos

| Servicio | Para qué |
|---|---|
| Google Cloud Run | Backend FastAPI (oculto detrás de Cloudflare) |
| Cloudflare | Delante del backend (verificación de origen) |
| Neon (Postgres + Neon Auth) | Datos y acceso |
| Shared AI Gateway (`api-consumo-ia`) | IA con cuota |
| Stripe | Suscripción |
| Google Play (Integrity + Console) | Distribución y verificación del APK |
| GitHub | Código (`miguel-GF/oficios-campo-app`) |

## 5. Publicar

Detalle en `docs/`. Backend con la imagen de `backend/Dockerfile`; app en Google Play.

## 6. Notas

- Los archivos reales `.env` / `.dev.vars` nunca se versionan; los respaldos `.zip` fechados y las bases locales tampoco.
- Reglas: centavos enteros, fechas ISO, cada arreglo de negocio con prueba de regresión (`AGENTS.md`).
