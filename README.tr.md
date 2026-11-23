# Admit Reality v2.0 (`admit-reality`)

> **AI ajanları için sıfır pohpohlamalı, çoklu-ülke izoleli, resmî baz oran çapalı ve burs durumuna göre kalibreli üniversite kabul olasılığı paketi.**

[English Documentation (README.md)](./README.md)

İnternetteki "kabul şansı hesaplayıcı" araçların ve standart yapay zekâ prompt'larının büyük çoğunluğu aynı nedenlerle bozuktur: **seni memnun etmek için rakamları şişirirler**, genel kabul oranına yapışırlar, uluslararası ve doğrudan bölüme kabul (direct-admit CS) kotalarını yok sayarlar, **need-blind / need-aware** burs uçurumunu atlarlar, farklı ülkelerin kabul kurallarını birbirine karıştırırlar ve henüz yapılmamış planlarla ya da LinkedIn'deki üniversite sonrası stajlarla lise düzeyindeki olasılığı yapay biçimde yükseltirler.

**`admit-reality` v2.0** bunu **4'lü çoklu-skill mimarisi** ile çözer (**Antigravity**, **Claude Code**, **Codex** ve **Cursor** uyumlu). Yalnızca sen açıkça çağırdığında çalışır.

---

## v2.0 Neden Farklı?

| Sıradan Kabul Hesaplayıcıları | `admit-reality` v2.0 Paketi |
| :--- | :--- |
| Genel kabul oranından tahmin yürütür | **Common Data Set (CDS)** / resmî ulusal veriler + **uluslararası & bölüm baz oranına** çapalanır |
| ABD, Avrupa ve yerel sistemleri birbirine karıştırır | `plan_a`, `plan_b` ve `plan_c` için **Ülke Bazlı İzole Ekosistem** uygular |
| Yalnız kağıt üstündeki asgari şartlara bakar | **3 Katmanlı Huni** kurar (Ülke Geneli Resmî → Üniversite/Bölüm → **Dolaylı / Fiilî Zorunlu** katmanı) |
| Üniversite içi stajları lise kıstası sanır | **`admit-linkedin-scout-tr`** katı **`admission_year` öncesi kesimi** (`Kabul Sonrası Kirlenme Yasağı / POST-ADMIT CONTAMINATION BAN`) ve post yerine sertifika/proje/ödül odaklı tarama yapar |
| Viral tweet'leri veya Reddit uç örneklerini gerçek sayar | **`admit-reddit-scout-tr`** ve **`admit-x-scout-tr`** seçilim, hayatta kalma, viral/reklam filtreleri ile `[ERİŞİM-SINIRLI]` etiketi uygular |
| Planlar ve kurs sertifikaları için yüzde artırır | **Sıkı Sıfır Enflasyon (`+0%`)**: yapılmamış planlar, taslaklar ve MOOC'lar Mevcut Doğrulanmış Olasılığı artırmaz |
| Belirsiz bir yüzdeyle bitirir | Bütçe ve sınıfa göre **Acımasızca Dürüst & ROI-Odaklı A/B/C Yol Haritası** çıkarır |

---

## 4'lü Skill Paketi (EN & TR)

### Türkçe Skill Paketi (`-Lang tr` / `--lang tr`)

| Skill Adı | Rolü | Kaynak Dosya |
| :--- | :--- | :--- |
| **`admit-reality-tr`** | Ana Orkestratör, 3 Katmanlı Huni, CDS/Burs/Bölüm Kalibrasyonu ve A/B/C ROI Yol Haritası | [`skills/admit-reality-tr/SKILL.md`](./skills/admit-reality-tr/SKILL.md) |
| **`admit-reddit-scout-tr`** | Seçilim ve hayatta kalma yanlılığı filtreli niteliksel kabul/ret sinyal tarayıcısı (`[REDDIT-SİNYAL]`) | [`skills/admit-reddit-scout-tr/SKILL.md`](./skills/admit-reddit-scout-tr/SKILL.md) |
| **`admit-x-scout-tr`** | Viral/reklam gürültüsünü eleyen güncel politika ve burs takibi (`[X-SİNYAL]`) | [`skills/admit-x-scout-tr/SKILL.md`](./skills/admit-x-scout-tr/SKILL.md) |
| **`admit-linkedin-scout-tr`** | Katı `admission_year` öncesi kesimli lise çıktı/sertifika kıyaslayıcısı (`[LINKEDIN-ÖN-KABUL-SİNYAL]`) | [`skills/admit-linkedin-scout-tr/SKILL.md`](./skills/admit-linkedin-scout-tr/SKILL.md) |

