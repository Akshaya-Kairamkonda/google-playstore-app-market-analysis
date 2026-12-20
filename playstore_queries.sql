USE playstore;

SELECT Category, COUNT(*) AS total_apps
FROM apps
GROUP BY Category
ORDER BY total_apps DESC
LIMIT 10;

SELECT Category, SUM(Installs) AS total_installs
FROM apps
GROUP BY Category
ORDER BY total_installs DESC
LIMIT 10;

SELECT Category,
       COUNT(*) AS apps,
       ROUND(AVG(Rating), 2) AS avg_rating,
       ROUND(SUM(Installs) / COUNT(*)) AS installs_per_app
FROM apps
GROUP BY Category
HAVING COUNT(*) >= 100
ORDER BY installs_per_app DESC
LIMIT 10;

SELECT Type,
       COUNT(*) AS apps,
       ROUND(AVG(Rating), 2) AS avg_rating,
       ROUND(AVG(Installs)) AS avg_installs
FROM apps
WHERE Type IS NOT NULL
GROUP BY Type;