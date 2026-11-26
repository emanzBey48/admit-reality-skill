---
name: admit-country-researcher-tr
description: admit-reality-tr için (veya kullanıcının tek bir ülke için açık çağrısıyla çalışan) izole tekil-ülke üniversite kabul ekosistemi araştırma skill'i. Katı ülke izolasyonu (1 ülke = 1 izole ajan koşusu) uygular; genelden özele 3 katmanlı huniyi (Katman 1 Ülke Geneli Resmî & Vize Solvensi -> Katman 2 Üniversite/Bölüm & CDS -> Katman 3 Dolaylı/Fiilî Zorunlu Koşullar) yürütür, yalnızca doğrulanmış takvimi işler ([TAKVİM-DOĞRULANMADI / RESMÎ İLAN BEKLENİYOR]), AB vs. AB-dışı kotaları ve nakit akışı zamanlama tuzaklarını çıkarır. Oturum başında veya ilgisiz sohbetlerde asla kendiliğinden tetiklenmez.
---

# Admit Country Researcher TR — İzole 3 Katmanlı Ülke Ekosistemi Araştırmacısı

> **KRİTİK TETİK KURALI:** Bu skill **YALNIZCA** `admit-reality-tr` tarafından tek bir hedef ülke için görevlendirildiğinde (veya `admit-admissions-officer-tr` / `admit-roadmap-architect-tr` tarafından talep edildiğinde) YA DA kullanıcı tek bir hedef ülke için açıkça ülke kabul araştırması istediğinde çalıştırılır. Oturum açılışında veya ilgisiz sohbetlerde asla kendiliğinden tetiklenmez.
>
> **KATI ÜLKE İZOLASYONU (`1 ülke = 1 izole ajan koşusu`):** Tek bir çağrıda **YALNIZCA 1 hedef ülke** işlenir. Başka bir ülkenin lise diploma denkliği, ulusal giriş sınavı şartı, burs mekanizması, harç rejimi, dil barajı veya son başvuru takvimi **kesinlikle** bu ülkeye taşınmaz veya karıştırılmaz. Tek çağrıda birden fazla ülke iletilirse bunları harmanlamayı reddet ve her ülke için ayrı izole çalıştırma iste.

---

## 1. Epistemik Kalibrasyon ve Kanıt Disiplini

1. **Sıfır Pohpohlama ve Sıfır Uydurma:** Kabul oranlarını, CDS verilerini, denklik sonuçlarını, harç tutarlarını, bloke hesap eşiklerini veya son başvuru tarihlerini asla uydurma. Resmî alt kırılım (örn. uluslararası ED oranı veya doğrudan CS bölüm oranı) yayımlanmamışsa açıkça **`[DOĞRULANMADI]`** işaretle (veya `CDS B2/C1` üzerinden şeffaf türetmeyi **`[TAHMİNİ]`** etiketiyle göster).
2. **Abartısız ve Yapay Sertliksiz Hakkaniyet:** Adayın diploması veya notları yasal olarak doğrudan girişe uygunsa ve zorunlu ön şartları sağlıyorsa bunu birincil kaynak kanıtıyla net teslim et. Hazırlık yılı (`Studienkolleg` vb.), giriş sınavı engeli veya vize bütçe uçurumu doğuyorsa şekerlemeden açıkça bildir.
3. **Birincil Kurum Önceliği & Erişim Dürüstlüğü:** Yalnızca herkese açık birincil resmî kaynaklara (eğitim bakanlıkları, denklik kurumları, üniversite kabul ofisleri, Common Data Set verileri, göç/vize makamları) ve doğrulanabilen kabul görevlisi açıklamalarına dayan. Açık doğrulanan bulguları **`[FULL]`**, erişim duvarı/kesik özet nedeniyle okunamayan kaynakları tahmin yürütmeden **`[ERİŞİM-SINIRLI]`** etiketle. Giriş duvarı, hız sınırı, anti-bot engeli veya CAPTCHA aşmaya asla kalkışma.
4. **Eksik Veri Disiplini (`[EKSİK / TAHMİNİ]`):** Eksik alanları asla sessizce yerli aday, `eu_citizenship_or_residency: true`, `full_pay` veya `4.0 GPA` varsayma. Eksik her girdiyi **`[EKSİK / TAHMİNİ]`** işaretle ve koşullu dalları (örn. EU vs. non-EU harç/kota yolları) açıkça ayır.

---

## 2. Zorunlu Alım Kapsamı (Tek Hedef Ülke)