### İngilizce Skill Paketi (`-Lang en` / `--lang en`)

| Skill Adı | Rolü | Kaynak Dosya |
| :--- | :--- | :--- |
| **`admit-reality`** | İngilizce Ana Orkestratör, 3 Katmanlı Huni, CDS/Burs/Bölüm Kalibrasyonu ve A/B/C ROI Yol Haritası | [`skills/admit-reality/SKILL.md`](./skills/admit-reality/SKILL.md) |
| **`admit-reddit-scout`** | İngilizce niteliksel kabul/ret sinyal tarayıcısı — seçilim & hayatta kalma yanlılığı filtreli (EN çıktı: `[REDDIT-SIGNAL]` / TR paketi: `[REDDIT-SİNYAL]`) | [`skills/admit-reddit-scout/SKILL.md`](./skills/admit-reddit-scout/SKILL.md) |
| **`admit-x-scout`** | İngilizce güncel politika ve burs takibi — viral/reklam filtreli (EN çıktı: `[X-SIGNAL]` / TR paketi: `[X-SİNYAL]`) | [`skills/admit-x-scout/SKILL.md`](./skills/admit-x-scout/SKILL.md) |
| **`admit-linkedin-scout`** | İngilizce kabul-öncesi çıktı/sertifika kıyaslayıcısı — katı `admission_year` kesimli (EN çıktı: `[LINKEDIN-PRE-ADMIT-SIGNAL]` / TR paketi: `[LINKEDIN-ÖN-KABUL-SİNYAL]`) | [`skills/admit-linkedin-scout/SKILL.md`](./skills/admit-linkedin-scout/SKILL.md) |

---

## v2.0 Mimarisi ve Akış Diyagramı

```mermaid
flowchart TD
    P["templates/profile.yaml (v2.0: Plan A / B / C + verified vs. planned)"] --> O["admit-reality-tr / admit-reality (Orkestratör)"]
    O --> S1["Aşama 1: Profil Denetimi, Eksik Etiketleri & +0% Enflasyon Kilidi"]
    S1 --> S2["Aşama 2: Ülke İzoleli 3 Katmanlı Huni (Resmî Kurum -> Üniversite/Bölüm -> Dolaylı Zorunlu)"]
    S2 --> R["admit-reddit-scout-tr"]
    S2 --> X["admit-x-scout-tr"]
    S2 --> L["admit-linkedin-scout-tr [Kabul Öncesi Kesimi]"]
    R --> S4["Aşama 4: Baz Oran, Burs/EFC Çarpanları, Taban Kapısı & Yıl-Sonu Senaryosu"]
    X --> S4
    L --> S4
    S4 --> S5["Aşama 5: Acımasızca Dürüst ROI-Odaklı A/B/C Yol Haritası & +0% Tuzaklar"]
```

---

## Hızlı Kurulum

