CREATE VIEW v_department_attrition AS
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
GO

CREATE VIEW v_salary_attrition AS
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
GO

CREATE VIEW v_overtime_attrition AS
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
GO

CREATE VIEW v_risk_summary AS
SELECT
	RiskBand,
	Count(*) AS Employees,
	SUM(
		CASE
			WHEN Attrition = 1 THEN 1
			ELSE 0
		END
	) AS AttritionCount,
	CAST(
		100.0*SUM(
			CASE
				WHEN Attrition = 1 THEN 1
				ELSE 0
			END
		)/COUNT(*)
	AS DECIMAL(10,2)
	) AS AttritionRate
FROM Employees
GROUP BY RiskBand
GO

CREATE VIEW v_high_risk_employees AS
SELECT
    EmployeeNumber,
    Department,
    JobRole,
    MonthlyIncome,
    RiskScore
FROM Employees
WHERE RiskBand='High Risk';
GO

CREATE VIEW v_executive_summary AS
SELECT
    COUNT(*) AS TotalEmployees,
    SUM(CASE WHEN Attrition=1 THEN 1 ELSE 0 END) AS AttritionCount,
    CAST(
        100.0 *
        SUM(CASE WHEN Attrition=1 THEN 1 ELSE 0 END)
        / COUNT(*)
    AS DECIMAL(10,2)
    ) AS AttritionRate,
    AVG(MonthlyIncome) AS AvgSalary,
    AVG(YearsAtCompany) AS AvgTenure
FROM Employees;
GO