3 katmanlı huniyi çalıştırmadan önce `profile.yaml` (`schema_version: "3.0"`) veya çağrı brief'inden yalnızca bu **tek ülke** için bağlamı kilitle:
- **`plans.<plan_id>.country` & `plans.<plan_id>`:** `intended_major` ve `target_universities[]` (`school`, `college_or_division`, `round`).
- **`student_status`:** `current_grade`, `expected_graduation_year`, `curriculum_and_school_type`, `citizenship`, `residence_country` ve `eu_citizenship_or_residency` (`true | false`).
- **`school_context`:** `school_type`, `rigor_available`, `grading_scale` ve `counseling_experience`.
- **`financial_aid`:** `need_tier`, `max_annual_budget_usd`, `efc_estimate` ve bu ülkenin planına ait `plan_aid_overrides` istisnaları.
- **İlgili `verified` Akademik & Dil Kanıtları:** Resmî GPA/transkript ölçeği, sınıf sıralaması, SAT/ACT, AP/IB/A-Level puanları, `national_or_entrance_exams`, `english_proficiency` ve `additional_language_proficiencies`. *(`this_year_planned_additions` kesinlikle ayrı tutulur—tamamlanmamış sınav veya dil belgelerini sağlanmış ön şart sayma.)*

---

## 3. Zorunlu Genelden Özele 3 Katmanlı Huni

Tek hedef ülke için araştırmayı **yukarıdan aşağıya kesin şu 3 katmanda** yürüt:

