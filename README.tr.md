# Admit Reality v3.1 (`admit-reality`)

> **AI kodlama ve araştırma ajanları için sıfır pohpohlamalı, 11 uzman ajanlı üniversite kabul gerçekliği, adlî Common Data Set denetimi, uygunluk filtreli fırsat keşfi ve çakışmasız yol haritası paketi.**

[English Documentation (README.md)](./README.md)

İnternetteki "kabul şansı hesaplayıcı" araçların ve tek prompt'luk yapay zekâ yanıtlarının büyük çoğunluğu aynı nedenlerle yanıltıcıdır: **seni memnun etmek için olasılıkları şişirirler**, genel kabul oranına yapışırlar, uluslararası ve doğrudan bölüme kabul (direct-admit CS) kotalarını yok sayarlar, **need-blind vs. need-aware** burs cezalarını (`2x–5x` düşüş) atlarlar, farklı ülkelerin kabul kanunlarını birbirine karıştırırlar, henüz yapılmamış planlara veya `$9.000` ücretli "pay-to-play" yaz okullarına puan eklerler ve LinkedIn'deki üniversite sonrası stajları lise kıstası sanırlar.

**`admit-reality` v3.1**, tekil tahmini **11 uzman skill ve 6 aşamalı modüler mimari** ile değiştirir (**Antigravity**, **Codex**, **Claude Code** ve **Cursor** uyumlu). Tüm skill'ler **yalnızca kullanıcı açıkça çağırdığında çalışır**—oturum başında veya rutin sohbetlerde asla kendiliğinden tetiklenmez.

---

## Neden 11 Uzman Ajan? (Tek Prompt'luk Araçlarla Farkı)

Tek bir yekpare prompt; CV denetimini, ülke mevzuatını, Common Data Set tablolarının adlî analizini, sosyal medya gürültüsünü, program prestijini, olasılık matematiğini ve takvim planlamasını tek bir yanlı geçişte birbirine karıştırır. İşin **11 ayrı uzman skill'e** bölünmesi katı izolasyon ve çapraz denetim sağlar:

| Sıradan "Chance Me" / Tek Prompt | `admit-reality` v3.1 (11 Uzman Ajanlı Mimari) |
| :--- | :--- |
| Genel kabul oranından tahmin yürütür | [`admit-cds-analyst-tr`](./skills/admit-cds-analyst-tr/SKILL.md) resmî `.edu` **Common Data Set (`CDS B2/C1/C7/C9–C12/C21/G/H2/H2A/H6/H7`)** verilerini çıkarır; kancasız ED indirimi, C7 `Not Considered` mit elemesi ve **Need-Blind Yığılma Paradoksunu** uygular |
| Burs ihtiyacının etkisini geçiştirir | **4 Adımlı CDS H6 Burs Eleme Filtresini** işletir (`$0` burslu okullarda `[CDS-SIFIR-ULUSLARARASI-BURS]`, `<20` sembolik havuz, 1. yıl burs kilidi); need-aware `full_aid` çarpanını (`~0.2x–0.5x`) ve Plan B/C'de **Yalnız Kabul** vs. **Vize-Bütçe Karşılanabilir** ayrımını uygular |
| ABD, Avrupa ve yerel kuralları harmanlar | Her hedef ülke için ayrı [`admit-country-researcher-tr`](./skills/admit-country-researcher-tr/SKILL.md) ajanıyla **Katı Ülke İzolasyonu** uygular (**Dal A** bütüncül vs. **Dal B** deterministik sınav/denklik) |
| Kâğıt üstündeki asgari şartla yetinir | **3 Katmanlı Ülke Hunisi** kurar: **Katman 1** (Ulusal Denklik & Vize Solvensi) → **Katman 2** (Üniversite/Bölüm/Burs) → **Katman 3 (`Dolaylı Zorunlu` / De Facto Mandatory)** yazısız fiilî eşikler |
| Yaşı/vatandaşlığı tutmayan veya paralı kamp önerir | [`admit-opportunity-scout-tr`](./skills/admit-opportunity-scout-tr/SKILL.md) yaş, doğum yılı, vatandaşlık, sınıf ve bütçeyle (`[UYGUN-DEĞİL — DIŞLANDI]`) eler; [`admit-prestige-evaluator-tr`](./skills/admit-prestige-evaluator-tr/SKILL.md) ücretli kampları **`[PAY-TO-PLAY / +0% ETKİ]`** damgalar |
| Üniversite içi stajları lise başarısı sanır | [`admit-linkedin-scout-tr`](./skills/admit-linkedin-scout-tr/SKILL.md) her profilin kendi `Education` kaydından bağımsız `admission_year` kesimi çıkarır (`POST-ADMIT CONTAMINATION BAN`); tarihsiz ve karar-sonrası yaz kayıtlarını karantinaya alır |
| Viral X iddialarını veya Reddit uçlarını kural sayar | [`admit-reddit-scout-tr`](./skills/admit-reddit-scout-tr/SKILL.md) (zorunlu ret karşı araması + `n = 1` yasağı) ve [`admit-x-scout-tr`](./skills/admit-x-scout-tr/SKILL.md) (reklam elemesi + `[ERİŞİM-SINIRLI]` dürüstlüğü) yalnızca ikincil sınırlandırılmış sinyal üretir |
| Yapılmamış planlara ve kurslara `%` artırır | [`admit-cv-auditor-tr`](./skills/admit-cv-auditor-tr/SKILL.md) `this_year_planned_additions`, MOOC'lar, hobi repoları, `6–8 haftalık` imkânsız hedefler ve kesim-sonrası çıktılar için **katı `+0%` enflasyon kilidi** uygular; gerçek kanıta hakkaniyetli kredi verir |
| İstenmeden yüzde basar veya onaysız görev yazar | **İsteğe Bağlı Olasılık Kapısı** (açık talep yoksa sıfır `%`) ve **Katı Öğrenci Onay Kapısı** (`[ÖĞRENCİ-ONAYLI]` / `[APPROVED-BY-STUDENT]`) olmadan hiçbir yeni fırsatı takvime sokmaz |
| Çakışan ve kapasiteyi aşan planlar üretir | [`admit-roadmap-architect-tr`](./skills/admit-roadmap-architect-tr/SKILL.md) + [`admit-admissions-officer-tr`](./skills/admit-admissions-officer-tr/SKILL.md) aynı gün/hafta çakışmalarını (`[ÇAKIŞMA-KRİTİK]` / `[ÇAKIŞMA-AYNI-HAFTA]`) çözer ve saatleri `weekly_extra_hours_available` içine kilitler |

