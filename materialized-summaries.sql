
BEGIN TRANSACTION;

-- Remove existing 2025 summaries
DELETE FROM MatView_BlockSummaries
WHERE AssessmentYear = 2025;

-- Generate summaries for each borough and block
INSERT INTO MatView_BlockSummaries (
    Block,
    BoroughName,
    TotalGrossSqFeet,
    TotalLandSqFeet,
    NumberOfBuildings,
    NumberOfLots,
    NumberOfUnits,
    TotalTaxableValue,
    AssessmentYear
)
SELECT
    Block,
    CASE BoroughID
        WHEN 1 THEN 'Manhattan'
        WHEN 2 THEN 'Bronx'
        WHEN 3 THEN 'Brooklyn'
        WHEN 4 THEN 'Queens'
        WHEN 5 THEN 'Staten Island'
    END AS BoroughName,
    SUM(COALESCE(GrossSqFeet, 0)),
    SUM(COALESCE(LandAreaSqFeet, 0)),
    SUM(COALESCE(NumberOfBuildings, 0)),
    COUNT(*) AS NumberOfLots,
    SUM(COALESCE(TotalUnits, 0)),
    SUM(COALESCE(TotalTaxableAssessedValue, 0)),
    2025 AS AssessmentYear
FROM TaxAssessment
WHERE AssessmentYear = 2025
GROUP BY BoroughID, Block;

COMMIT;





SELECT
    Block,
    BoroughName,
    NumberOfLots,
    NumberOfBuildings,
    TotalTaxableValue
FROM MatView_BlockSummaries
WHERE Block = 16
  AND BoroughName = 'Manhattan'
  AND AssessmentYear = 2025;
  
  
  
BEGIN TRANSACTION;

-- Remove existing 2025 records
DELETE FROM MatView_MultipleParcelOwners
WHERE AssessmentYear = 2025;

-- Insert summaries for owners with multiple parcels
INSERT INTO MatView_MultipleParcelOwners (
    Owner,
    NumberOfParcels,
    NumberOfBuildings,
    TotalTaxableValue,
    TotalLandSqFeet,
    TotalGrossSqFeet,
    TotalUnits,
    AssessmentYear
)
SELECT
    TRIM(OwnerName) AS Owner,
    COUNT(*) AS NumberOfParcels,
    SUM(COALESCE(NumberOfBuildings, 0)),
    SUM(COALESCE(TotalTaxableAssessedValue, 0)),
    SUM(COALESCE(LandAreaSqFeet, 0)),
    SUM(COALESCE(GrossSqFeet, 0)),
    SUM(COALESCE(TotalUnits, 0)),
    2025 AS AssessmentYear
FROM TaxAssessment
WHERE AssessmentYear = 2025
  AND OwnerName IS NOT NULL
  AND TRIM(OwnerName) <> ''
  AND UPPER(TRIM(OwnerName)) NOT IN (
      'UNKNOWN',
      'UNAVAILABLE OWNER',
      'NAME NOT ON FILE'
  )
GROUP BY TRIM(OwnerName)
HAVING COUNT(*) > 1;

COMMIT;