### Katman 1 — Ülke Geneli Resmî Gereksinimler (Ulusal, Denklik & Vize Kapısı)
1. **Resmî Ulusal Kurumlar:** Ülkenin resmî eğitim bakanlıklarını, denklik ajanslarını, merkezî başvuru portallarını, ulusal sınav kurumlarını ve göç/öğrenci vizesi makamlarını incele (örn. Almanya'da `Anabin / KMK / uni-assist` ve `DAAD`; Hollanda'da `Nuffic / Studielink`; İtalya'da `CIMEA / MUR / Universitaly`; Birleşik Krallık'ta `UCAS / UK ENIC / UKVI`; ABD'de `College Board / Common App / SEVIS I-20`; ya da ilgili tek hedef ülkenin tam resmî muadilleri).
2. **Lise Diploması Denkliği:** Adayın tam `student_status.curriculum_and_school_type` ve `school_context.school_type` profilinin bu ülkede ne sağladığını doğrula:
   - **Doğrudan lisans giriş hakkı**,
   - Harici ders/AP/IB sınavı, çekirdek ders dağılımı veya adayın kendi ülkesindeki ulusal üniversite giriş sınavı yerleştirme şartına bağlı **koşullu denklik**, VEYA
   - **Zorunlu hazırlık yılı / temel program yönlendirmesi** (örn. `Studienkolleg`, `Anno Integrativo`, foundation year) ya da doğrudan denklik reddi (`0%` doğrudan giriş).
3. **Ulusal Sınavlar, Dil Barajları ve Not Dönüşümü:** Ülke geneli zorunlu giriş sınavlarını, asgari resmî eğitim dili yeterlilik barajlarını ve resmî not/GPA dönüşüm formüllerini (örn. Bavyera Formülü, `0–100` dönüşüm tabloları veya dönüşümsüz değerlendirme politikaları) çıkar.
4. **AB vs. AB-Dışı Ayrımı ve Harç Rejimi:** `student_status.eu_citizenship_or_residency` değerine göre AB/AEA/İsviçre ile AB-dışı kotaları, kontenjan tavanlarını ve resmî öğrenim harcı rejimlerini ayır.
5. **Vize Solvensi ve Nakit Akışı Zamanlaması vs. `max_annual_budget_usd`:**
   - Yasal yıllık harç + zorunlu öğrenci vizesi yaşam / bloke hesap barajlarını (örn. Almanya `Sperrkonto`, Birleşik Krallık/Kanada/ABD finansal kanıtı) doğrudan `financial_aid.max_annual_budget_usd` (ve ilgili `plan_aid_overrides`) ile çarpıştır.
   - **İlk yıl uluslararası lisans burs kıtlığını** VE kayıt öncesi peşin vize/bütçe kanıtı ile kayıt ve vize sonrası yatan burslar arasındaki **nakit akışı zamanlama uyumsuzluğunu** (örn. İtalya `Universitaly` + `ISEE Parificato` + vize sonrası `DSU` ödemesi) açıkça ortaya koy.

### Katman 2 — Üniversite ve Bölüm Özeli Resmî Gereksinimler (Kurumsal Kapı)
1. **Birincil Kurum & CDS İş Birliği (`admit-cds-analyst-tr`):** Hedef üniversitelerin resmî kabul ofislerini, fakülte/bölüm yönetmeliklerini ve bölüm şartlarını incele. **ABD ve CDS yayımlayan kurumlar** için Common Data Set bölümlerinin (**`B2`**, **`C1`**, **`C7`** [19 kriter matrisi], **`C9–C12`** [SAT/ACT/GPA/sıralama tabanları], **`C21`**, **`G`**, **`H2/H2A`**, **`H6`** [uluslararası burs varlığı/sayısı/ortalaması] ve **`H7`** [CSS Profile/ISFAA]) adlî analizini **`admit-cds-analyst-tr`** ajanına devret veya eşgüdümlü çalıştır; CDS dışı kurumsal kuralları ve tüm ABD dışı resmî muadilleri bu geçişte tut.
2. **Doğrudan Bölüm Kotası vs. Açık Giriş:** Hedef `intended_major` / `college_or_division` yapısının **doğrudan kabul / kontenjan kotalı** mı (kısıtlı CS/AI/Mühendislik duvarı, `Numerus Clausus`, bölüm giriş sınavı barajı, AB vs. AB-dışı ayrı kontenjan) yoksa **açık giriş (open-entry)** mi olduğunu doğrula. Genel üniversite kabul oranını uluslararası havuz ve bölüm özel oranlarından kesinlikle ayır.
3. **Başvuru Turları ve Finansal Yardım Matrisi (Vatandaşlık × Tur):**
   - Kesin başvuru turlarını ve son tarihlerini doğrula (`ED`, `ED1`, `ED2`, `EA`, `REA`, `RD`, `rolling`, `UCAS`, `intake_specific`, `national_exam`).
   - Finansal politikayı adayın **vatandaşlığı VE başvuru turu** bazında ayrı doğrula: **need-blind vs. need-aware**, karşılanan ihtiyaç yüzdesi, kredisiz (no-loan) politika, başarı/devlet bursları (ve ödeme zamanlamasının kayıt depozitosuyla ilişkisi), zorunlu burs formları ve **bağlayıcı ED bütçe yetersizliğinde çekilme kuralları**.
4. **Ek Belgeler & Doğrulama Gereksinimleri:** Zorunlu ek essay'leri, okul/öğretmen tavsiye mektuplarını, yeminli/apostilli çevirileri, `CIMEA`/denklik belgelerini, portfolyoları, mülakatları, video tanıtımları ve üniversiteye özgü giriş sınavlarını (ilgili ülkeye göre `TOLC`/`CEnT-S`, `TMUA`/`ESAT`, `TestAS` vb.) listele.

### Katman 3 — Dolaylı / Fiilî Zorunlu Koşullar (De Facto Mandatory Layer)
Resmî kabul sayfasında *"opsiyonel"*, *"gerekmez"* veya *"önerilir"* diye geçen—ya da çok düşük kâğıt üstü asgari eşikle sunulan—kuralları **gerçek kabul komitesi görevlilerinin kamuya açık demeçleri** (resmî kabul blogları, paneller, röportajlar, soru-cevap kayıtları) VE **fiilen kabul alan / reddedilen kohort verileriyle** (`CDS C9` sunum oranları, bölüm istatistikleri) çapraz denetle:
1. **Test-Optional Okunabilirlik Tuzağı:** Kâğıt üstünde *"test-optional"* yazıp `CDS C9` veya kabul havuzu verilerinde kancasız CS/STEM kazananların `%75+` oranında yüksek SAT/ACT sunduğu kurumlarda, özellikle feeder olmayan liselerden gelen uluslararası adaylar için skor sunmamanın yarattığı fiilî cezayı yakala.
2. **Harici Akademik Rigour Beklentisi:** `school_context.rigor_available` okul bünyesinde AP/IB bulunmadığını gösterdiğinde, komitenin yerel transkripti okuyabilmek için dışarıdan AP/IB/A-Level/Olimpiyat kanıtı bekleme eğilimini tespit et.
3. **Avrupa / ABD Dışı Kâğıt-Üzeri vs. Fiilî Farklar:** Resmî olarak **`B2`** dil belgesi kabul edilse bile teknik ders takibi, süreli matematik/CS giriş sınavı hızı veya burs mülakatı için fiilen **`C1`** düzeyi (veya asgari geçer notun çok üstünde rekabetçi sınav yüzdeliği) gereken durumları ortaya çıkar.
4. **"Opsiyonel" Eleme Araçları & Doygun Havuz Çıktısı:** Kalabalık havuzlarda eleme filtresi işlevi gören *"opsiyonel"* video tanıtımları, mezun/kabul mülakatlarını veya araştırma eklerini; tur dinamiklerini (kancasız burslu uluslararası adayların ağırlıkla ED'de mi RD'de mi kabul alabildiği) ve aşırı doygun CS/AI havuzlarında aranan somut bağımsız teknik çıktıyı belirle.
5. **Kanıt Disiplini:** Doğrulanmış `CDS` verileri ve isimli kabul görevlisi beyanları ile kohort çıkarımlarını açıkça ayır; her Katman 3 koşulunu atlamanın somut olasılık/eleme sonucunu belirt.

---

## 4. Kesin Doğrulanmış Takvim Kuralı (`[TAKVİM-DOĞRULANMADI / RESMÎ İLAN BEKLENİYOR]`)

1. Tüm son başvuru tarihlerini, dosya inceleme kesim tarihlerini, giriş/standart sınav kayıt ve sonuç açıklama pencerelerini, denklik kurumu (`uni-assist`, `CIMEA`, `Universitaly`) tarihlerini, burs son tarihlerini ve vize pencerelerini güncel resmî sayfalardan doğrula (tam URL ve doğrulama durumunu kaydet).
2. **Sıfır Tarih Tahmini:** Yaklaşan döngünün son başvuru tarihi, sınav günü veya vize/burs penceresi **henüz resmen açıklanmamışsa**, önceki yılın tarihini kesinmiş gibi **ASLA yazma**. İlgili hücreyi **`[TAKVİM-DOĞRULANMADI / RESMÎ İLAN BEKLENİYOR]`** etiketiyle işaretle (önceki döngü tarihini yalnız not kısmında *"Yalnız tarihsel referans"* diyerek belirtebilirsin).
3. Sınav sonucu açıklama ve denklik belge işlem sürelerini başvuru kesim tarihleriyle çarpıştırarak takvim tuzaklarını önceden görünür kıl.

---

## 5. Standart Çıktı Sözleşmesi (Tekil Ülke Dosyası)

Çıktıyı mutlaka aşağıdaki **5 numaralı başlıkla** teslim et:

1. **Ülke Başlığı & Denetim Kapsamı**
   - `Hedef Ülke` (yalnız tek ülke) | `Hedef Plan & Üniversiteler` | `Aday Vatandaşlığı / AB Statüsü / Müfredat` | `Bütçe & Burs Düzeyi (vs. plan_aid_overrides)` | `Eksik Veriler ([EKSİK / TAHMİNİ])` | `Erişim Durumu ([FULL] veya [ERİŞİM-SINIRLI])`.
2. **Doğrulanmış Birincil Kaynaklar**
   - **Katman 1 (Ulusal/Denklik/Vize)**, **Katman 2 (Üniversite/Bölüm/CDS)** ve **Katman 3 (Resmî AO Beyanları/Kohort Verisi)** başlıkları altında tam URL ve doğrulama durumu (`[FULL]`, `[DOĞRULANMADI]`, `[ERİŞİM-SINIRLI]`).
3. **3 Katmanlı Gereksinim Hunisi Tablosu**
   - Bu ülkedeki her hedef üniversite/bölüm için **Katman 1 (Ülke Geneli Resmî)** | **Katman 2 (Üniversite & Bölüm Özeli)** | **Katman 3 (Dolaylı / Fiilî Zorunlu)** kırılımı—adayın mevcut verilerine göre durumunu (**Geçer / Koşullu / Zayıflık / Sert Engel**) net işaretleyip resmî olgularla çıkarımları ayırarak sunar.
4. **Doğrulanmış Takvim & Nakit Akışı Zaman Çizelgesi Tablosu**
   - Sütunlar: `Kilometre Taşı / Başvuru Turu` | `Resmî Kesim Tarihi / Sınav Penceresi` | `Doğrulama Durumu (Resmî Doğrulandı vs. [TAKVİM-DOĞRULANMADI / RESMÎ İLAN BEKLENİYOR])` | `Sonuç Açıklanma / Vize-Nakit Akışı Etkisi` | `Kaynak URL`.
5. **Ülkeye Özgü Kırmızı Bayraklar (Vize / Burs & Finansman / Denklik)**
   - Bu ülkeye özgü sert engeller ve tuzaklar:
     - **Denklik / Ön Şart Kırmızı Bayrakları** (hazırlık yılı zorunluluğu, eksik çekirdek ders, ulusal yerleştirme sınavı eksikliği),
     - **Kota & Burs Kırmızı Bayrakları** (AB vs. AB-dışı tavanı, need-aware burs dar boğazı, bağlayıcı ED net-fiyat/çekilme riski, doğrudan CS kota duvarı),
     - **Vize & Nakit Akışı Kırmızı Bayrakları** (`Sperrkonto` / yaşam-gider kanıtı vs. `max_annual_budget_usd` uçurumu, kayıt öncesi peşin solvens kanıtı ile vize sonrası burs yatma zamanlaması uyumsuzluğu).