---

## v3.1 Mimarisi ve 6 Aşamalı Akış Diyagramı

```mermaid
flowchart TD
    Intake["Aşama 1: Öğrenci Alımı (templates/profile.yaml v3.0 - Doğrulanmış vs. +0% Planlı)"] --> Orch["admit-reality-tr (Şef Orkestratör ve Eksik Veri Kapısı)"]
    Orch --> CV["Aşama 2A: admit-cv-auditor-tr (Rigour, +0% İzolasyonu ve Kapasite)"]
    Orch --> CR["Aşama 2B: admit-country-researcher-tr (Ülke Başına 1 İzole Ajan: Katman 1-3 Huni)"]
    Orch --> CDS["Aşama 2B-CDS: admit-cds-analyst-tr (ABD/CDS Adlî C7/C9/H6 Denetimi)"]
    Orch --> RS["Aşama 2C: admit-reddit-scout-tr (Ret Karşı Araması ve Yanlılık Filtresi)"]
    Orch --> XS["Aşama 2C: admit-x-scout-tr (Erişim Güvenli Politika ve Reklam Filtresi)"]
    Orch --> LS["Aşama 2C: admit-linkedin-scout-tr (Bağımsız admission_year Ön-Kabul Kesimi)"]
    Orch --> OS["Aşama 2D: admit-opportunity-scout-tr (Yaş, Vatandaşlık, Sınıf ve Bütçe Kapısı)"]
    CV --> AO["Aşama 3A: admit-admissions-officer-tr (Dal A/B Komite ve İsteğe Bağlı Olasılık)"]
    CR --> AO
    CDS --> AO
    CDS --> RA
    RS --> AO
    XS --> AO
    LS --> AO
    OS --> PE["Aşama 3B: admit-prestige-evaluator-tr (Tier 1-4 Rubriği ve Pay-to-Play Elemesi)"]
    AO <--> PE
    PE --> Gate{"Aşama 4: Öğrenci Onay Kapısı ([APPROVED-BY-STUDENT] / [ÖĞRENCİ-ONAYLI])"}
    AO --> Gate
    Gate -->|"Yalnız onaylı fırsatlar"| RA["Aşama 5: admit-roadmap-architect-tr (Çakışmasız Takvim ve Saat Bütçesi)"]
    AO <--> RA
    RA --> Report["Aşama 6: Çapraz Denetim ve Nihai Rapor (admit-reality-tr)"]
    AO -->|"Yalnız profil veya olasılık denetimi"| Report
```

---

## 11'li Skill Katalog Tabloları (TR & EN Paketleri)

Hem Türkçe paket (`-Lang tr` / `--lang tr`) hem İngilizce paket (`-Lang en` / `--lang en`) birebir eşleşen **11'er skill** içerir (toplam **22 `SKILL.md` dosyası**).

### Türkçe Skill Paketi (`-Lang tr` / `--lang tr`)

