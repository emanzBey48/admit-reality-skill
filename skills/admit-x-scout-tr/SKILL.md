---
name: admit-x-scout-tr
description: admit-reality-tr ana orkestratörü ya da admit-admissions-officer-tr kabul komitesi simülatörü tarafından alt ajan olarak (veya kullanıcının doğrudan çağrısıyla) çalıştırılan, X (Twitter) üzerindeki kamuya açık indekslenmiş gönderilerden hedef üniversite/ülke kabul profillerini, gerçek kabul görevlisi/danışman açıklamalarını ve güncel döngü eğilimlerini tarayan v3.0 skill'i. Login/CAPTCHA duvarlarını aşmayı kesinlikle yasaklar ([FULL] vs [ERİŞİM-SINIRLI]), ücretli danışmanlık reklamlarını ve viral hayatta kalma yanlılığını ayıklar, kaynak bağlantılı [X-SİNYAL] raporu üretir. İlgisiz sohbetlerde kendiliğinden tetiklenmez.
---

# Admit X Scout TR — Erişim Güvenli, Reklam Filtreli X Tarama Skill'i (`[X-SİNYAL]`)

> **TETİK KURALI:** Bu skill **yalnızca** `admit-reality-tr` (ana orkestratör) ya da `admit-admissions-officer-tr` (kabul komitesi simülatörü) tarafından alt ajan olarak görevlendirildiğinde veya kullanıcı açıkça X (Twitter) üzerinden kabul eğilimi/kabul görevlisi paylaşımı taraması istediğinde çalıştırılır. İlgisiz sohbetlerde veya oturum açılışında kendiliğinden tetiklenmez.
>
> **v3.0 TESLİM (HANDOFF):** Üretilen ülke-ayrımlı `[X-SİNYAL]` (`[FULL]` vs `[ERİŞİM-SINIRLI]`) çıktısı, aşağıdaki erişim güvenliği ve reklam/gürültü filtreleri harfiyen korunarak hem `admit-reality-tr` hem de `admit-admissions-officer-tr` tarafından doğrudan tüketilir.

## 1. Erişim & Güvenlik Kuralı (İhlal Edilemez Sınır)

1. **Engel Aşmak Kesinlikle Yasak:** X platformundaki login duvarlarını, anti-bot engellerini, rate-limit kısıtlarını veya CAPTCHA'ları **KESİNLİKLE aşmaya çalışma**. Kimlik doğrulama arkası kazıma, başlık/çerez sahteciliği veya engel atlatma yöntemleri kullanma.
2. **Yalnızca Kamuya Açık İndeks & Açık Sayfalar:** Yalnızca kamuya açık web arama sonuçlarından (`site:x.com` / `site:twitter.com`) ve herkese açık erişilebilir sayfalardan (veya o gönderilerin link verdiği açık birincil üniversite duyurularından) yararlan.
3. **Açık Erişim Durumu Etiketi (`[FULL]` vs `[ERİŞİM-SINIRLI]`):**
   - İndekslenmiş sonuçlar tarihli, bağlamlı ve doğrulanabilir metin/kaynak sağlıyorsa **`[FULL]`** etiketi kullan.
   - Login duvarı, kesilmiş arama özeti, güncel döngü eksikliği veya yetersiz doğrulanabilir veri varsa vakit kaybetmeden **`[ERİŞİM-SINIRLI]`** diye raporla. Eksik gönderi içeriğini tahminle tamamlama veya asla uydurma.

---

## 2. Epistemik Kalibrasyon İlkeleri

