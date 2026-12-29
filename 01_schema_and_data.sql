-- Swiss restaurant demand vs revenue: starter database
-- Every row below comes from a public source named in the source column.
-- Add rows as you collect more quarters; never add a number without a source.

CREATE TABLE restaurant_revenue_index (
    period        TEXT PRIMARY KEY,   -- e.g. 2026-Q1
    yoy_change_pct REAL NOT NULL,     -- change vs same quarter last year, percent
    is_provisional INTEGER NOT NULL,  -- 1 = provisional figure
    source        TEXT NOT NULL
);

INSERT INTO restaurant_revenue_index VALUES
 ('2025-Q4', -0.3, 0, 'valindex.ch'),
 ('2026-Q1', -3.7, 0, 'valindex.ch'),
 ('2026-Q2', -4.5, 1, 'valindex.ch');

CREATE TABLE tourism_indicator (
    indicator   TEXT NOT NULL,
    period      TEXT NOT NULL,
    value       REAL NOT NULL,
    unit        TEXT NOT NULL,
    kind        TEXT NOT NULL,        -- actual or forecast
    source      TEXT NOT NULL,
    PRIMARY KEY (indicator, period)
);

INSERT INTO tourism_indicator VALUES
 ('Overnight stays, winter change vs prior winter', '2026-27', 0.9, 'percent', 'forecast', 'kmu.admin.ch, 18 Nov 2026'),
 ('Overnight stays, winter total', '2026-27', 18.9, 'million', 'forecast', 'kmu.admin.ch, 18 Nov 2026'),
 ('Overnight stays, summer change vs prior summer', '2026', -0.8, 'percent', 'actual', 'kmu.admin.ch, 18 Nov 2026'),
 ('Overnight stays from India', '2025', 678447, 'overnights', 'actual', 'stnet.ch'),
 ('Overnight stays from India, budget', '2026', 743549, 'overnights', 'forecast', 'stnet.ch');