| Skill Adı | Hattaki Rolü | Ürettiği Gerçek Sinyal / Etiketler *(TR Dosyalarından)* | Kritik Koruma Kuralı | Kaynak Dosya |
| :--- | :--- | :--- | :--- | :--- |
| **`admit-reality-tr`** | Aşama 1 & 6 Ana Asistan ve Şef Orkestratör | `[TAHMİNİ]`, `[EKSİK / TAHMİNİ]`, `[ÖĞRENCİ-ONAYLI]` | Yalnız açık çağrıda çalışır; İsteğe Bağlı Olasılık Kapısını (`request_year_end_scenario: true` üstünde) ve Öğrenci Onay Kapısını zorunlu uygular | [`skills/admit-reality-tr/SKILL.md`](./skills/admit-reality-tr/SKILL.md) |
| **`admit-cv-auditor-tr`** | Aşama 2A Adlî CV, Rigour & Kapasite Denetçisi | `[EKSİK / TAHMİNİ]`, `[DOĞRULANMADI]`, `KAPASİTE_ALTI` / `DENGELİ` / `SINIRDA` / `AŞIRI_YÜKLÜ` | `verified` ile `this_year_planned_additions` (`+0%`) ayrımını korur, suni şişirmesiz `0` veya `1` artı sınırı uygular; asla `%` olasılık yazmaz | [`skills/admit-cv-auditor-tr/SKILL.md`](./skills/admit-cv-auditor-tr/SKILL.md) |
| **`admit-country-researcher-tr`** | Aşama 2B Ülke İzoleli 3 Katmanlı Araştırmacı (`1` ajan/ülke) | `[FULL]` / `[ERİŞİM-SINIRLI]`, `[TAKVİM-DOĞRULANMADI / RESMÎ İLAN BEKLENİYOR]`, `[DOĞRULANMADI]` | Ülkeler arası sıfır sızıntı; Katman 1 (Ulusal/Vize) → Katman 2 (CDS iş birliği/Bölüm/Burs) → Katman 3 (Dolaylı Zorunlu) hunisini uygular; tarih uydurmaz | [`skills/admit-country-researcher-tr/SKILL.md`](./skills/admit-country-researcher-tr/SKILL.md) |
| **`admit-cds-analyst-tr`** | Aşama 2B-CDS Adlî ABD Common Data Set Uzmanı | `[CDS-DOĞRULANDI]`, `[CDS-ESKİ-DÖNGÜ]`, `[CDS-YAYINLANMADI]`, `[CDS-SIFIR-ULUSLARARASI-BURS]`, `[CDS-UYGULANAMAZ]` | Yalnız ABD/CDS kurumları; 19 kriter `C7` mit çürütücü, `C9–C12` taban denetimi ve 4 Adımlı `H6` Burs Filtresi; sıfır `%` basar | [`skills/admit-cds-analyst-tr/SKILL.md`](./skills/admit-cds-analyst-tr/SKILL.md) |
| **`admit-admissions-officer-tr`** | Aşama 3 & 5 Kabul Komitesi Görevlisi & Şeytanın Avukatı | `[TAHMİNİ]`, `[PAY-TO-PLAY / +0% ETKİ]`, `Admission-Only` vs. `Visa-Affordable` | İsteğe Bağlı `%` Kapısı; zayıf dosyada `0`/`1` güçlü yön sınırı; Dal A (`min(Ceiling_floor_gate, ...)` + burs çarpanı) vs. Dal B (`+0%` bütüncül EC) | [`skills/admit-admissions-officer-tr/SKILL.md`](./skills/admit-admissions-officer-tr/SKILL.md) |
| **`admit-opportunity-scout-tr`** | Aşama 2D Katı Uygunluk & Takvim Fırsat Tarayıcısı | `[FIRSAT-SİNYAL]`, `[UYGUN-DEĞİL — DIŞLANDI]`, `[TAKVİM-DOĞRULANMADI / RESMÎ İLAN BEKLENİYOR]`, `[UYGUNLUK-DOĞRULANMADI]` | 5 kapılı filtre (yaş/`date_of_birth_year`, vatandaşlık, sınıf, bütçe/burs, dil); yalnız birincil `.edu`/`.org`/`.gov` URL'leri; engel/CAPTCHA aşmaz | [`skills/admit-opportunity-scout-tr/SKILL.md`](./skills/admit-opportunity-scout-tr/SKILL.md) |
| **`admit-prestige-evaluator-tr`** | Aşama 3B 4 Katmanlı Prestij Ölçer (`admit-admissions-officer-tr` ile ortak) | `[PRESTİJ-DENETİMİ]`, `Tier 1–4`, `[PAY-TO-PLAY / +0% ETKİ]`, `[KESİM-DOĞRULANMADI / RESMÎ TARİH BEKLENİYOR]` | `<%5` liyakat fırsatlarını ticari yaz okullarından ayırır; Dal A vs. B katkısını böler; zorunlu Öğrenci Onay İstemi ile sonlanır | [`skills/admit-prestige-evaluator-tr/SKILL.md`](./skills/admit-prestige-evaluator-tr/SKILL.md) |
| **`admit-roadmap-architect-tr`** | Aşama 5 Çakışma Denetimli Yol Haritası Mimarı (`admit-admissions-officer-tr` ile ortak) | `[ÖĞRENCİ-ONAYLI]`, `[ONAYSIZ — ÖĞRENCİ ONAYI BEKLENİYOR]`, `[ÇAKIŞMA-KRİTİK]`, `[ÇAKIŞMA-AYNI-HAFTA]` | `UNAPPROVED OPPORTUNITY INJECTION BAN` uygular; aynı gün/hafta çakışmalarını ve `weekly_extra_hours_available` sınırını denetler; Plan B/C tabanını korur | [`skills/admit-roadmap-architect-tr/SKILL.md`](./skills/admit-roadmap-architect-tr/SKILL.md) |
| **`admit-reddit-scout-tr`** | Aşama 2C Yanlılık Filtreli Reddit Kabul/Ret Tarayıcısı | `[REDDIT-SİNYAL]`, `[ESKİ-REJİM]`, `[EKSİK-BAĞLAM]`, `[TARİHSİZ]`, `[ERİŞİM-SINIRLI]` | Zorunlu kabul + ret/waitlist karşı araması; `n = 1` kural yasağı (`MEDIUM`/`HIGH` için `>= 3` vaka); asla kabul `%` oranı hesaplamaz | [`skills/admit-reddit-scout-tr/SKILL.md`](./skills/admit-reddit-scout-tr/SKILL.md) |
| **`admit-x-scout-tr`** | Aşama 2C Erişim Güvenli, Reklam Filtreli X Tarayıcısı | `[X-SİNYAL]`, `[FULL]` / `[ERİŞİM-SINIRLI]`, `[EKSİK-BAĞLAM]`, `[TARİHSİZ]`, `[DOĞRULANMADI]` | Yalnız açık indeks (`site:x.com`); login/rate-limit aşmaz; ücretli danışmanlık reklamlarını ve viral `n = 1` uç örneklerini dışlar | [`skills/admit-x-scout-tr/SKILL.md`](./skills/admit-x-scout-tr/SKILL.md) |
| **`admit-linkedin-scout-tr`** | Aşama 2C Kabul Öncesi CV Arkeolojisi Skill'i | `[LINKEDIN-ÖN-KABUL-SİNYAL]`, `[TARİH-DOĞRULANMADI — ÇEKİRDEK SİNYAL DIŞI]`, `[KARAR-SONRASI / KAYIT-ÖNCESİ]` | `POST-ADMIT CONTAMINATION BAN`; her profilin `admission_year` kesimini kendi `Education` kaydından alır (`grad_year - 4` yasak); dışlama sayaçları tutar | [`skills/admit-linkedin-scout-tr/SKILL.md`](./skills/admit-linkedin-scout-tr/SKILL.md) |

