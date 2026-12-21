-- AIRBNB dataset, Kirayə elanları (həll)
USE code_train;

SELECT *
FROM airbnb_listings
LIMIT 10;

-- 1. Hər bir "neighbourhood_group_cleansed" və "room_type" üçün "price" sütununun cəmini tapın.
SELECT
    neighbourhood_group_cleansed,
    room_type,
    SUM(price) AS cem_qiymet
FROM airbnb_listings
GROUP BY neighbourhood_group_cleansed, room_type
ORDER BY cem_qiymet DESC;

-- 2. Hər bir "property_type" və "room_type" üçün unikal "neighbourhood" dəyərlərinin sayını tapın.
SELECT
    property_type,
    room_type,
    COUNT(DISTINCT neighbourhood) AS qonsuluq_sayi
FROM airbnb_listings
GROUP BY property_type, room_type
ORDER BY qonsuluq_sayi DESC;

-- 3. Hər bir "neighbourhood" və "room_type" üçün "price" sütununun orta qiymətini tapın.
SELECT
    neighbourhood,
    room_type,
    ROUND(AVG(price), 2) AS orta_qiymet
FROM airbnb_listings
GROUP BY neighbourhood, room_type
ORDER BY orta_qiymet DESC;

-- 4. Hər bir "neighbourhood_group_cleansed" və "property_type" üçün "minimum_nights" sütununun maksimum və minimum dəyərlərini tapın.
SELECT
    neighbourhood_group_cleansed,
    property_type,
    MAX(minimum_nights) AS maksimum,
    MIN(minimum_nights) AS minimum
FROM airbnb_listings
GROUP BY neighbourhood_group_cleansed, property_type;

-- 5. Hər bir "host_location" və "host_is_superhost" üçün elanların sayını tapın.
SELECT
    host_location,
    host_is_superhost,
    COUNT(*) AS elan_sayi
FROM airbnb_listings
GROUP BY host_location, host_is_superhost
ORDER BY elan_sayi DESC;

-- 6. Hər bir "neighbourhood_cleansed" və "property_type" üçün elanların sayını və "price" sütununun ortalamasını tapın.
SELECT
    neighbourhood_cleansed,
    property_type,
    COUNT(*) AS elan_sayi,
    ROUND(AVG(price), 2) AS ortalama_qiymet
FROM airbnb_listings
GROUP BY neighbourhood_cleansed, property_type
ORDER BY ortalama_qiymet DESC;

-- 7. Hər bir "room_type" və "neighbourhood_group_cleansed" üçün "price" sütununun maksimum dəyərini tapın.
SELECT
    room_type,
    neighbourhood_group_cleansed,
    MAX(price) AS en_yuksek_qiymet
FROM airbnb_listings
GROUP BY room_type, neighbourhood_group_cleansed
ORDER BY en_yuksek_qiymet DESC;

-- 8. "minimum_nights" dəyəri 2-dən az olan və "room_type" "Private room" olan elanların sayını "property_type"-a görə tapın.
SELECT
    property_type,
    COUNT(*) AS elan_sayi
FROM airbnb_listings
WHERE minimum_nights < 2
  AND room_type = 'Private room'
GROUP BY property_type
ORDER BY elan_sayi DESC;

-- 9. "host_name" və "host_location" sütunlarını birləşdirərək elanların sayını tapın.
SELECT
    CONCAT_WS(' ', host_name, host_location) AS host,
    COUNT(*) AS elan_sayi
FROM airbnb_listings
GROUP BY CONCAT_WS(' ', host_name, host_location)
ORDER BY elan_sayi DESC;

-- 10. "price" sütunu 100-dən çox olan və "neighbourhood_cleansed" "Eixample" olan elanların orta qiymətini "neighbourhood_cleansed", "room_type" görə tapın.
SELECT
    neighbourhood_cleansed,
    room_type,
    ROUND(AVG(price), 2) AS orta_qiymet
FROM airbnb_listings
WHERE price > 100
  AND neighbourhood_cleansed = 'Eixample'
GROUP BY neighbourhood_cleansed, room_type;

