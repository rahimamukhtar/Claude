# Excel tapşırıqları: iş qaydaları

Bu repo Rahima M.-in "Excel for Business" kursu üzrə tapşırıqlarıdır. Hər yeni Excel tapşırığında aşağıdakı qaydalara əməl et.

## İş rejimi

- İstifadəçi tapşırığı verib dərsə fokuslanır, iş zamanı cavab verə bilmir. Tapşırığı əvvəldən sona müstəqil həll et, sual verib gözləmə.
- İki mənalı yerdə ən əsaslı variantı seç, işi davam etdir, seçimi yekun hesabatda qısaca qeyd et.
- Fayl hazır olanda: commit et, push et, istifadəçiyə göndər, qısa hesabat yaz (nə edildi, hansı qərarlar verildi, nə yoxlandı, nə yoxlanmadı).

## Metodlar haradan seçilir

- Dərsdə keçilən funksiya və alətlər `excel-imtahan/Excel_Imtahan_Beledcisi.html` bələdçisindədir (8 dərs). Metodu oradan seç.
- Orijinal slaydlar (Day 4, 7, 8) və keçmiş işlər `excel-imtahan/materiallar/` qovluğundadır. Bələdçidə qeyri-müəyyən qalan bir şey olarsa, slayda bax.
- Bələdçidə olmayan funksiya lazım olsa, istifadəçiyə ayrıca de.

## Nümunə iş: Telecom Dichotomy (müəllim 99 bal verib)

Fayl: `excel-imtahan/materiallar/Telecom_Dichotomy_Rahima_M._20262511.xlsx`. Quruluşu belədir:

- **Cədvəllər:** COUNTIFS/SUMIFS, `$` ilə sabitlənmiş ünvanlar, adlandırılmış diapazonlar (`rTarif`, `rRegion`); Cəmi sətri və sütunu; lazım olanda pay sətri; Color Scale cəmlər xaric.
- **Hər tapşırıqdan sonra "Şərh":** rəqəm + faiz + müqayisə. Cədvəldə birbaşa görünməyəni deyir: liderin regiondan regiona dəyişməsi, ən böyük/ən kiçik xana, ümumi səviyyədən kənaraçıxma (faiz bəndi ilə).
- **Sonra "Nəticə:" abzası:** tapşırığın qərar üçün nə demək olduğunu yazır və digər tapşırıqlarla əlaqələndirir ("Tapşırıq 8-də görünür ki...").
- **Faylın sonunda "Yekun: əsas nəticələr və təkliflər":** nömrələnmiş təkliflər, hər birinin gözlənilən effekti (₼/ay, ₼/il), ssenari (məs. qiymət ssenarisi), izlənmə göstəriciləri və datanın məhdudiyyəti.

## Müəllimin rəyi (Tabriz Gasimov, 1 dekabr 2026)

1. **Datadan kənar qəti nəticə çıxarma.** Telecom T1-də "abunəçi sayı pilot regionu üçün meyar ola bilməz" yazılmışdı. Müəllimin iradı: regionların tam potensialını bilmirik; tətbiq yeni müştəri də gətirə bilər, sadəcə bu məlumat datada yoxdur. Ona görə "mövcud data əsasında belə görünür, amma X datada olmadığı üçün bunu qəti demək olmaz" kimi yaz. Datada olmayan amili (bazar potensialı, yeni müştəri, rəqiblər) məhdudiyyət kimi qeyd et.
2. **Oxunaqlılıq.** Analizin dərinliyi bəyənilib ("əsl analitik yanaşma"). Amma:
   - Bütün qeydləri, yoxlamaları və ara hesablamaları başqa yerdə et. Summary-də yalnız nəticəni yaz.
   - Əlavə cədvəl yaratma. Yalnız nəticə üçün həqiqətən vacibdirsə qoy.
   - "Data yoxlaması" və köməkçi cədvəlləri Summary-də saxlama. Lazımdırsa ayrıca vərəqə, ya da heç yerə yazma.

## Şərh yazma qaydaları

- Analitik dərinlik Telecom səviyyəsində olsun. Mətn qısa və oxunaqlı qalsın: Şərh + bir "Nəticə:" abzası.
- İngilis terminlərini tərcümə etmə: Box Plot, Median, IQR, Q1-Q3, Slicer, Timeline, PivotTable və s. olduğu kimi yazılır.
- Uzun tire (–, —) və riyazi mənfi işarəsi (−) işlətmə. Yalnız adi defis (-) yaz: "21-75", "-34%".
- Rəqəm formatı: minlik boşluqla, onluq vergüllə ("9 999", "24,4%", "50,33 ₼"). Pul vahidi ₼.

## Fayl adı

`<Case adı> (Rahima M.) <İlGünAy>.xlsx`. Məsələn, 1 dekabr 2026 = `20260112`. Ad, soyad və tarixi uydurma.

## Texniki dərslər (Amazon Book Suggestion işindən)

- PivotTable, Slicer, Timeline və chartEx (Box & Whisker, Histogram) XML-ini əllə yazma. Sxem yoxlamasından keçsə də, Excel faylı "repair" edib bu hissələri sildi.
- Pivot cache-də mətnlər böyük/kiçik hərfə həssas olmadan müqayisə olunur, `ı`/`i`/`I`/`İ` eyni sayılır ("Sadıq" = "Sadiq"). Dublikatlar pivotu korlayır.
- İşlək üsullar:
  - adi formula, cədvəl və qrafiklər üçün openpyxl;
  - PivotTable üçün LibreOffice-in pivot ixracı (dublikatlar birləşdirilməklə).
- Box & Whisker lazımdırsa, Telecom faylındakı Excel-in öz chartEx quruluşunu nümunə götür: `_xlchart.v1.N` gizli adları, `cx1`, `style`/`colors` hissələri ilə.
- Excel burada yoxdur. Faylı istifadəçiyə verməzdən əvvəl hansı hissələrin Excel-də sınanmadığını açıq de.