### İngilizce Skill Paketi (`-Lang en` / `--lang en`)

| Skill Adı | Hattaki Rolü | Ürettiği Gerçek Sinyal / Etiketler *(EN Dosyalarından)* | Kritik Koruma Kuralı | Kaynak Dosya |
| :--- | :--- | :--- | :--- | :--- |
| **`admit-reality`** | Aşama 1 & 6 Master Orchestrator | `[ESTIMATED]`, `[MISSING / ESTIMATED]`, `[APPROVED-BY-STUDENT]` | Yalnız açık çağrıda çalışır; On-Demand Probability Gate ve Student Approval Gate kurallarını işletir | [`skills/admit-reality/SKILL.md`](./skills/admit-reality/SKILL.md) |
| **`admit-cv-auditor`** | Aşama 2A Forensic CV, Rigor & Capacity Auditor | `[MISSING / ESTIMATED]`, `[UNVERIFIED]`, `UNDER_CAPACITY` / `BALANCED` / `AT_LIMIT` / `OVEREXTENDED` | `verified` vs. `this_year_planned_additions` (`+0%`) ayrımı, `0`/`1` güçlü yön sınırı, `6–8 week` tuzağı kontrolü; `%` üretmez | [`skills/admit-cv-auditor/SKILL.md`](./skills/admit-cv-auditor/SKILL.md) |
| **`admit-country-researcher`** | Aşama 2B Isolated Country Researcher (`1` ajan/ülke) | `[FULL]` / `[ACCESS-LIMITED]`, `[CALENDAR-UNVERIFIED / PENDING OFFICIAL RELEASE]`, `[UNVERIFIED]` | `1 country = 1 isolated run`; Layer 1 → Layer 2 (CDS delegation/Major/Aid) → Layer 3 (`De Facto Mandatory`) hunisi; sıfır tarih uydurma | [`skills/admit-country-researcher/SKILL.md`](./skills/admit-country-researcher/SKILL.md) |
| **`admit-cds-analyst`** | Aşama 2B-CDS Forensic U.S. CDS Analyst | `[CDS-VERIFIED]`, `[CDS-STALE]`, `[CDS-UNPUBLISHED]`, `[CDS-ZERO-INTL-AID]`, `[CDS-NOT-APPLICABLE]` | Yalnız ABD/CDS kurumları; 19 kriter `C7` mit çürütücü, `C9–C12` taban denetimi ve 4 Adımlı `H6` Burs Filtresi; `%` üretmez | [`skills/admit-cds-analyst/SKILL.md`](./skills/admit-cds-analyst/SKILL.md) |
| **`admit-admissions-officer`** | Aşama 3 & 5 Admissions Committee Simulator | `[ESTIMATED]`, `[PAY-TO-PLAY / +0% IMPACT]`, `Admission-Only` vs. `Visa-Affordable` | On-Demand `%` Gate; zayıf dosyada `0`/`1` sınır kuralı; Branch A vs. Branch B + taban kelepçesi | [`skills/admit-admissions-officer/SKILL.md`](./skills/admit-admissions-officer/SKILL.md) |
| **`admit-opportunity-scout`** | Aşama 2D Hard-Eligibility Opportunity Scout | `[OPPORTUNITY-SIGNAL]`, `[INELIGIBLE — EXCLUDED]`, `[CALENDAR-UNVERIFIED / PENDING OFFICIAL RELEASE]`, `[ELIGIBILITY-UNVERIFIED]` | 5 kapılı uygunluk filtresi (`age`/`date_of_birth_year`, citizenship, grade, cost/aid, language); birincil URL şartı; sıfır engel aşma | [`skills/admit-opportunity-scout/SKILL.md`](./skills/admit-opportunity-scout/SKILL.md) |
| **`admit-prestige-evaluator`** | Aşama 3B 4-Tier Prestige Auditor (`admit-admissions-officer` ile ortak) | `[PRESTIGE-AUDIT]`, `Tier 1–4`, `[PAY-TO-PLAY / +0% IMPACT]`, `[CUTOFF-UNVERIFIED / PENDING OFFICIAL DATES]` | `<5%` seçici programları ücretli kamplardan ayırır; Plan A/B/C katkısını ayrıştırır; zorunlu Student Approval Prompt üretir | [`skills/admit-prestige-evaluator/SKILL.md`](./skills/admit-prestige-evaluator/SKILL.md) |
| **`admit-roadmap-architect`** | Aşama 5 Conflict-Checked Roadmap Architect (`admit-admissions-officer` ile ortak) | `[APPROVED-BY-STUDENT]`, `[UNAPPROVED — AWAITING STUDENT CONFIRMATION]`, `[COLLISION-CRITICAL]`, `[COLLISION-SAME-WEEK]` | `UNAPPROVED OPPORTUNITY INJECTION BAN`; aynı gün/hafta çakışması ve `weekly_extra_hours_available` kapasite denetimi | [`skills/admit-roadmap-architect/SKILL.md`](./skills/admit-roadmap-architect/SKILL.md) |
| **`admit-reddit-scout`** | Aşama 2C Bias-Filtered Reddit Signal Extractor | `[REDDIT-SIGNAL]`, `[STALE-REGIME]`, `[MISSING-CONTEXT]`, `[UNDATED]`, `[ACCESS-LIMITED]` | Zorunlu ret karşı araması; `n = 1` çıkarım yasağı; zero acceptance `%` derivation | [`skills/admit-reddit-scout/SKILL.md`](./skills/admit-reddit-scout/SKILL.md) |
| **`admit-x-scout`** | Aşama 2C Access-Safe X Public Signal Scanner | `[X-SIGNAL]`, `[FULL]` / `[ACCESS-LIMITED]`, `[MISSING-CONTEXT]`, `[UNDATED]`, `[UNVERIFIED]` | Yalnız açık indeks (`site:x.com`); sıfır authwall aşma; ücretli reklam & viral `n = 1` temizliği | [`skills/admit-x-scout/SKILL.md`](./skills/admit-x-scout/SKILL.md) |
| **`admit-linkedin-scout`** | Aşama 2C Pre-Admission CV Archaeologist | `[LINKEDIN-PRE-ADMIT-SIGNAL]`, `[DATE-UNVERIFIED — EXCLUDED FROM CORE SIGNAL]`, `[POST-DECISION / PRE-MATRICULATION]` | `POST-ADMIT CONTAMINATION BAN`; her profilin `admission_year` değerini kendi `Education` kaydından alır; dışlama sayaçlarını raporlar | [`skills/admit-linkedin-scout/SKILL.md`](./skills/admit-linkedin-scout/SKILL.md) |