`-Skill` / `--skill` parametresiyle `all` (varsayılan — 4 skill'in tamamını kurar), `core`, `reddit`, `x` veya `linkedin` seçilebilir.

### Windows (PowerShell)
```powershell
# Antigravity / Codex (.agents/skills) içine tüm Türkçe 4'lü paketi kur
.\install.ps1 -Target antigravity -Lang tr -Skill all -ProjectPath "C:\calisma\klasorun"

# Claude Code (.claude/skills) içine tüm İngilizce 4'lü paketi kur
.\install.ps1 -Target claude -Lang en -Skill all -ProjectPath "C:\calisma\klasorun"

# Cursor (.cursor/rules/admit-linkedin-scout-tr.mdc) içine yalnız LinkedIn scout kur
.\install.ps1 -Target cursor -Lang tr -Skill linkedin -ProjectPath "C:\calisma\klasorun" -Force
```

### macOS / Linux (Bash)
```bash
# Desteklenen hedefler: antigravity | codex | claude | cursor
# Desteklenen skill seçimleri: all | core | reddit | x | linkedin
./install.sh --target antigravity --lang tr --skill all --project /calisma/klasorun

# Claude Code içine İngilizce paketi kur
./install.sh --target claude --lang en --skill all --project /calisma/klasorun --force

# Cursor içine yalnız ana orkestratörü kur
./install.sh --target cursor --lang tr --skill core --project /calisma/klasorun
```

### Manuel Kurulum
- **Antigravity / Codex:** `skills/admit-reality-tr/`, `skills/admit-reddit-scout-tr/`, `skills/admit-x-scout-tr/` ve `skills/admit-linkedin-scout-tr/` (veya İngilizce klasörleri) `<calisma-alanin>/.agents/skills/` altına kopyala.
- **Claude Code:** Aynı 4 klasörü `<calisma-alanin>/.claude/skills/` (veya global `~/.claude/skills/`) altına kopyala.
- **Cursor:** Kurulan her skill için ayrı bir `.cursor/rules/<skill-name>.mdc` dosyası oluştur (`admit-reality-tr.mdc`, `admit-reddit-scout-tr.mdc`, `admit-x-scout-tr.mdc`, `admit-linkedin-scout-tr.mdc` veya İngilizce karşılıkları); installer betikleri bu dönüşümü otomatik yapar.

---

## Nasıl Kullanılır?

1. *(Önerilen)* [`templates/profile.yaml`](./templates/profile.yaml) (`schema_version: "2.0"`) dosyasını `my-profile.yaml` olarak kopyala; `student_status`, `plans` (`plan_a`, `plan_b`, `plan_c`), `financial_aid` ve **doğrulanmış** kanıtları (`verified`) doldur; henüz bitmemiş tüm planları mutlaka `this_year_planned_additions` bölümünde tut.
2. Ajanından **açıkça çağır** (oturum başında veya kendiliğinden asla tetiklenmez):
   - Türkçe: *"`admit-reality-tr` skill'ini kullanarak `my-profile.yaml` profilime ve burs durumuma göre Plan A, Plan B ve Plan C kabul olasılıklarımı 3 platform taraması ve ROI odaklı yol haritasıyla hesapla."*
   - İngilizce: *"Use `admit-reality` with my `my-profile.yaml` to evaluate Plan A, Plan B, and Plan C realistically given my full-aid need, including all 3 platform scouts and an ROI-ordered roadmap."*
3. Dilersen tekil scout'ları da (ör. belirli bir `admission_year` kesimiyle `admit-linkedin-scout-tr`) doğrudan çağırabilirsin.

---

## Repo Yapısı

- [`skills/admit-reality-tr/SKILL.md`](./skills/admit-reality-tr/SKILL.md) — Türkçe Ana Orkestratör
- [`skills/admit-reddit-scout-tr/SKILL.md`](./skills/admit-reddit-scout-tr/SKILL.md) — Türkçe Reddit Tarayıcısı
- [`skills/admit-x-scout-tr/SKILL.md`](./skills/admit-x-scout-tr/SKILL.md) — Türkçe X Tarayıcısı
- [`skills/admit-linkedin-scout-tr/SKILL.md`](./skills/admit-linkedin-scout-tr/SKILL.md) — Türkçe LinkedIn Lise-Öncesi Kıyaslayıcısı
- [`skills/admit-reality/SKILL.md`](./skills/admit-reality/SKILL.md) — İngilizce Ana Orkestratör
- [`skills/admit-reddit-scout/SKILL.md`](./skills/admit-reddit-scout/SKILL.md) — İngilizce Reddit Tarayıcısı
- [`skills/admit-x-scout/SKILL.md`](./skills/admit-x-scout/SKILL.md) — İngilizce X Tarayıcısı
- [`skills/admit-linkedin-scout/SKILL.md`](./skills/admit-linkedin-scout/SKILL.md) — İngilizce LinkedIn Lise-Öncesi Kıyaslayıcısı
- [`templates/profile.yaml`](./templates/profile.yaml) — v2.0 çoklu-plan öğrenci profili ve burs şablonu
- [`docs/METHODOLOGY.md`](./docs/METHODOLOGY.md) — 5 aşamalı metodoloji, 3 katmanlı huni, scout yanlılık kuralları ve burs çarpanları
- [`docs/ANTI_INFLATION_TESTS.md`](./docs/ANTI_INFLATION_TESTS.md) — `+0%`, LinkedIn kirlenme reddi, Dolaylı Zorunlu, A/B/C izolasyonu ve İsteğe Bağlı Olasılık Kapısını doğrulayan 10 test
- [`examples/sample-report-international-aid.md`](./examples/sample-report-international-aid.md) — Anonimleştirilmiş 11. sınıf çoklu-plan örnek raporu

---

## Önemli Uyarı

Seçici üniversitelerde kabul süreçleri bütüncül (holistic), yüksek rekabetli ve belirsizlik içerir. Bu paketin ürettiği tüm yüzdeler **`[TAHMİNİ]`** (`[ESTIMATED]`) etiketlidir; kanıta dayalı bir gerçekçilik kalibrasyonudur, kesin kabul garantisi veya resmî danışmanlık yerine geçmez.

## Lisans

MIT Lisansı — bkz. [`LICENSE`](./LICENSE). Yeni CDS verileri, farklı ülke müfredat notları ve kalibrasyon iyileştirmeleri için PR'lara açıktır.