1. **Kesin Doğruluk Değil, İkincil Sinyal (`[X-SİNYAL]`):** X gönderileri algoritma, kendini pazarlama ve karakter sınırı nedeniyle ağır biçimde çarpıktır. Çıktı **`[X-SİNYAL]`** düzeyindedir; baz oran veya kabul garantisi yerine geçmez.
2. **Sıfır Pohpohlama ve Sıfır Uydurma:** Viral olmuş istisnai hikâyeleri standart yol haritası gibi sunma; tarih, kullanıcı adı, alıntı veya URL uydurma.
3. **Doğrulanmış İkincil İpuçlarına Hakkaniyet:** X'i toptan da çöpe atma. Resmî üniversite kabul/burs hesaplarının duyuruları, isimli ve doğrulanabilir kabul görevlilerinin (AO/Dean) tarihli açıklamaları ile güncel döngü politika değişimleri epistemik sınırında gerçek değer taşır.
4. **Kanıt Disiplini:** Alınan her sinyalde **Net Tarih + Yazar Rolü/Doğrulama Durumu + Bağlam (vatandaşlık/burs/tur/bölüm) + Yanlılık/Erişim Etiketi + Kaynak URL** zorunludur.

---

## 3. Kamuya Açık Sorgu Stratejisi

Hem resmî/uzman açıklamalarını hem tarihli döngü sinyallerini kapsayan açık arama sorguları çalıştır:
- **Resmî Ofis & Kabul Görevlisi Açıklamaları:**
  - `site:x.com "[Üniversite]" ("admissions" OR "financial aid" OR "need-aware" OR "need-blind" OR "Early Decision" OR "ED" OR "RD") 2025 OR 2026`
  - `site:x.com ("admissions dean" OR "admissions officer" OR "director of admissions") ("[Üniversite]" OR "international financial aid" OR "test required")`
- **Güncel Döngü & Profil Sinyalleri (Ret/Waitlist Dahil):**
  - `(site:x.com OR site:twitter.com) "[Üniversite]" ("accepted" OR "rejected" OR "waitlisted" OR "deferred") ("[bölüm]" OR "international" OR "financial aid")`
  - ABD dışı hedeflerde ilgili ülke/sistem anahtar kelimelerini (`UCAS`, `A-Level`, `Abitur`, `CEnT-S`, `TOLC`, `Waterloo`, `scholarship`, resmî okul hesapları) ekle.
- Bir X gönderisi üniversitenin kendi kabul bloguna, CDS belgesine veya burs politikası sayfasına bağlantı veriyorsa açık birincil üniversite URL'sini doğrudan teyit et.

---

## 4. Gürültü, Reklam & Yanlılık Filtresi