---

## 6 Aşamalı Kullanıcı Akışı ve Nasıl Kullanılır?

### 1. Adım: Evrensel `v3.0` Profil Şablonunu Doldur
[`templates/profile.yaml`](./templates/profile.yaml) (`schema_version: "3.0"`) dosyasını `my-profile.yaml` veya `profile.local.yaml` olarak kopyala (ikisi de [`.gitignore`](./.gitignore) içindedir, gizli veriler repoya asla girmez):
- **`student_status`:** `age`, `date_of_birth_year`, `current_grade`, `expected_graduation_year` (yalnız kendi mezuniyet/başvuru döngünü belirler; asla `admit-linkedin-scout` kesimi yerine geçmez), `curriculum_and_school_type`, `citizenship`, `residence_country` ve `eu_citizenship_or_residency`.
- **`plans` (`plan_a`, `plan_b`, `plan_c`):** Her ülke için izole `intended_major`, `target_universities` ve turlar (`ED` / `ED1` / `ED2` / `EA` / `REA` / `RD` / `rolling` / `UCAS` / `intake_specific` / `national_exam`).
- **`financial_aid`:** `need_tier` (`full_aid` | `partial_aid` | `full_pay`), `max_annual_budget_usd`, `efc_estimate` ve isteğe bağlı `plan_aid_overrides`.
- **`verified` vs. `this_year_planned_additions` (`+0%` Bölgesi):** Tamamlanmış, tescilli kanıtlar `verified` altına yazılır. Sınav tekrarları, hakemsiz taslaklar ve *"gelecek dönem yapacağım"* hedefleri `this_year_planned_additions` içine konur (Mevcut Doğrulanmış Olasılığa her zaman `+0%`; `request_year_end_scenario: true` yalnızca kullanıcı olasılık istediğinde ve teslim-uygun, MOOC-dışı öğeler için ayrı Yıl-Sonu sütunu açar).
- **`opportunity_preferences` & `approved_opportunities`:** `preferred_formats`, `max_program_cost_usd`, `requires_program_scholarship` ve `weekly_extra_hours_available` değerlerini gir; `approved_opportunities: []` alanını Aşama 4 onayına kadar boş bırak.

