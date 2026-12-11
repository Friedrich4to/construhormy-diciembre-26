-- Migration 0006: set all units to 82 m², penthouses get 82 m² terraza (164 total)

-- Standard units (floors 1-3): 82 m² interior, no terraza
UPDATE units SET m2 = 82, terraza_m2 = NULL, m2_total = 82
WHERE numero IN ('A101','A102','A201','A202','A301','A302',
                 'B101','B102','B201','B202','B301','B302');

-- Penthouses (floor 4): 82 m² interior + 82 m² terraza = 164 total
UPDATE units SET m2 = 82, terraza_m2 = 82, m2_total = 164
WHERE numero IN ('A401','A402','B401','B402');
