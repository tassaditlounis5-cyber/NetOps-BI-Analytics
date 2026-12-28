USE BI_Supervision_Incidents_Reseau_OLTP;
GO

-- Actualisation des dates et états des incidents simulés.
-- Instantané des 65 incidents de la base OLTP actuelle.
-- À exécuter après alimentation_OLTP.py et avant les packages ETL.

UPDATE dbo.INCIDENT SET date_detection = '2026-01-05T00:00:00', etat = N'Résolu', date_cloture = '2026-05-15T01:24:14' WHERE code_incident = 'INC-001';
UPDATE dbo.INCIDENT SET date_detection = '2026-01-09T00:00:00', etat = N'Résolu', date_cloture = '2026-05-19T10:24:58' WHERE code_incident = 'INC-002';
UPDATE dbo.INCIDENT SET date_detection = '2026-01-13T00:00:00', etat = N'Résolu', date_cloture = '2026-05-23T05:14:26' WHERE code_incident = 'INC-003';
UPDATE dbo.INCIDENT SET date_detection = '2026-01-17T00:00:00', etat = N'En cours', date_cloture = NULL WHERE code_incident = 'INC-004';
UPDATE dbo.INCIDENT SET date_detection = '2026-01-21T00:00:00', etat = N'Résolu', date_cloture = '2026-05-31T16:50:26' WHERE code_incident = 'INC-005';
UPDATE dbo.INCIDENT SET date_detection = '2026-01-25T00:00:00', etat = N'En cours', date_cloture = NULL WHERE code_incident = 'INC-006';
UPDATE dbo.INCIDENT SET date_detection = '2026-01-29T00:00:00', etat = N'Résolu', date_cloture = '2026-06-08T13:28:01' WHERE code_incident = 'INC-007';
UPDATE dbo.INCIDENT SET date_detection = '2026-02-14T00:00:00', etat = N'Résolu', date_cloture = '2026-06-12T03:30:21' WHERE code_incident = 'INC-008';
UPDATE dbo.INCIDENT SET date_detection = '2026-02-06T00:00:00', etat = N'En cours', date_cloture = NULL WHERE code_incident = 'INC-009';
UPDATE dbo.INCIDENT SET date_detection = '2026-01-01T00:00:00', etat = N'Résolu', date_cloture = '2026-02-10T16:30:01' WHERE code_incident = 'INC-010';
UPDATE dbo.INCIDENT SET date_detection = '2026-01-05T00:00:00', etat = N'Résolu', date_cloture = '2026-04-03T21:48:07' WHERE code_incident = 'INC-011';
UPDATE dbo.INCIDENT SET date_detection = '2026-01-09T00:00:00', etat = N'Résolu', date_cloture = '2026-02-18T18:08:30' WHERE code_incident = 'INC-012';
UPDATE dbo.INCIDENT SET date_detection = '2026-01-13T00:00:00', etat = N'En cours', date_cloture = NULL WHERE code_incident = 'INC-013';
UPDATE dbo.INCIDENT SET date_detection = '2026-01-17T00:00:00', etat = N'Résolu', date_cloture = '2026-02-26T22:10:22' WHERE code_incident = 'INC-014';
UPDATE dbo.INCIDENT SET date_detection = '2026-03-02T00:00:00', etat = N'Résolu', date_cloture = '2026-03-02T00:41:51' WHERE code_incident = 'INC-015';
UPDATE dbo.INCIDENT SET date_detection = '2026-01-25T00:00:00', etat = N'Résolu', date_cloture = '2026-03-06T18:43:02' WHERE code_incident = 'INC-016';
UPDATE dbo.INCIDENT SET date_detection = '2026-01-29T00:00:00', etat = N'Résolu', date_cloture = '2026-03-10T15:44:35' WHERE code_incident = 'INC-017';
UPDATE dbo.INCIDENT SET date_detection = '2026-02-02T00:00:00', etat = N'Résolu', date_cloture = '2026-03-14T20:59:39' WHERE code_incident = 'INC-018';
UPDATE dbo.INCIDENT SET date_detection = '2026-02-06T00:00:00', etat = N'Résolu', date_cloture = '2026-03-18T13:33:28' WHERE code_incident = 'INC-019';
UPDATE dbo.INCIDENT SET date_detection = '2026-03-22T00:00:00', etat = N'Résolu', date_cloture = '2026-03-22T22:44:16' WHERE code_incident = 'INC-020';
UPDATE dbo.INCIDENT SET date_detection = '2026-03-26T00:00:00', etat = N'Résolu', date_cloture = '2026-03-26T19:54:55' WHERE code_incident = 'INC-021';
UPDATE dbo.INCIDENT SET date_detection = '2026-03-30T00:00:00', etat = N'Résolu', date_cloture = '2026-03-30T15:48:15' WHERE code_incident = 'INC-022';
UPDATE dbo.INCIDENT SET date_detection = '2026-04-03T00:00:00', etat = N'Résolu', date_cloture = '2026-04-03T14:20:34' WHERE code_incident = 'INC-023';
UPDATE dbo.INCIDENT SET date_detection = '2026-04-07T00:00:00', etat = N'Résolu', date_cloture = '2026-04-07T06:24:54' WHERE code_incident = 'INC-024';
UPDATE dbo.INCIDENT SET date_detection = '2026-04-11T00:00:00', etat = N'Résolu', date_cloture = '2026-04-11T02:06:06' WHERE code_incident = 'INC-025';
UPDATE dbo.INCIDENT SET date_detection = '2026-04-15T00:00:00', etat = N'Résolu', date_cloture = '2026-04-15T03:54:25' WHERE code_incident = 'INC-026';
UPDATE dbo.INCIDENT SET date_detection = '2026-04-19T00:00:00', etat = N'Résolu', date_cloture = '2026-04-19T04:32:06' WHERE code_incident = 'INC-027';
UPDATE dbo.INCIDENT SET date_detection = '2026-04-23T00:00:00', etat = N'Résolu', date_cloture = '2026-04-23T13:41:05' WHERE code_incident = 'INC-028';
UPDATE dbo.INCIDENT SET date_detection = '2026-04-27T00:00:00', etat = N'Résolu', date_cloture = '2026-04-27T05:35:16' WHERE code_incident = 'INC-029';
UPDATE dbo.INCIDENT SET date_detection = '2026-05-01T00:00:00', etat = N'En cours', date_cloture = NULL WHERE code_incident = 'INC-030';
UPDATE dbo.INCIDENT SET date_detection = '2026-05-05T00:00:00', etat = N'Résolu', date_cloture = '2026-05-05T03:29:10' WHERE code_incident = 'INC-031';
UPDATE dbo.INCIDENT SET date_detection = '2026-05-09T00:00:00', etat = N'Résolu', date_cloture = '2026-05-09T05:50:53' WHERE code_incident = 'INC-032';
UPDATE dbo.INCIDENT SET date_detection = '2026-05-13T00:00:00', etat = N'Résolu', date_cloture = '2026-05-13T18:39:26' WHERE code_incident = 'INC-033';
UPDATE dbo.INCIDENT SET date_detection = '2026-05-17T00:00:00', etat = N'Résolu', date_cloture = '2026-05-17T18:03:29' WHERE code_incident = 'INC-034';
UPDATE dbo.INCIDENT SET date_detection = '2026-05-21T00:00:00', etat = N'En cours', date_cloture = NULL WHERE code_incident = 'INC-035';
UPDATE dbo.INCIDENT SET date_detection = '2026-05-25T00:00:00', etat = N'Résolu', date_cloture = '2026-05-25T04:41:10' WHERE code_incident = 'INC-036';
UPDATE dbo.INCIDENT SET date_detection = '2026-05-29T00:00:00', etat = N'En cours', date_cloture = NULL WHERE code_incident = 'INC-037';
UPDATE dbo.INCIDENT SET date_detection = '2026-06-02T00:00:00', etat = N'Résolu', date_cloture = '2026-06-02T14:05:06' WHERE code_incident = 'INC-038';
UPDATE dbo.INCIDENT SET date_detection = '2026-06-06T00:00:00', etat = N'Résolu', date_cloture = '2026-06-06T21:44:39' WHERE code_incident = 'INC-039';
UPDATE dbo.INCIDENT SET date_detection = '2026-01-03T10:00:00', etat = N'Ouvert', date_cloture = NULL WHERE code_incident = 'INC-040';
UPDATE dbo.INCIDENT SET date_detection = '2026-06-14T00:00:00', etat = N'En cours', date_cloture = NULL WHERE code_incident = 'INC-041';
UPDATE dbo.INCIDENT SET date_detection = '2026-06-18T00:00:00', etat = N'Résolu', date_cloture = '2026-06-18T18:26:52' WHERE code_incident = 'INC-042';
UPDATE dbo.INCIDENT SET date_detection = '2026-03-15T03:00:00', etat = N'Ouvert', date_cloture = NULL WHERE code_incident = 'INC-043';
UPDATE dbo.INCIDENT SET date_detection = '2026-01-07T00:00:00', etat = N'Résolu', date_cloture = '2026-01-07T09:54:04' WHERE code_incident = 'INC-044';
UPDATE dbo.INCIDENT SET date_detection = '2026-01-11T00:00:00', etat = N'Résolu', date_cloture = '2026-01-11T20:56:28' WHERE code_incident = 'INC-045';
UPDATE dbo.INCIDENT SET date_detection = '2026-01-15T00:00:00', etat = N'Résolu', date_cloture = '2026-01-15T06:37:15' WHERE code_incident = 'INC-046';
UPDATE dbo.INCIDENT SET date_detection = '2026-01-19T00:00:00', etat = N'Résolu', date_cloture = '2026-01-19T13:43:25' WHERE code_incident = 'INC-047';
UPDATE dbo.INCIDENT SET date_detection = '2026-01-23T00:00:00', etat = N'Résolu', date_cloture = '2026-01-23T02:18:48' WHERE code_incident = 'INC-048';
UPDATE dbo.INCIDENT SET date_detection = '2026-01-27T00:00:00', etat = N'Résolu', date_cloture = '2026-01-27T01:46:53' WHERE code_incident = 'INC-049';
UPDATE dbo.INCIDENT SET date_detection = '2026-01-31T00:00:00', etat = N'Résolu', date_cloture = '2026-01-31T21:05:26' WHERE code_incident = 'INC-050';
UPDATE dbo.INCIDENT SET date_detection = '2026-02-04T00:00:00', etat = N'En cours', date_cloture = NULL WHERE code_incident = 'INC-051';
UPDATE dbo.INCIDENT SET date_detection = '2026-05-19T00:00:00', etat = N'Résolu', date_cloture = '2026-05-19T02:13:44' WHERE code_incident = 'INC-052';
UPDATE dbo.INCIDENT SET date_detection = '2026-02-12T00:00:00', etat = N'En cours', date_cloture = NULL WHERE code_incident = 'INC-053';
UPDATE dbo.INCIDENT SET date_detection = '2026-02-16T00:00:00', etat = N'Résolu', date_cloture = '2026-02-16T06:47:41' WHERE code_incident = 'INC-054';
UPDATE dbo.INCIDENT SET date_detection = '2026-02-20T00:00:00', etat = N'Résolu', date_cloture = '2026-02-20T02:14:09' WHERE code_incident = 'INC-055';
UPDATE dbo.INCIDENT SET date_detection = '2026-02-24T00:00:00', etat = N'En cours', date_cloture = NULL WHERE code_incident = 'INC-056';
UPDATE dbo.INCIDENT SET date_detection = '2026-02-28T00:00:00', etat = N'Résolu', date_cloture = '2026-02-28T06:02:03' WHERE code_incident = 'INC-057';
UPDATE dbo.INCIDENT SET date_detection = '2026-03-04T00:00:00', etat = N'Résolu', date_cloture = '2026-03-04T10:46:59' WHERE code_incident = 'INC-058';
UPDATE dbo.INCIDENT SET date_detection = '2026-03-08T00:00:00', etat = N'Résolu', date_cloture = '2026-03-08T10:01:22' WHERE code_incident = 'INC-059';
UPDATE dbo.INCIDENT SET date_detection = '2026-03-12T00:00:00', etat = N'Résolu', date_cloture = '2026-03-12T02:48:19' WHERE code_incident = 'INC-060';
UPDATE dbo.INCIDENT SET date_detection = '2026-03-16T00:00:00', etat = N'En cours', date_cloture = NULL WHERE code_incident = 'INC-061';
UPDATE dbo.INCIDENT SET date_detection = '2026-03-20T00:00:00', etat = N'Résolu', date_cloture = '2026-03-20T19:00:53' WHERE code_incident = 'INC-062';
UPDATE dbo.INCIDENT SET date_detection = '2026-03-24T00:00:00', etat = N'Résolu', date_cloture = '2026-03-24T22:42:07' WHERE code_incident = 'INC-063';
UPDATE dbo.INCIDENT SET date_detection = '2026-03-28T00:00:00', etat = N'Résolu', date_cloture = '2026-03-28T03:45:06' WHERE code_incident = 'INC-064';
UPDATE dbo.INCIDENT SET date_detection = '2026-04-01T00:00:00', etat = N'Résolu', date_cloture = '2026-04-01T21:16:36' WHERE code_incident = 'INC-065';

GO