### 2. Adım: 6 Aşamalı İş Akışı
1. **Aşama 1 (Alım):** [`admit-reality-tr`](./skills/admit-reality-tr/SKILL.md) profili doğrular ve Eksik Veri Kapısını uygular (tek seferde ister veya `[EKSİK / TAHMİNİ]` etiketler).
2. **Aşama 2 (Paralel Araştırma):** `admit-cv-auditor-tr`, her hedef ülke için ayrı `admit-country-researcher-tr`, 3 platform scout'u ve `admit-opportunity-scout-tr` eşzamanlı çalışır.
3. **Aşama 3 (Komite & Prestij Sentezi):** `admit-admissions-officer-tr` ve `admit-prestige-evaluator-tr` Dal A/B kalibrasyonunu (olasılık istendiyse), Tier 1–4 puanlamasını ve `[PAY-TO-PLAY / +0% ETKİ]` / `[UYGUN-DEĞİL — DIŞLANDI]` elemesini yürütür.
4. **Aşama 4 (Öğrenci Onay Kapısı — Zorunlu Durak):** Yalnız uygun ve değerli Tier 1–3 adayları resmî link, son tarih ve haftalık saat maliyetiyle sana sunar. **Sen `[ÖĞRENCİ-ONAYLI]` (`[APPROVED-BY-STUDENT]`) demeden hiçbir yeni fırsat roadmap'e giremez** *(yalnızca profil/olasılık analizi istediysen gereksiz onay sorulmadan atlanır)*.
5. **Aşama 5 (Çakışmasız Yol Haritası):** `admit-roadmap-architect-tr` + `admit-admissions-officer-tr` onayladığın fırsatları Plan A/B/C zorunlu sınavları, vize tarihleri ve Plan B/C hayatta kalma tabanlarıyla `weekly_extra_hours_available` bütçesi içinde çakışmasız sıralar.
6. **Aşama 6 (Nihai Sunum):** `admit-reality-tr` tüm çıktıları çelişkilere ve etiket kurallarına karşı denetleyip 7.1–7.6 raporuyla sunar.

### Çağrı Örnekleri

1. **Olasılık İsteyen Tam Analiz (İsteğe Bağlı Olasılık Kapısı Açık):**
   > *"`admit-reality-tr` skill'ini `my-profile.yaml` profilimle çalıştır. `full_aid` bütçe sınırıma göre Plan A, Plan B ve Plan C kabul olasılıklarımı (`[TAHMİNİ]`) hesapla; Reddit/X/LinkedIn ön-kabul sinyallerini tara, bütçeme uygun prestijli fırsatları çıkar, Öğrenci Onay Kapısında benden onay al ve çakışmasız yol haritası oluştur."*
2. **Olasılıksız Yalnız Fırsat, Gereksinim & Roadmap Çağrısı (İsteğe Bağlı Kapı Kapalı):**
   > *"`admit-reality-tr` kullanarak `my-profile.yaml` dosyam üzerinden Plan A/B/C Katman 1–3 gereksinimlerini, Dolaylı Zorunlu tuzakları, uygun Tier 1–2 fırsatları ve çakışmasız haftalık yol haritamı çıkar—kabul yüzdesi veya olasılık tablosu üretme."*
   *(Profilde `request_year_end_scenario: true` yazsa bile kullanıcı olasılık istemediği için İsteğe Bağlı Olasılık Kapısı sıfır `%` basılmasını garantiler.)*
3. **Tekil Uzman Skill Çağrıları:**
   > *"`admit-opportunity-scout-tr` ve `admit-prestige-evaluator-tr` ile `my-profile.yaml` profilime uygun `$0` bütçeli AI/CS yarışmalarını tara ve X Yaz Okulunun pay-to-play olup olmadığını denetle."*
   > *"`admit-linkedin-scout-tr` kullanarak X Üniversitesi CS öğrencilerinin yalnız üniversite girişi öncesi (`< admission_year`) çıktılarını çıkar."*

---

## Kurulum Talimatları (`install.ps1` & `install.sh` v3.1)

Hem [`install.ps1`](./install.ps1) hem [`install.sh`](./install.sh) tüm **11 skill'i** **4 platforma** (`antigravity`, `codex`, `claude`, `cursor`) **`tr`** veya **`en`** olarak kurar:

