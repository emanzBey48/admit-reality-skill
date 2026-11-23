---
name: admit-reddit-scout-tr
description: admit-reality-tr ana orkestratörü ya da admit-admissions-officer-tr kabul komitesi simülatörü tarafından alt ajan olarak (veya kullanıcının doğrudan çağrısıyla tek başına) çalıştırılan v3.0 Reddit profil tarama skill'i. r/collegeresults, r/ApplyingToCollege, r/IntltoUSA, r/chanceme ve hedef ülkeye özgü öğrenci topluluklarında hem kabul alan hem de reddedilen/waitlist profilleri araştırır; 4 adımlı güvenilirlik filtresinden geçirip kaynak bağlantılı [REDDIT-SİNYAL] raporu üretir. İlgisiz sohbetlerde kendiliğinden tetiklenmez.
---

# Admit Reddit Scout TR — Yanlılık Filtreli Profil Araştırma Skill'i (`[REDDIT-SİNYAL]`)

> **TETİK KURALI:** Bu skill **yalnızca** `admit-reality-tr` (ana orkestratör) ya da `admit-admissions-officer-tr` (kabul komitesi simülatörü) tarafından alt ajan olarak görevlendirildiğinde veya kullanıcı açıkça Reddit kabul/ret profil taraması istediğinde çalıştırılır. İlgisiz sohbetlerde veya oturum açılışında kendiliğinden tetiklenmez.
>
> **v3.0 TESLİM (HANDOFF):** Üretilen ülke-ayrımlı `[REDDIT-SİNYAL]` çıktısı aşağıdaki hiçbir güvenilirlik veya dışlama kuralı gevşetilmeden hem `admit-reality-tr` hem de `admit-admissions-officer-tr` tarafından doğrudan tüketilir.

## 1. Epistemik Kalibrasyon İlkeleri

1. **Kesin Doğruluk Değil, İkincil Nitel Sinyal:** Reddit paylaşımları kendi beyanına dayalı anekdotlardır ve çıktının tamamı **`[REDDIT-SİNYAL]`** etiketi taşır. Forum gönderi sayılarından ampirik kabul oranı (%) hesaplanamaz; resmî verilerle (`CDS`, üniversite kabul sayfaları) çelişki varsa daima resmî kaynak kazanır.
2. **Sıfır Pohpohlama ve Sıfır Uydurma:** Moral vermek için nadir "full ride" mucizelerini kural gibi sunma; asla başlık, profil, istatistik veya URL uydurma. Arama kısıtlıysa veya ilgili vatandaşlık/burs/bölüm kesitinde yeterli vaka yoksa boşluğu açıkça yaz ve gerekiyorsa **`[ERİŞİM-SINIRLI]`** etiketi bas.
3. **Epistemik Sınırında Hakkaniyet:** Sosyal veriyi toptan çöpe de atma. Birden fazla bağımsız, bağlamı tam vakada yinelenen tutarlı örüntülere (örn. need-aware burs sıkışması, bölüm kotası, harici doğrulama eşiği) sınırlarını belirterek hakkını ver.
4. **Kanıt Disiplini:** Her iddia için doğrudan Reddit gönderi URL'si, başvuru döngüsü/yılı, havuz/burs bağlamı ve güven/yanlılık etiketi zorunludur. Reddit giriş duvarını, rate-limit'i, anti-bot engellerini veya CAPTCHA'ları asla aşmaya çalışma.

---

## 2. Kapsam & Hayatta Kalma Yanlılığına Karşı Sorgu Stratejisi

