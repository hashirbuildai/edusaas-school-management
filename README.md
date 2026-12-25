# EduSaaS — School Management SaaS

Like MediSaaS, for Pakistani schools. Dark-glass, animated, mobile-ready. Cloudflare Pages + Functions + D1 + KV. No Firebase/Supabase.

## Plans (monthly PKR, editable in Platform Admin)
- Starter PKR 2,999/mo — up to 300 students
- Growth PKR 6,999/mo — up to 1000 students, exams/results/timetable/parents/reports
- Pro PKR 15,000/mo — unlimited + external website slug/API key + admissions inquiries
Manual Bank/JazzCash/EasyPaisa payment screenshot → Platform Admin approve → provision school tenant + Super Admin temp password (forced change).

## Routes
- `#/` sales site, `#/pricing`, `#/checkout?plan=growth`
- `#/platform-admin` orders approve/reject, schools, Website API slug/key, editable plans, cleanup
- `#/software/:slug/login` per-school login, `#/change-credentials` forced first-login
- `#/app/dashboard|students|teachers|classes|attendance|fees|exams|results|timetable|notices|parents|inquiries|reports` (charts every dashboard/reports page)
- `#/school/:slug` connected external demo school site, `#/api-docs`

## Demo logins (labelled demo)
| Role | Email | Password |
|---|---|---|
| Platform Admin (demo) | platform@edusaas.demo | demo123 |
| School Super Admin (demo) | super@edusaas.demo | demo123 |
| First-login forced change (demo) | first@edusaas.demo | temp123 |
Demo school slug `bright-future`, demo API key `esk_demo_bright_future_2026`.

## External school website connect
Platform Admin enables Website API + generates key (SHA-256 hashed in D1). Template: `school-website/index.html` (set API base, slug, key).
```
GET /api/public/school/:slug  (header X-Api-Key)
POST /api/public/school/:slug/inquiry {parent_name,phone,student_name,class_applying,message}
```
Returns live school, notices, classes, timetable, stats. Inquiries appear in school dashboard.

## Deploy Cloudflare Pages
1. Create D1 `edusaas-db`, KV `SESSIONS`, KV `edusaas-files` (binding FILES_KV).
2. Pages project `edusaas-school`, connect this GitHub repo, build command: none/empty, output directory: `public`.
3. Bindings: DB→edusaas-db, SESSIONS→SESSIONS, FILES_KV→edusaas-files. Redeploy.
4. Open `/api/setup` once (idempotent schema+demo seed), check `/api/health`.
See `wrangler.toml` and `schema.sql`.