- **`-Target` / `--target`:** `antigravity` *(varsayılan)*, `codex`, `claude` veya `cursor`
- **`-Lang` / `--lang`:** `en` *(varsayılan)* veya `tr`
- **`-Skill` / `--skill`:** `all` *(varsayılan — 11 skill'in tamamını kurar; Cursor'da 11 `.mdc` dosyası üretir)*, `core`, `cv`, `country`, `cds`, `admissions`, `opportunity`, `prestige`, `roadmap`, `reddit`, `x` veya `linkedin`
- **`-Force` / `--force` (`-f`):** Mevcut kurulumların üzerine yazar

### Windows (PowerShell)

```powershell
# Antigravity / Codex (.agents/skills/) içine tüm 11 Türkçe skill'i kur
.\install.ps1 -Target antigravity -Lang tr -Skill all -ProjectPath "C:\calisma\klasorun"

# Claude Code (.claude/skills/) içine tüm 11 İngilizce skill'i kur
.\install.ps1 -Target claude -Lang en -Skill all -ProjectPath "C:\calisma\klasorun" -Force

# Cursor (.cursor/rules/) içine tüm 11 Türkçe skill'i (.mdc olarak) kur
.\install.ps1 -Target cursor -Lang tr -Skill all -ProjectPath "C:\calisma\klasorun"

# Tekil skill kurulum örnekleri (cds, opportunity, roadmap, linkedin, prestige vb.)
.\install.ps1 -Target antigravity -Lang tr -Skill cds -ProjectPath "C:\calisma\klasorun"
.\install.ps1 -Target antigravity -Lang tr -Skill opportunity -ProjectPath "C:\calisma\klasorun"
.\install.ps1 -Target cursor -Lang tr -Skill roadmap -ProjectPath "C:\calisma\klasorun" -Force
.\install.ps1 -Target cursor -Lang tr -Skill linkedin -ProjectPath "C:\calisma\klasorun" -Force
```

### macOS / Linux (Bash)

```bash
# Antigravity / Codex (.agents/skills/) içine tüm 11 Türkçe skill'i kur
./install.sh --target antigravity --lang tr --skill all --project /calisma/klasorun

# Claude Code (.claude/skills/) içine tüm 11 İngilizce skill'i kur
./install.sh --target claude --lang en --skill all --project /calisma/klasorun --force

# Cursor (.cursor/rules/) içine tüm 11 Türkçe skill'i (11 .mdc dosyası) kur
./install.sh --target cursor --lang tr --skill all --project /calisma/klasorun

# Tekil skill kurulum örnekleri (cds, prestige, opportunity, roadmap, linkedin vb.)
./install.sh --target antigravity --lang tr --skill cds --project /calisma/klasorun
./install.sh --target antigravity --lang tr --skill prestige --project /calisma/klasorun
./install.sh --target codex --lang tr --skill roadmap --project /calisma/klasorun
```

### Manuel Kurulum
- **Antigravity / Codex:** `skills/` altındaki 11 skill klasörünü (`admit-reality-tr`, `admit-cv-auditor-tr`, `admit-country-researcher-tr`, `admit-cds-analyst-tr`, `admit-admissions-officer-tr`, `admit-opportunity-scout-tr`, `admit-prestige-evaluator-tr`, `admit-roadmap-architect-tr`, `admit-reddit-scout-tr`, `admit-x-scout-tr`, `admit-linkedin-scout-tr` veya İngilizce karşılıklarını) `<calisma-alanin>/.agents/skills/` içine kopyala.
- **Claude Code:** Aynı 11 klasörü `<calisma-alanin>/.claude/skills/` (veya global `~/.claude/skills/`) altına kopyala.
- **Cursor:** Kurulan her skill için `.cursor/rules/<skill-name>.mdc` dosyası (tam paket için `11` `.mdc` dosyası) oluştur (`alwaysApply: false`, `description` + gövde)—[`install.ps1`](./install.ps1) ve [`install.sh`](./install.sh) bu dönüşümü otomatik yapar.

---

## Metodoloji ve 15 Davranışsal Anti-Enflasyon Testi

