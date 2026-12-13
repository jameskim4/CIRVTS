USE cirvts_db;

CREATE VIEW high_risk_assets AS
SELECT
    a.hostname,
    a.asset_type,
    v.cve_id,
    v.title AS vulnerability_title,
    v.severity,
    v.cvss_score,
    av.patch_status,
    av.sla_due_date,
    CONCAT(e.first_name, ' ', e.last_name) AS assigned_admin
FROM assets a
JOIN asset_vulnerabilities av
    ON a.asset_id = av.asset_id
JOIN vulnerabilities v
    ON av.vuln_id = v.vuln_id
JOIN employees e
    ON av.assigned_admin_id = e.employee_id
WHERE v.severity IN ('High', 'Critical')
    AND av.patch_status IN ('Unpatched', 'In Progress');


CREATE VIEW unresolved_incidents AS
SELECT
    i.incident_id,
    i.title AS incident_title,
    i.incident_type,
    i.severity,
    i.status,
    i.detected_at,
    CONCAT(e.first_name, ' ', e.last_name) AS analyst_name
FROM incidents i
JOIN employees e
    ON i.analyst_id = e.employee_id
WHERE i.status IN ('Open', 'Investigating', 'Contained');


SELECT * FROM high_risk_assets;

SELECT * FROM unresolved_incidents;