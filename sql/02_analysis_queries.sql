-- TOTAL EMPLOYEES __
SELECT Count(*) AS TotalEmployees
FROM Employees;

-- ATTRITION COUNT --
Select Count(*) As AttritionCount
From Employees
Where Attrition=1;

-- ATTRITION RATE --
Select 
	CAST(
		100.0*SUM(
			CASE
				When Attrition=1 Then 1
				Else 0
			END
		)/COUNT(*)
	As decimal(10,2)
	) As AttritionRate
From Employees;

-- DEPARTMENT ANALYSIS --
Select
    Department,
    COUNT(*) AS Employees,
    SUM(
        CASE
            When Attrition = 1 THEN 1
            Else 0
        END
    ) AS AttritionCount,
    CAST(
        100.0 *
        SUM(
            CASE
                When Attrition = 1 Then 1
                Else 0
            END
        ) /
        COUNT(*)
    AS decimal(10,2)
    ) AS AttritionRate
FROM Employees
GROUP BY Department
ORDER BY AttritionRate DESC;

-- OVERTIME ANALYSIS --
SELECT
    OverTime,
    COUNT(*) AS Employees,
    SUM(
        CASE
            WHEN Attrition = 1 THEN 1
            ELSE 0
        END
    ) AS AttritionCount,
    CAST(
        100.0 *
        SUM(
            CASE
                WHEN Attrition = 1 THEN 1
                ELSE 0
            END
        ) /
        COUNT(*)
    AS decimal(10,2)
    ) AS AttritionRate
FROM Employees
GROUP BY OverTime
ORDER BY AttritionRate DESC;

-- SALARY BAND ANALYSIS --
SELECT
    SalaryBand,
    COUNT(*) AS Employees,
    SUM(
        CASE
            WHEN Attrition = 1 THEN 1
            ELSE 0
        END
    ) AS AttritionCount,
    CAST(
        100.0 *
        SUM(
            CASE
                WHEN Attrition = 1 THEN 1
                ELSE 0
            END
        ) /
        COUNT(*)
    AS Decimal(10,2)
    ) AS AttritionRate
FROM Employees
GROUP BY SalaryBand
ORDER BY AttritionRate DESC;

-- TENURE ANALYSIS --
SELECT
    TenureGroup,
    COUNT(*) AS Employees,
    SUM(
        CASE
            WHEN Attrition = 1 THEN 1
            ELSE 0
        END
    ) AS AttritionCount,
    CAST(
        100.0 *
        SUM(
            CASE
                WHEN Attrition = 1 THEN 1
                ELSE 0
            END
        ) /
        COUNT(*)
    AS Decimal(10,2)
    ) AS AttritionRate
FROM Employees
GROUP BY TenureGroup
ORDER BY AttritionRate DESC;

-- AGE ANALYSIS --
SELECT
    AgeGroup,
    COUNT(*) AS Employees,
    SUM(
        CASE
            WHEN Attrition = 1 THEN 1
            ELSE 0
        END
    ) AS AttritionCount,
    CAST(
        100.0 *
        SUM(
            CASE
                WHEN Attrition = 1 THEN 1
                ELSE 0
            END
        ) /
        COUNT(*)
    AS decimal(10,2)
    ) AS AttritionRate
FROM Employees
GROUP BY AgeGroup
ORDER BY AttritionRate DESC;

-- JOB SATISFACTION --
SELECT
    JobSatisfaction,
    COUNT(*) AS Employees,
    SUM(
        CASE
            WHEN Attrition = 1 THEN 1
            ELSE 0
        END
    ) AS AttritionCount,
    CAST(
        100.0 *
        SUM(
            CASE
                WHEN Attrition = 1 THEN 1
                ELSE 0
            END
        ) /
        COUNT(*)
    AS DECIMAL(10,2)
    ) AS AttritionRate
FROM Employees
GROUP BY JobSatisfaction
ORDER BY AttritionRate DESC;

-- RISK BAND ANALYSIS --
SELECT
    RiskBand,
    COUNT(*) AS Employees,
    SUM(
        CASE
            WHEN Attrition=1 THEN 1
            ELSE 0
        END
    ) AS AttritionCount,
    CAST(
        100.0*SUM(
            CASE
                WHEN Attrition=1 THEN 1
                ELSE 0
            END
        )/COUNT(*)
    AS DECIMAL(10,2)
    ) AS AttritionRate
FROM Employees
GROUP BY RiskBand
ORDER BY AttritionRate DESC;

-- TOP 20 HIGH RISK EMPLOYEES --
SELECT TOP 20
    EmployeeNumber,
    Department,
    JobRole,
    MonthlyIncome,
    RiskScore,
    RiskBand
FROM Employees
WHERE RiskBand = 'High Risk'
ORDER BY RiskScore DESC;