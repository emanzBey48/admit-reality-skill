# Admit Reality Skill (`admit-reality`)

> **AI ajanları için sıfır pohpohlamalı, resmî baz oran çapalı ve burs durumuna göre kalibreli üniversite kabul olasılığı skill'i.**

[English Documentation (README.md)](./README.md)

İnternetteki "kabul şansı hesaplayıcı" araçların ve standart yapay zekâ prompt'larının büyük çoğunluğu tek bir sebeple bozuktur: **seni memnun etmek için rakamları şişirirler.** Sadece GPA + SAT alıp genel kabul oranıyla tahmin yürütürler; uluslararası kabul oranını, **need-blind / need-aware** burs uçurumunu ve seçilim yanlılığını yok sayarlar; her küçük proje fikrinde yüzdeyi artırırlar.

**`admit-reality`** bunu düzeltmek için geliştirilmiş açık kaynaklı bir **Agent Skill**'idir (**Antigravity**, **Claude Code**, **Codex** ve **Cursor** uyumlu). Yalnızca sen açıkça çağırdığında çalışır.

---

## Neden Farklı?

| Sıradan Kabul Hesaplayıcıları | `admit-reality` Skill'i |
| :--- | :--- |
| Genel kabul oranından tahmin yürütür | **Resmî Common Data Set (CDS)** + **uluslararası / bölüm baz oranına** çapalanır |
| Burs ihtiyacını görmezden gelir | **Need-blind vs. need-aware** farkını gerçek EFC / burs ihtiyacına göre açıkça uygular |
| "Yapacağım" denen planlarda ve küçük kurslarda yüzdeyi artırır | **Sıfır Enflasyon Kuralı (`+0%`)**: niyetler, hobi repoları ve hakemsiz taslaklar yüzdeyi **hiç artırmaz** |
| Tek geçişli iyimser özet | **3 Açıdan Çapraz Denetim**: (1) Resmî CDS/Burs Araştırmacısı, (2) Kabul/Ret Profil Kalibratörü, (3) Kabul Görevlisi / Şeytanın Avukatı |
| Eksik veriyi sessizce uydurur | Eksik her çekirdek veriyi `[EKSİK / TAHMİNİ]` diye işaretler |
| Ya aşırı pohpohlar ya yapay sertlik yapar | **Sıfır pohpohlama + hakkaniyet**: açıkları doğrudan söyler, gerçekten nadir ve kanıtlı başarıların hakkını da somut kanıtıyla verir |

---

## Hızlı Kurulum

### Windows (PowerShell)
```powershell
# Antigravity / Codex (.agents/skills) içine Türkçe skill kurulumu
.\install.ps1 -Target antigravity -Lang tr -ProjectPath "C:\calisma\klasorun"

# İngilizce sürümü Claude Code içine kurmak için
.\install.ps1 -Target claude -Lang en -ProjectPath "C:\calisma\klasorun"
```

### macOS / Linux (Bash)
```bash
# Desteklenen hedefler: antigravity | codex | claude | cursor
./install.sh --target antigravity --lang tr --project /calisma/klasorun
```

### Manuel Kurulum
- **Antigravity / Codex:** `skills/admit-reality-tr/` (veya İngilizce için `skills/admit-reality/`) klasörünü `<calisma-alanin>/.agents/skills/` altına kopyala.
- **Claude Code:** Aynı klasörü `<calisma-alanin>/.claude/skills/` (veya global `~/.claude/skills/`) altına kopyala.
- **Cursor:** `SKILL.md` dosyasını `.cursor/rules/admit-reality.mdc` olarak ekle.

---

## Nasıl Kullanılır?

1. *(Önerilen)* [`templates/profile.yaml`](./templates/profile.yaml) dosyasını kopyalayıp **doğrulanmış** skorlarını, müfredatını ve **burs/EFC durumunu** doldur; henüz bitmemiş planları mutlaka `planned_not_counted` bölümünde ayrı tut.
2. Ajanından **açıkça çağır** (oturum başında veya kendiliğinden asla tetiklenmez):
   > *"`admit-reality-tr` skill'ini kullanarak mevcut burs durumuma göre Brown Üniversitesi (ED ve RD) için gerçekçi kabul olasılığımı hesapla."*
3. Ajanın paralel alt ajan destekliyorsa 3 araştırmacıyı paralel çalıştırıp çelişkileri çapraz denetler ve tek raporda sunar; tekil ajanda aynı 3 aşamayı sırayla yürütür.

---

## Repo Yapısı

- [`skills/admit-reality/SKILL.md`](./skills/admit-reality/SKILL.md) — Evrensel İngilizce Agent Skill
- [`skills/admit-reality-tr/SKILL.md`](./skills/admit-reality-tr/SKILL.md) — Evrensel Türkçe Agent Skill
- [`templates/profile.yaml`](./templates/profile.yaml) — Evrensel öğrenci profil & burs şablonu
- [`docs/METHODOLOGY.md`](./docs/METHODOLOGY.md) — Baz oran çapası, burs çarpanları, sıfır enflasyon tablosu ve yanlılık açıklamaları
- [`docs/ANTI_INFLATION_TESTS.md`](./docs/ANTI_INFLATION_TESTS.md) — Ufak eklemelerde `+0%` kuralını doğrulayan test vakaları
- [`examples/sample-report-international-aid.md`](./examples/sample-report-international-aid.md) — Anonimleştirilmiş örnek çıktı

---

## Önemli Uyarı

Seçici üniversitelerde kabul süreçleri bütüncül (holistic), yüksek rekabetli ve belirsizlik içerir. Bu skill'in ürettiği tüm yüzdeler **`[TAHMİNİ]`** etiketlidir; kanıta dayalı bir gerçekçilik kalibrasyonudur, kesin kabul garantisi veya resmî danışmanlık yerine geçmez.

## Lisans

MIT Lisansı — bkz. [`LICENSE`](./LICENSE). Yeni CDS verileri, farklı ülke müfredat notları ve kalibrasyon iyileştirmeleri için PR'lara açıktır.
