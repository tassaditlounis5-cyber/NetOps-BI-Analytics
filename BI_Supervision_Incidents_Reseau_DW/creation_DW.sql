USE master;
GO

IF DB_ID('BI_Supervision_Incidents_Reseau_DW') IS NULL
BEGIN
    CREATE DATABASE BI_Supervision_Incidents_Reseau_DW;
END;
GO

USE BI_Supervision_Incidents_Reseau_DW;
GO

-- ============================================
-- 1. Dimension DATE
-- ============================================

CREATE TABLE dbo.DIM_DATE (
    id_date INT IDENTITY(1,1) PRIMARY KEY,
    date_complete DATE NOT NULL UNIQUE,
    jour INT NOT NULL,
    mois INT NOT NULL,
    trimestre INT NOT NULL,
    annee INT NOT NULL,

    CONSTRAINT CK_Date_Jour
        CHECK (jour BETWEEN 1 AND 31),

    CONSTRAINT CK_Date_Mois
        CHECK (mois BETWEEN 1 AND 12),

    CONSTRAINT CK_Date_Trimestre
        CHECK (trimestre BETWEEN 1 AND 4)
);
GO

-- ============================================
-- 2. Dimension HEURE
-- ============================================

CREATE TABLE dbo.DIM_HEURE (
    id_heure INT IDENTITY(1,1) PRIMARY KEY,
    heure INT NOT NULL UNIQUE,

    CONSTRAINT CK_Heure
        CHECK (heure BETWEEN 0 AND 23)
);
GO

-- ============================================
-- 3. Dimension EQUIPEMENT
-- ============================================

CREATE TABLE dbo.DIM_EQUIPEMENT (
    id_equipement_dw INT IDENTITY(1,1) PRIMARY KEY,
    code_equipement VARCHAR(20) NOT NULL UNIQUE,
    nom NVARCHAR(100) NOT NULL,
    type NVARCHAR(50) NOT NULL,
    site NVARCHAR(100) NOT NULL,
    ville NVARCHAR(100) NOT NULL,
    region NVARCHAR(100) NOT NULL,

    CONSTRAINT CK_Dim_Type_Equipement
        CHECK (type IN (
            N'Routeur',
            N'Commutateur',
            N'Serveur',
            N'Point d''accès'
        ))
);
GO

-- ============================================
-- 4. Dimension INCIDENT
-- ============================================

CREATE TABLE dbo.DIM_INCIDENT (
    id_incident_dw INT IDENTITY(1,1) PRIMARY KEY,
    code_incident VARCHAR(20) NOT NULL UNIQUE,
    type NVARCHAR(100) NOT NULL,
    gravite NVARCHAR(50) NOT NULL,
    etat NVARCHAR(50) NOT NULL
);
GO

-- ============================================
-- 5. Dimension INTERVENTION
-- ============================================

CREATE TABLE dbo.DIM_INTERVENTION (
    id_intervention_dw INT IDENTITY(1,1) PRIMARY KEY,
    type_intervention NVARCHAR(100) NOT NULL,
    technicien NVARCHAR(100) NOT NULL,
    statut NVARCHAR(50) NOT NULL,

    CONSTRAINT UQ_Profil_Intervention
        UNIQUE (type_intervention, technicien, statut)
);
GO

-- ============================================
-- 6. Table de faits PERFORMANCE
-- ============================================

CREATE TABLE dbo.FAIT_PERFORMANCE (
    id_releve INT PRIMARY KEY,
    id_date INT NOT NULL,
    id_heure INT NOT NULL,
    id_equipement_dw INT NOT NULL,
    cpu DECIMAL(5,2) NOT NULL,
    memoire DECIMAL(5,2) NOT NULL,
    trafic DECIMAL(12,2) NOT NULL,
    latence DECIMAL(10,2) NOT NULL,

    CONSTRAINT FK_Performance_Date
        FOREIGN KEY (id_date)
        REFERENCES dbo.DIM_DATE(id_date),

    CONSTRAINT FK_Performance_Heure
        FOREIGN KEY (id_heure)
        REFERENCES dbo.DIM_HEURE(id_heure),

    CONSTRAINT FK_Performance_Equipement
        FOREIGN KEY (id_equipement_dw)
        REFERENCES dbo.DIM_EQUIPEMENT(id_equipement_dw),

    CONSTRAINT UQ_Performance_Granularite
        UNIQUE (id_equipement_dw, id_date, id_heure),

    CONSTRAINT CK_Performance_CPU
        CHECK (cpu BETWEEN 0 AND 100),

    CONSTRAINT CK_Performance_Memoire
        CHECK (memoire BETWEEN 0 AND 100),

    CONSTRAINT CK_Performance_Trafic
        CHECK (trafic >= 0),

    CONSTRAINT CK_Performance_Latence
        CHECK (latence >= 0)
);
GO