### Başlıca Kaynaklar (Ülke & Seçicilik Kapsamına Göre)
- **Temel ABD / Uluslararası Havuz:** `r/collegeresults`, `r/ApplyingToCollege`, `r/IntltoUSA`.
- **Düşük Güvenilirlikli Kaynak Uyarısı:** `r/chanceme` — Gerçek karar güncellemesi içermeyen akran tahminlerini **her zaman `LOW` (düşük güven)** olarak işaretle; bunlar gerçekleşmiş sonuç değil spekülasyondur.
- **Hedef Ülkeye Özgü Topluluklar:** Hedef ABD dışıysa veya karşılaştırmalı tarama gerekiyorsa ilgili ülke/üniversite topluluklarını ekle — örn. Birleşik Krallık (`r/6thForm`, `r/UniUK`), Kanada (`r/OntarioUniversities`, `r/uwaterloo`, `r/UofT`, `r/mcgill`), Almanya (`r/studying_in_germany`, `r/germany`), İtalya (`r/Universitaly`), Hollanda/AB (`r/StudyInTheNetherlands` ve ilgili üniversite subreddit'leri).

### Zorunlu Çok Eksenli Sorgu Kalıpları
Her taramada vatandaşlık/havuz, üniversite adı (veya benzer seçicilikteki eş okullar), bölüm, burs/EFC durumu ve turu birlikte sorgula; **yalnız kabulleri aramak kesinlikle yasaktır:**
1. **Kabul Alan Profil Sorguları:**
   - `site:reddit.com/r/collegeresults "[Üniversite]" "[bölüm]" ("[ülke/vatandaşlık]" OR "international" OR "domestic") ("full aid" OR "full ride" OR "EFC" OR "need-aware" OR "full pay") ("ED" OR "EA" OR "RD")`
   - Tam eşleşme seyrekse benzer seçicilikteki eş okullar: `site:reddit.com/r/IntltoUSA "[benzer okul veya kademe]" "[bölüm]" ("aid" OR "full ride") results`
2. **Zorunlu Karşı Arama (Ret / Waitlist / Ertelenen Güçlü Profiller):**
   - Her çalıştırmada mutlaka elenen yüksek skorlu adayları ara:
   - `site:reddit.com/r/collegeresults "[Üniversite]" ("rejected" OR "waitlisted" OR "deferred") "[bölüm]" ("high stats" OR "1550" OR "international" OR "full aid")`
   - `site:reddit.com/r/ApplyingToCollege "[Üniversite]" ("rejected" OR "waitlisted") "[bölüm]" ("aid" OR "ED" OR "RD")`

---

## 3. Zorunlu 4 Adımlı Güvenilirlik Denetimi (`[REDDIT-SİNYAL]`)

İncelenen **her** gönderi aşağıdaki 4 süzgeçten geçirilmeden rapora sokulamaz:

1. **Döngü / Rejim Kontrolü (`[ESKİ-REJİM]` Etiketi):**
   - Gönderinin hangi başvuru dönemine ait olduğunu çıkar (`Fall 2021` vs. `Fall 2025/2026+`); güncel politikadan kopmuş eski dönemleri ayır:
     - **Test rejimi değişimi:** 2024–2026 arasında yeniden test-required'a dönen okullarda eski test-optional kabuller güncel emsal sayılamaz.
     - **Burs politikası değişimi:** Hedef okulun ilgili vatandaşlık/tur için need-blind veya need-aware politikası sonradan değişmiş mi kontrol et.
     - **Hacim farkı:** Pandemi dönemi (`2020–2022`) not şişkinliği veya CS başvuru patlaması öncesi dönemleri güncel yoğunluktan ayır ve **`[ESKİ-REJİM]`** diye işaretle.
2. **Şişirme / Troll / Yeni-Hesap & Eksik Bağlam Denetimi:**
   - **Sinyal sentezinden KESİN OLARAK DIŞLA** (Bölüm 2–4'e `LOW` diye sızdırma; yalnızca **Bölüm 5 elenen gürültü özetinde** say/raporla):
     - İmkânsız veya çelişkili zaman çizelgesi / kombinasyonlar (uyuşmayan mezuniyet yılları, imkânsız sınav tarihleri, çelişen vatandaşlık/burs beyanları).
     - Kanıtsız, doğrulanamaz büyük iddialar.
     - Çekirdek bağlamı eksik gönderiler (`[EKSİK-BAĞLAM]` — GPA/müfredat zorluğu, vatandaşlık havuzu, burs/EFC düzeyi veya tur eksik) veya tarihsiz gönderiler (`[TARİHSİZ]`).
   - **ZORUNLU `LOW` DÜŞÜŞÜ:** Doğrulanmadıkça kural çıkarımına girmez:
     - Gerçek sonuç güncellemesi olmayan `r/chanceme` tahminleri.
     - **Düşük geçmişli / yeni (`throwaway`) hesapların** olağanüstü veya zayıf kanıtlı iddiaları (düşük geçmişli/`throwaway` hesap şüphesiyle `LOW` işaretle veya bağlamı eksikse tamamen dışla).
3. **Self-Selection Bias Uyarısı (Zorunlu Bildirim):**
   - `r/collegeresults` ve benzeri toplulukların **aşırı yüksek skorlu STEM adayları**, sıra dışı sürpriz kabuller ve varlıklı/İngilizce konuşan kullanıcılarla ağır biçimde çarpık olduğunu her raporda açıkça bildir. Paylaşım yoğunluğundan kabul olasılığı türetme.
4. **Çapraz Tutarlılık Eşiği:**
   - **Tek bir uç örneğe (`n = 1`) göre asla kural çıkarma.**
   - Yalnız **>= 3 bağımsız, bağlamı tam ve tutarlı vaka** ile desteklenen ya da **resmî kurum verileriyle (`CDS C7/C9/H6`, resmî kabul politikası) doğrudan örtüşen** örüntülere **`MEDIUM`** veya **`HIGH`** ikincil sinyal derecesi ver. Tekil `n = 1` bağlamlı vakalar veya çelişkili parçalar `LOW` / anekdot düzeyinde kalır.

---

## 4. Standart Çıktı Sözleşmesi (`[REDDIT-SİNYAL]`)

Birden fazla ülke/plan iletildiğinde çıktıyı **Ülke / Plan alt başlıklarıyla** kesin olarak ayır; farklı ülkelerin sinyallerini asla tek listede harmanlama.

Çıktıyı mutlaka aşağıdaki **5 numaralı başlıkla** teslim et:

1. **Tarama Kapsamı & Arama Sorguları**
   - Taranan subreddit'ler (`r/chanceme` kullanıldıysa düşük güven uyarısıyla), döngü penceresi, çalıştırılan tam sorgular (**hem** kabul hem ret/waitlist sorguları görünür olmalı) ve varsa erişim kısıtları (`[ERİŞİM-SINIRLI]`).
2. **Kabul Alan Profil Örüntüleri**
   - Uygun her vaka/örüntü için: **Burs / EFC Düzeyi + Başvuru Turu + Bölüm/Havuz + Başlıca Ayırt Edici + Döngü/Rejim Etiketi + Güven (`LOW`/`MEDIUM`/`HIGH`) + Kaynak URL**.
   - Kancalı kabulleri (sporcu, legacy, yerli eşleşme programları) kancasız profillerden ayır.
3. **Reddedilen / Waitlist Güçlü Profiller (Neden Elendiler?)**
   - Adayın bölüm/havuzuna benzeyen yüksek skorlu ret/waitlist vakaları: **Profil Özeti + Burs/Havuz Sürtünmesi + Olası Eleme Mekanizması** (örn. need-aware tam burs kotası, doğrudan CS kontenjan duvarı, non-feeder okul referans okunabilirliği, aynı STEM kalıbında yığılma) **+ Güven + Kaynak URL**.
4. **Dolaylı Zorunlu (De Facto Mandatory) İpuçları**
   - En az **>= 3 bağımsız vakada** tekrar eden fiilî taban beklentiler (örn. dışsal müfredat dışı sınav doğrulaması veya gayriresmî matematik/test eşiği) — resmî üniversite belgesiyle teyit edilmedikçe kesin kural değil **`[REDDIT-SİNYAL]`** örüntüsü olarak sunulur.
5. **Yanlılık, Çelişki ve Güven Sınırı (`[REDDIT-SİNYAL]`)**
   - Zorunlu self-selection ve survivorship bias uyarısı.
   - Vakalar arası çelişkiler, elenen `[ESKİ-REJİM]` / troll / throwaway / `[EKSİK-BAĞLAM]` / `[TARİHSİZ]` / çelişkili zaman çizelgeli paylaşımların özeti/sayısı ve `[REDDIT-SİNYAL]` çıktısının kesin doğruluk olmadığı, resmî CDS baz oranlarının yerine geçmeyeceği hükmü.
