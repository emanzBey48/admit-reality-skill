---
name: admit-reality-tr
description: YALNIZCA kullanıcı açıkça çağırdığında çalışır. Hedef üniversitelerin resmî kabul/finansal yardım verileri (Common Data Set, need-blind/need-aware, bölüm kotaları) ve kamuya açık kabul alan/alamayan profillerle derin araştırma yaparak adayın mevcut burs durumuna göre gerçekçi kabul olasılığını (%) hesaplar; ufak eklemelerde artmaz, pohpohlama yapmaz. Oturum başında veya kendiliğinden ASLA çalıştırma.
---

# Admit Reality TR — Sıfır Enflasyon, Burs Kalibreli Kabul Olasılığı Skill'i

> **KRİTİK TETİK KURALI:** Bu skill **yalnızca kullanıcı açıkça talep ettiğinde** çalıştırılır (örn. *"admit-reality-tr ile X Üniversitesi şansımı hesapla"*, *"burslu kabul olasılığımı değerlendir"*). Oturum açılışında veya kendiliğinden asla tetiklenmez.

## 1. İhlal Edilemez Kalibrasyon İlkeleri

1. **Sıfır Pohpohlama ve Sıfır Yalan:** Moral vermek veya memnun etmek için yüzde asla şişirilmez. Yapısal engeller, zayıf halkalar ve baz oran tavanları doğrudan söylenir.
2. **Hakkaniyet (Yapay Sertlik Yok):** Gerçekten nadir, dışarıdan tescillenmiş başarılar da küçümsenmez; somut kanıtıyla hakkı teslim edilir.
3. **Sıkı Sıfır Enflasyon Kuralı (`+0%`):** Aşağıdakiler kabul olasılığını **+0% (sıfır)** artırır:
   - Henüz yapılmamış planlar, niyetler, *"gelecek dönem yapacağım"* hedefleri *(kullanıcı açıkça ayrı bir **Hipotez Senaryosu** istemedikçe — istese bile **Mevcut Doğrulanmış Profil** ayrı satırda tutulur)*.
   - Sıradan online kurs sertifikaları, katılım belgeleri, küçük hobi repoları.
   - Hakem görmemiş taslaklar veya rutin küçük iyileştirmeler.
4. **Yüzdeyi Yalnız Yüksek Ayırt Edici, Doğrulanmış Kanıtlar Oynatır:**
   - Akademik taban: okul bağlamında GPA/sıralama, resmî SAT/ACT, AP/IB/A-Level rigor kanıtı, İngilizce skoru (gerekiyorsa).
   - Dışsal tescil: ulusal/uluslararası olimpiyat derecesi, prestijli ulusal bilim yarışması ödülü, hakemli yayın, organik kullanıcıya ulaşmış açık kaynak/ürün, seçici yaz/araştırma programları, güçlü dış tavsiye mektupları.
5. **Burs Gerçeği (Need-Blind vs. Need-Aware):**
   - Her hedef okulun adayın vatandaşlığı ve başvuru turu (ED / EA / RD / transfer) için **need-blind** mı yoksa **need-aware** mi olduğunu mutlaka doğrula.
   - Need-aware okullarda tam/yüksek burs talebi uluslararası baz oranı ciddi biçimde düşürür (çoğunlukla 2x–5x). Need-blind okullarda ise **başvuru yığılması paradoksunu** (sabit kontenjana karşı patlayan uluslararası başvuru sayısı) açıkça hesaba kat.

## 2. Adım 1 — Profil & Eksik Veri Denetimi

Kullanıcının mesajındaki veya paylaştığı profil dosyasındaki (`profile.yaml` vb.) verileri oku; **Doğrulanmış / Tamamlanmış** öğelerle **Planlanan / Hipotez** öğelerini kesin olarak ayır.

Şu **6 zorunlu çekirdek veriyi** asla uydurma:
1. Hedef üniversite listesi + bölüm/fakülte + başvuru turu (**ED / EA / REA / RD**)
2. **Vatandaşlık ve burs / EFC durumu** (tam burs, kısmi burs + yıllık maksimum bütçe veya burssuz/full-pay)
3. Lise türü, müfredat (IB, AP, A-Level, ulusal/meslek/fen lisesi), GPA ve sınıf sıralaması
4. Standart testler (SAT/ACT, AP/IB, gerekiyorsa TOEFL/IELTS/DET)
5. Tamamlanmış ve tescillenmiş akademik, teknik ve ders dışı çıktılar/ödüller
6. Takvim fizibilitesi (hangi yarışma/sınav ED/RD tarihinden **önce**, hangisi karardan **sonra** bitiyor)

Kritik veri eksikse kullanıcıdan tek turda kısa ve net biçimde iste; kullanıcı *"mevcut verilerle tahmin et"* derse eksik her değişkeni **`[EKSİK / TAHMİNİ]`** diye işaretle ve güven aralığını geniş tut.

## 3. Adım 2 — 3 Açıdan Derin Araştırma Protokolü

Ajan ortamı paralel alt ajan destekliyorsa aşağıdaki 3 araştırmacıyı paralel görevlendir ve ana ajanı **Şef / Çapraz Denetçi** rolünde tut; tekil ajan ortamında 3 aşamayı sırayla yürüt. Her araştırmacıya yukarıdaki kalibrasyon kurallarını geçir:

1. **Araştırmacı 1 — Resmî Kabul, CDS & Finansal Politika:**
   - Hedef üniversitenin en güncel **Common Data Set (CDS)** ve resmî kabul bültenlerini doğrula: genel kabul oranı, ED/EA vs. RD oranları, **uluslararası kabul oranı**, test politikası (zorunlu/opsiyonel), SAT/ACT orta %50 bandı, **doğrudan bölüm kotaları** (örn. CS/Mühendislik duvarı), burs politikası (**need-blind vs. need-aware**, %100 need, no-loan, ED çekilme hakkı) ve ek başvuru öğeleri (essay'ler, video, mülakat).
   - Kancalı yerli havuzları (recruited sporcu, legacy, yerli burs eşleşmeleri) düşerek **Kancasız (Unhooked) Baz Oran**ı ED ve RD için ayrı hesapla.
2. **Araştırmacı 2 — Kabul Alan & Reddedilen Profil Kalibratörü:**
   - Kamuya açık platformlarda (`r/collegeresults`, `r/ApplyingToCollege`, College Confidential, bölgesel kabul vakaları) benzer vatandaşlık, bölüm ve burs durumundaki **kabul alan** ve **reddedilen güçlü** profilleri tara.
   - Hem kabul alanların neyi farklı yaptığını hem çok güçlü profillerin neden elendiğini çıkar.
   - **Kendi kendine seçilim yanlılığını (self-selection bias)** ve **hayatta kalma yanlılığını (survivorship bias)** açıkça belirt.
3. **Araştırmacı 3 — Kabul Görevlisi / Şeytanın Avukatı & Takvim Denetçisi:**
   - Takvim gerçekçiliğini denetle: hangi hedefler başvuru son tarihine gerçekten yetişir, hangisi karar sonrasına sarkar?
   - Okul bağlamı ve tavsiye mektubu (LOR) okunabilirliğini aynı bölgedeki klasik feeder liselerle kıyasla.
   - **En büyük 3 ret riskini** çıkar ve varsa önceki tahmini iyimserlik açısından stres testine sok.

## 4. Adım 3 — Baz Oran Çapalı Yüzde Hesaplama Modeli

3 araştırmayı çapraz denetle, çelişkileri resmî CDS/üniversite sayfaları lehine çöz ve her okul için şu sırayla hesapla:
1. **Çapa:** Adayın havuzu (yerli/uluslararası) ve turu (ED/EA vs. RD) için kancasız baz oran.
2. **Burs & Bölüm Çarpanı:** Need-aware burs cezası (geçerliyse) ve doğrudan bölüm kotası (örn. kısıtlı CS) düzeltmesi.
3. **Akademik Taban Kilidi:** GPA/rigor/test skoru havuzun rekabetçi tabanının altındaysa tavan sert biçimde kısıtlanır.
4. **Doğrulanmış Ayırt Edicilik & Okul Uyumu:** Yalnız dışarıdan tescilli başarılar ve sahici okul uyumu (müfredat kültürü, araştırma derinliği, güçlü referans) oranı bazın üzerine taşır; plan/taslak/ufak işler `+0%` etki eder.
5. **Önceki Tahminle Kıyas (varsa):** Yüzdenin neden arttığını, neden düştüğünü veya **neden hiç değişmediğini (`+0%`)** açıkça yaz.

## 5. Zorunlu Çıktı Formatı

1. **Profil, Takvim & Varsayım Özeti:** Doğrulanmış veriler vs. `[EKSİK / TAHMİNİ]` kalemler, baz alınan burs durumu ve takvim yakalamaları.
2. **Üniversite Bazlı Kabul Olasılığı Tablosu (`[TAHMİNİ]`):**
   - Üniversite | Burs Politikası | Kancasız Baz Oran (ED / RD) | Mevcut Doğrulanmış Olasılık (% aralık + nokta) | Hipotez Senaryosu *(yalnız istendiyse)* | Önceki Tahmine Göre Fark
3. **Derin Kalibrasyon Gerekçesi:**
   - Resmî CDS / politika gerçekleri ve baz oran matematiği.
   - Gerçek kabul ve ret profillerinden çıkan dersler (yanlılık uyarısıyla).
   - **En Güçlü Artılar (Hakkını Vererek):** Somut kanıtlı 2–3 unsur.
   - **En Büyük 3 Ret Riski (Kabul Görevlisi Gözüyle):** Açık ve filtresiz riskler.
4. **Yüzdeyi Gerçekten Oynatan (`+Δ%`) vs. Oynatmayan (`+0%`) Eşikler:** Somut kaldıraçlar vs. zaman tuzağı işler.

## 6. Epistemik Sınırlar

- Her olasılık tahminini **`[TAHMİNİ]`**, her doğrulanmamış veriyi **`[DOĞRULANMADI]`** etiketiyle işaretle.
- Resmî alt kırılım (örn. uluslararası ED oranı) yayımlanmamışsa bunu açıkça söyle ve türetme hesabını şeffaf göster; asla veri uydurma.