-- ============================================
-- 7. Table de faits INCIDENT_MAINTENANCE
-- ============================================

CREATE TABLE dbo.FAIT_INCIDENT_MAINTENANCE (
    id_evenement INT IDENTITY(1,1) PRIMARY KEY,
    type_evenement NVARCHAR(20) NOT NULL,
    code_intervention VARCHAR(20) NULL,
    id_date_evenement INT NOT NULL,
    id_date_cloture INT NULL,
    id_equipement_dw INT NOT NULL,
    id_incident_dw INT NOT NULL,
    id_intervention_dw INT NULL,
    nb_incidents INT NOT NULL,
    duree_resolution DECIMAL(12,2) NULL,
    nb_interventions INT NOT NULL,
    duree_intervention DECIMAL(12,2) NULL,
    cout_intervention DECIMAL(14,2) NULL,

    CONSTRAINT FK_Maintenance_Date_Evenement
        FOREIGN KEY (id_date_evenement)
        REFERENCES dbo.DIM_DATE(id_date),

    CONSTRAINT FK_Maintenance_Date_Cloture
        FOREIGN KEY (id_date_cloture)
        REFERENCES dbo.DIM_DATE(id_date),

    CONSTRAINT FK_Maintenance_Equipement
        FOREIGN KEY (id_equipement_dw)
        REFERENCES dbo.DIM_EQUIPEMENT(id_equipement_dw),

    CONSTRAINT FK_Maintenance_Incident
        FOREIGN KEY (id_incident_dw)
        REFERENCES dbo.DIM_INCIDENT(id_incident_dw),

    CONSTRAINT FK_Maintenance_Intervention
        FOREIGN KEY (id_intervention_dw)
        REFERENCES dbo.DIM_INTERVENTION(id_intervention_dw),

    CONSTRAINT CK_Type_Evenement
        CHECK (type_evenement IN (
            N'Incident',
            N'Intervention'
        )),

    CONSTRAINT CK_Compteurs_Evenement
        CHECK (
            (type_evenement = N'Incident'
             AND nb_incidents = 1
             AND nb_interventions = 0)
            OR
            (type_evenement = N'Intervention'
             AND nb_incidents = 0
             AND nb_interventions = 1)
        ),

    CONSTRAINT CK_Duree_Resolution
        CHECK (duree_resolution >= 0),

    CONSTRAINT CK_Duree_Intervention
        CHECK (duree_intervention >= 0),

    CONSTRAINT CK_Cout_Intervention
        CHECK (cout_intervention >= 0),

    CONSTRAINT CK_Mesures_Evenement
        CHECK (
            (type_evenement = N'Incident'
             AND code_intervention IS NULL
             AND id_intervention_dw IS NULL
             AND duree_intervention IS NULL
             AND cout_intervention IS NULL)
            OR
            (type_evenement = N'Intervention'
             AND code_intervention IS NOT NULL
             AND id_intervention_dw IS NOT NULL
             AND duree_resolution IS NULL
             AND id_date_cloture IS NULL)
        ),

    CONSTRAINT CK_Resolution_Cloture
        CHECK (
            (id_date_cloture IS NULL
             AND duree_resolution IS NULL)
            OR
            (id_date_cloture IS NOT NULL
             AND duree_resolution IS NOT NULL)
        )
);
GO

-- ============================================
-- 8. Index uniques contre le double comptage
-- ============================================

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
SET ANSI_PADDING ON;
SET ANSI_WARNINGS ON;
SET ARITHABORT ON;
SET CONCAT_NULL_YIELDS_NULL ON;
SET NUMERIC_ROUNDABORT OFF;
GO

CREATE UNIQUE NONCLUSTERED INDEX UX_Evenement_Incident
ON dbo.FAIT_INCIDENT_MAINTENANCE (id_incident_dw)
WHERE type_evenement = N'Incident';
GO

CREATE UNIQUE NONCLUSTERED INDEX UX_Evenement_Intervention
ON dbo.FAIT_INCIDENT_MAINTENANCE (code_intervention)
WHERE type_evenement = N'Intervention';
GO