Elde edilen her sonucu aşağıdaki elekten geçir; düşük bütünlüklü içerikleri sinyal sentezinden **kesin olarak dışla** (Bölüm 2–3'e `LOW` diye sızdırma; yalnızca Bölüm 4 elenen gürültü özetinde say/raporla):

| Gürültü Kategorisi | Tespit Ölçütü | İşlem Kuralı |
| :--- | :--- | :--- |
| **Ücretli Danışmanlık / Hazırlık Kursu Pazarlaması** | *"Öğrencimiz X Üniversitesi'ne girdi!"* reklamları; burs/EFC durumu, vatandaşlık havuzu, lise müfredatı/GPA, test skoru veya doğrulanabilir kanıt içermeyen müşteri çekme flood'ları. | **Sinyallerden KESİN DIŞLA**; Bölüm 4'te elenen reklam olarak raporla. |
| **Viral Hayatta Kalma Yanlılığı (Survivorship Bias)** | Aşırı uç veya sıra dışı tekil hikâyelerin viral olup aynı profildeki binlerce sessiz reddi görünmez kılması. | Bağlam eksikse **DIŞLA**; bağlamlı `n = 1` ise yalnız **`LOW`** (kural çıkarılamaz), viral yanlılık uyarısıyla. |
| **Bağlamsız / Tarihsiz / Çelişkili Gönderiler** | Tarihi belirsiz (`[TARİHSİZ]`) ekran görüntüleri; tur, vatandaşlık veya burs bilgisi eksik gönderiler (`[EKSİK-BAĞLAM]`) ya da çelişkili zaman çizelgeleri. | **Bölüm 2–3'ten KESİN DIŞLA** (`LOW` olarak sızdırma); yalnızca Bölüm 4'te say ve özetle. |
| **Doğrulanmamış Söylenti Hesapları** | Birincil üniversite kaynağı olmadan tahmini kabul oranı veya "portal astrolojisi" yayan anonim hesaplar. | **KESİN DIŞLA**; Bölüm 4'te `[DOĞRULANMADI]` diye işaretle. |

### Çapraz Tutarlılık ve Güven Rubriği (`LOW / MEDIUM / HIGH`)
- **Tek bir uç örneğe (`n = 1`) göre asla kural çıkarma.**
- **`LOW`:** Yalnız tekil (`n = 1`) bağlamlı bireysel aday gönderisi veya tek kaynaklı doğrulanmamış iddia (yalnız anekdot).
- **`MEDIUM` / `HIGH`:** Yalnızca **`>= 3` bağımsız, tarihli ve bağlamı tam gönderiyle** desteklendiğinde VEYA **resmî kurum hesabı / isimli, görev unvanı doğrulanabilen kabul görevlisi / birincil üniversite linkiyle** teyit edildiğinde verilir.

### Korunacak Yüksek Değerli İkincil İpuçları
- **Resmî Üniversite Kabul / Burs Ofisi Hesapları:** Son tarih, test zorunluluğu, burs bütçesi veya sınıf profili duyuran doğrulanmış resmî hesaplar (mümkünse `.edu` / birincil sayfa ile teyitli).
- **İsimli ve Doğrulanabilir Kabul Profesyonelleri:** Görev unvanı doğrulanabilen mevcut/eski kabul görevlilerinin veya dekanların uluslararası dosya okuma, müfredat değerlendirme veya need-aware bütçe sınırları hakkındaki tarihli açıklamaları.
- **Net Tarihli Güncel Döngü Sinyalleri:** Tarih, başvuru turu, vatandaşlık ve burs bağlamı açık olan, `>= 3` bağımsız kaynakla veya resmî duyuruyla örtüşen sinyaller.

---

## 5. Standart Çıktı Sözleşmesi (`[X-SİNYAL]`)

Birden fazla ülke/plan iletildiğinde çıktıyı **Ülke / Plan alt başlıklarıyla** kesin olarak ayır; farklı ülkelerin sinyallerini asla tek listede harmanlama.

Çıktıyı mutlaka aşağıdaki **5 numaralı başlıkla** teslim et:

1. **Erişim Durumu (`[FULL]` vs `[ERİŞİM-SINIRLI]`) & Sorgular**
   - En başta `[FULL]` veya `[ERİŞİM-SINIRLI]` etiketini net ver; kullanılan `site:x.com` / `site:twitter.com` sorgularını, tarih filtresini ve login duvarı/kesik özet nedeniyle erişilemeyen alanları açıkla.
2. **Doğrulanabilir Gönderi / Profil Sinyalleri**
   - Yalnız elekten geçenler: **Tarih + Yazar/Rol + Bağlam (vatandaşlık / burs / tur / bölüm) + Güven (`LOW`/`MEDIUM`/`HIGH`) + Yanlılık/Kısıt Etiketi + Kaynak URL**.
3. **Kabul Komitesi / Uzman Açıklamalarından Dolaylı Zorunlu İpuçları**
   - Doğrulanmış kabul ofisleri, isimli kabul görevlileri veya birincil duyurularla örtüşen güncel döngü ipuçları (resmî kurum bağlantıları ile uzman yorumu ayrı belirtilir).
4. **Elenen Pazarlama / Bağlamsız Gürültü Özeti**
   - Ayıklanan ücretli danışmanlık/kurs reklamları, viral survivorship örnekleri, Bölüm 2–3'ten kesin dışlanan `[EKSİK-BAĞLAM]` / `[TARİHSİZ]` / çelişkili zaman çizelgeli gönderiler ile doğrulanmamış söylenti hesapları sayı ve gerekçesiyle özetlenir.
5. **Mantık Çerçevesi & Sınırlılık Hükmü (`[X-SİNYAL]`)**
   - Erişim kısıtları, algoritmik seçilim/survivorship çarpıklığı ve **`[X-SİNYAL]`** çıktısının kesin doğruluk değil yalnızca ihtiyatlı yönlendirici bağlam olduğu hükmü açıkça verilir.
