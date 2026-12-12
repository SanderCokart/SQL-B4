-- B4 normalization exercises: verification queries over schema.sql.

-- Oefening 1: pets with owner and type
SELECT
    h.huisdier_id,
    h.huisdier_naam,
    d.type,
    h.leeftijd,
    k.klant_naam
FROM o1_huisdieren AS h
INNER JOIN o1_klanten AS k ON k.klantnr = h.klantnr
INNER JOIN o1_dieren AS d ON d.type_nr = h.type_nr
ORDER BY h.huisdier_id;

-- Oefening 1: all visits with procedure names
SELECT
    h.huisdier_naam,
    a.bezoek_datum,
    p.procedure_naam
FROM o1_afspraken AS a
INNER JOIN o1_huisdieren AS h ON h.huisdier_id = a.huisdier_id
INNER JOIN o1_procedures AS p ON p.procedure_id = a.procedure_id
ORDER BY a.huisdier_id, a.bezoek_datum;

-- Oefening 1: visits per customer
SELECT
    k.klant_naam,
    COUNT(*) AS aantal_bezoeken
FROM o1_afspraken AS a
INNER JOIN o1_huisdieren AS h ON h.huisdier_id = a.huisdier_id
INNER JOIN o1_klanten AS k ON k.klantnr = h.klantnr
GROUP BY k.klantnr, k.klant_naam
ORDER BY k.klantnr;

-- Oefening 2: invoice lines with invoice header, split by pet
SELECT
    r.rekening_id,
    r.datum,
    o.procedure,
    h.huisdier_naam,
    o.prijs
FROM o2_order_regel AS o
INNER JOIN o2_rekening AS r ON r.rekening_id = o.rekening_id
INNER JOIN o2_huisdier AS h ON h.huisdier_id = o.huisdier_id
ORDER BY o.id;

-- Oefening 2: invoice total and pets per customer
SELECT
    r.rekening_id,
    SUM(o.prijs) AS totaal
FROM o2_rekening AS r
INNER JOIN o2_order_regel AS o ON o.rekening_id = r.rekening_id
GROUP BY r.rekening_id;

SELECT
    k.naam,
    h.huisdier_naam
FROM o2_huisdier_klant AS hk
INNER JOIN o2_klant AS k ON k.id = hk.klant_id
INNER JOIN o2_huisdier AS h ON h.huisdier_id = hk.huisdier_id
ORDER BY h.huisdier_id;

-- Eindopdracht (3NV design, no seed data): purchases per customer/artist.
-- Returns zero rows until data exists; joins must still resolve.
SELECT
    k.naam,
    ka.kunstenaar_naam,
    COUNT(*) AS aankopen
FROM eind_aankopen_kunst AS a
INNER JOIN eind_klant AS k ON k.id = a.klant_id
INNER JOIN eind_kunstenaar AS ka ON ka.id = a.kunstenaar_id
GROUP BY k.naam, ka.kunstenaar_naam;