-- 11. Hər bir "host_response_time" və "host_response_rate" üçün ev sahiblərinin ("host_name") sayını tapın.
SELECT
    host_response_time,
    host_response_rate,
    COUNT(DISTINCT host_name) AS ev_sahibi_sayi
FROM airbnb_listings
GROUP BY host_response_time, host_response_rate
ORDER BY ev_sahibi_sayi DESC;

-- 12. "host_name" sütununun ilk 3 hərfi və "host_id" ilə elanların sayını tapın.
SELECT
    SUBSTRING(host_name, 1, 3) AS ad_ilk3,
    host_id,
    COUNT(*) AS elan_sayi
FROM airbnb_listings
GROUP BY SUBSTRING(host_name, 1, 3), host_id
ORDER BY elan_sayi DESC;

-- 13. "host_acceptance_rate" 90%-dən yuxarı olan elanların sayını "room_type"+"host_identity_verfied", "Entire home/apt" görə hesablayın.
-- Qeyd: host_acceptance_rate mətndirsə ('95%' kimi), əvvəl % işarəsi silinib rəqəmə çevrilir.
SELECT
    room_type,
    host_identity_verified,
    COUNT(*) AS elan_sayi
FROM airbnb_listings
WHERE CAST(REPLACE(host_acceptance_rate, '%', '') AS DECIMAL(5,2)) > 90
  AND room_type = 'Entire home/apt'
GROUP BY room_type, host_identity_verified;

-- 14. Hər bir "neighbourhood" və "property_type" üçün "price" sütununun maksimum və minimum dəyərlərini tapın.
SELECT
    neighbourhood,
    property_type,
    MAX(price) AS maks_qiymet,
    MIN(price) AS min_qiymet
FROM airbnb_listings
GROUP BY neighbourhood, property_type;

-- 15. "host_name" ilk 2 hərfi "An" ilə başlayan, "room_type" və "host_acceptance_rate" üçün elanların sayını tapın.
SELECT
    room_type,
    host_acceptance_rate,
    COUNT(*) AS elan_sayi
FROM airbnb_listings
WHERE host_name LIKE 'An%'
GROUP BY room_type, host_acceptance_rate
ORDER BY elan_sayi DESC;

-- 16. "neighbourhood_group_cleansed" və "room_type" üçün elanların sayını tapın, nəticəni 10 qeydlə məhdudlaşdırın.
SELECT
    neighbourhood_group_cleansed,
    room_type,
    COUNT(*) AS elan_sayi
FROM airbnb_listings
GROUP BY neighbourhood_group_cleansed, room_type
ORDER BY elan_sayi DESC
LIMIT 10;

-- 17. Hər bir "neighbourhood" və "room_type" üçün elanların sayını tapın və "listings_count" > 5 olan qrupları göstərən şərtlə nəticələri məhdudlaşdırın.
SELECT
    neighbourhood,
    room_type,
    COUNT(*) AS listings_count
FROM airbnb_listings
GROUP BY neighbourhood, room_type
HAVING COUNT(*) > 5
ORDER BY listings_count DESC;

-- 18. "host_location" "Barcelona" ilə başlayan, hər bir "neighbourhood_cleansed" və "host_acceptance_rate" üçün elanların sayını tapın.
SELECT
    neighbourhood_cleansed,
    host_acceptance_rate,
    COUNT(*) AS elan_sayi
FROM airbnb_listings
WHERE host_location LIKE 'Barcelona%'
GROUP BY neighbourhood_cleansed, host_acceptance_rate
ORDER BY elan_sayi DESC;

-- 19. Hər bir "property_type" və "room_type" üçün "price" sütununun ortalamasını tapın və nəticəni 5 qeydlə məhdudlaşdırın.
SELECT
    property_type,
    room_type,
    ROUND(AVG(price), 2) AS orta_qiymet
FROM airbnb_listings
GROUP BY property_type, room_type
ORDER BY orta_qiymet DESC
LIMIT 5;

-- 20. Hər bir "host_has_profile_pic" və "host_identity_verified" üçün elanların sayını tapın.
SELECT
    host_has_profile_pic,
    host_identity_verified,
    COUNT(*) AS elan_sayi
FROM airbnb_listings
GROUP BY host_has_profile_pic, host_identity_verified
ORDER BY elan_sayi DESC;