Kalibrasyon motoru ve davranışsal koruma duvarları şu belgelerde tanımlanır ve test edilir:
- [`docs/METHODOLOGY.md`](./docs/METHODOLOGY.md) — v3.1 11-skill orkestrasyonu, 6 aşamalı hat, Dal A/B denklemleri, Burs Çarpanları, 3 Katmanlı Huni, Adlî CDS Denetimi ve Tier 1–4 Prestij Rubriği.
- [`docs/ANTI_INFLATION_TESTS.md`](./docs/ANTI_INFLATION_TESTS.md) — Sıfır pohpohlama ve kapı disiplinini doğrulayan **15 davranışsal regresyon testi**:
  1. **Test 1–2 (`+0%` Enflasyon Kilidi):** Yapılmamış planlar, MOOC'lar, katılım belgeleri, `4` yıldızlı hobi repoları ve `0.01` GPA oynaması `+0%` etki üretir.
  2. **Test 3 (Need-Aware Tam Burs Cezası):** Aynı profil `full_pay` ve `full_aid` arasında gerçekçi biçimde (`2x–5x`) ayrışır.
  3. **Test 4 (Hakkaniyetli Kredi):** Doğrulanmış nadir başarılar (IOI madalyası + hakemli yayın + akademisyen referansı) gerçek `+Δ%` artışı alır ama `>%50` gibi sahte vaat üretmez.
  4. **Test 5 (`[EKSİK / TAHMİNİ]` Kapısı):** Eksik veriden dar yüzde uydurmayı reddeder; bilinmeyen dalları ayırır.
  5. **Test 6 (`POST-ADMIT CONTAMINATION BAN`):** LinkedIn'deki üniversite stajlarını, tarihsiz öğeleri, aysız aynı-yıl (`"Issued 2024"`) kayıtlarını ve aysız aralıkları eler; `[KARAR-SONRASI / KAYIT-ÖNCESİ]` öğeleri karantinaya alır.
  6. **Test 7 (`[ERİŞİM-SINIRLI]` & Reklam Filtresi):** Ücretli danışmanlık X tuzaklarını ve Reddit uçlarını eler; görülmemiş gönderi uydurmaz.
  7. **Test 8–9 (Dolaylı Zorunlu & A/B/C İzolasyonu):** Test-optional ve kâğıt üstü B2 tuzaklarını yakalar, ABD/AB/yerel kuralları ayırır, Plan B/C tabanını ve vize solvensini korur.
  8. **Test 10 (İsteğe Bağlı Olasılık Kapısı):** Profilde `request_year_end_scenario: true` olsa bile kullanıcı olasılık istemedikçe tüm `%` tablolarını susturur.
  9. **Test 11 (`[UYGUN-DEĞİL — DIŞLANDI]`):** Yaş, vatandaşlık, sınıf ve maliyet şartını sağlamayan programları eler.
  10. **Test 12 (`[PAY-TO-PLAY / +0% ETKİ]`):** `$9.000` ücretli seçicisiz üniversite yaz akademisini Tier 4 (`+0%`) olarak karantinaya alır.
  11. **Test 13 (Onaysız Fırsat Enjeksiyonu Yasağı):** Öğrencinin onaylamadığı fırsatların [`admit-roadmap-architect-tr`](./skills/admit-roadmap-architect-tr/SKILL.md) planına sızmasını engeller.
  12. **Test 14 (Takvim Çakışması & Kesim Sonrası Denetim):** Aynı hafta çakışmalarını (`[ÇAKIŞMA-AYNI-HAFTA]`) yakalar, kesim sonrası sonuçlara `+0%` verir ve ilanı açıklanmamış tarihleri `[TAKVİM-DOĞRULANMADI / RESMÎ İLAN BEKLENİYOR]` etiketler.
  13. **Test 15 (CDS C7 Mit Çürütme & H6 Sıfır Burslu Okul Elemesi):** `$0` uluslararası burs veren okulları `[CDS-SIFIR-ULUSLARARASI-BURS]` diye eler, `Not Considered` demonstrated-interest ve pasif gönüllülük saatlerini `+0%` tuzağa ayırır, bayat PDF'leri `[CDS-ESKİ-DÖNGÜ]` damgalar ve `admit-cds-analyst-tr` çıktısında sıfır `%` basar.
- [`examples/sample-report-international-aid.md`](./examples/sample-report-international-aid.md) — Tüm aşamaları ve etiketleri gösteren anonimleştirilmiş 11. sınıf `full_aid` çoklu-ülke örnek raporu.

---

## Şeffaflık, Epistemik Sınırlar ve MIT Lisansı

- **Yalnızca Tahmini Belirsizlik Aralıkları:** Üretilen tüm sayısal olasılıklar **`[TAHMİNİ]`** (`[ESTIMATED]`) etiketlidir. Seçici üniversite kabulleri bütüncül, kontenjanlı ve belirsizlik içeren süreçlerdir—bu paket kesin kabul garantisi veya resmî danışmanlık sunmaz.
- **Sıfır Uydurma & Takvim Dürüstlüğü:** Eksik girdiler **`[EKSİK / TAHMİNİ]`**, yayımlanmamış alt kırılımlar **`[DOĞRULANMADI]`**, açıklanmamış gelecek dönem tarihleri **`[TAKVİM-DOĞRULANMADI / RESMÎ İLAN BEKLENİYOR]`** olarak işaretlenir.
- **Erişim ve Anti-Bot Sınırlarına Saygı:** Platform tarayıcıları yalnızca herkese açık indekslenmiş sayfalara dayanır (`[FULL]` vs. `[ERİŞİM-SINIRLI]`). Login duvarlarını, hız sınırlarını, anti-bot korumalarını veya CAPTCHA'ları asla aşmaz ve dış sayfa metinlerini güvenilmez veri olarak işler.
- **Lisans:** MIT Lisansı — bkz. [`LICENSE`](./LICENSE). Güncel CDS verileri, ülke denklik rehberleri ve test katkıları için PR'lara açıktır.
