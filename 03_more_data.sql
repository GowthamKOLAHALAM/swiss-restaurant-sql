-- Added 28 Dec 2026. Every row names its source. Check the source before quoting.
CREATE TABLE hotel_overnights (
    period TEXT NOT NULL,
    area TEXT NOT NULL,
    metric TEXT NOT NULL,
    value REAL NOT NULL,
    unit TEXT NOT NULL,
    source TEXT NOT NULL,
    note TEXT
);
INSERT INTO hotel_overnights VALUES
 ('2025','Switzerland','Hotel overnight stays',43930146,'overnights','FSO press release 25 Feb 2026 (via sinoptic.ch)',NULL),
 ('2025','Switzerland','Change vs 2024',2.6,'percent','FSO press release 25 Feb 2026',NULL),
 ('2025','Vaud (canton)','Change vs 2024',5.8,'percent','kmu.admin.ch, 18 Mar 2026','Conflicts with the FSO region figure below'),
 ('2025','Vaud (tourist region)','Change vs 2024',4.7,'percent','admin.ch FSO release 25 Feb 2026 (French)','Region and canton may be defined differently. Do not mix them'),
 ('2025','Vaud (tourist region)','Change vs 2024 in overnights',140000,'overnights','admin.ch FSO release 25 Feb 2026 (French)',NULL),
 ('2024/25 winter','Switzerland','Hotel overnight stays',18.6,'million','admin.ch FSO release 25 Feb 2026',NULL),
 ('2025 summer','Switzerland','Hotel overnight stays',25.2,'million','admin.ch FSO release 25 Feb 2026',NULL),
 ('2025/26 winter','Switzerland','Hotel overnight stays',18.7,'million','kmu.admin.ch, 22 Jul 2026',NULL),
 ('2025/26 winter','Switzerland','Change vs prior winter',1.1,'percent','kmu.admin.ch, 22 Jul 2026',NULL);

CREATE TABLE price_inflation (
    month TEXT PRIMARY KEY,
    yoy_pct REAL NOT NULL,
    series TEXT NOT NULL,
    source TEXT NOT NULL
);
INSERT INTO price_inflation VALUES
 ('2025-10',1.25,'Restaurant and accommodation services, year on year','theglobaleconomy.com'),
 ('2025-11',0.69,'Restaurant and accommodation services, year on year','theglobaleconomy.com'),
 ('2025-12',1.10,'Restaurant and accommodation services, year on year','theglobaleconomy.com'),
 ('2026-01',-0.43,'Restaurant and accommodation services, year on year','theglobaleconomy.com'),
 ('2026-02',0.86,'Restaurant and accommodation services, year on year','theglobaleconomy.com'),
 ('2026-03',0.22,'Restaurant and accommodation services, year on year','theglobaleconomy.com'),
 ('2026-04',0.26,'Restaurant and accommodation services, year on year','theglobaleconomy.com');
