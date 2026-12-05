USE hr_analytics;

-- Calculate attrition by department and overtime
SELECT
    Department,
    OverTime,
    COUNT(DISTINCT EmployeeNumber) AS Total_Employees,

    COUNT(DISTINCT CASE
        WHEN Attrition = 'Yes' THEN EmployeeNumber
    END) AS Employees_Lost,

    COUNT(DISTINCT CASE
        WHEN Attrition = 'No' THEN EmployeeNumber
    END) AS Employees_Retained,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN Attrition = 'Yes' THEN EmployeeNumber
        END)
        * 100.0
        / COUNT(DISTINCT EmployeeNumber),
        2
    ) AS Attrition_Rate

FROM employees

GROUP BY
    Department,
    OverTime

ORDER BY
    Department,
    OverTime;

-- Analysis 1: Department vs Overtime vs Attrition    
-- Calculate the overall overtime distribution
SELECT
    OverTime,
    COUNT(DISTINCT EmployeeNumber) AS Total_Employees,

    ROUND(
        COUNT(DISTINCT EmployeeNumber) * 100.0
        / (SELECT COUNT(DISTINCT EmployeeNumber)
           FROM employees),
        2
    ) AS Employee_Distribution

FROM employees

GROUP BY OverTime;

-- Calculate standardised attrition rates
SELECT
    Department,

    ROUND(
        MAX(CASE
            WHEN OverTime = 'No' THEN Attrition_Rate
        END), 2
    ) AS No_Overtime_Attrition,

    ROUND(
        MAX(CASE
            WHEN OverTime = 'Yes' THEN Attrition_Rate
        END), 2
    ) AS Overtime_Attrition,

    ROUND(
        (
            MAX(CASE
                WHEN OverTime = 'No' THEN Attrition_Rate
            END) * 0.7170
        )
        +
        (
            MAX(CASE
                WHEN OverTime = 'Yes' THEN Attrition_Rate
            END) * 0.2830
        ), 2
    ) AS Standardised_Attrition_Rate

FROM (
    SELECT
        Department,
        OverTime,

        COUNT(DISTINCT CASE
            WHEN Attrition = 'Yes' THEN EmployeeNumber
        END) * 100.0
        / COUNT(DISTINCT EmployeeNumber) AS Attrition_Rate

    FROM employees

    GROUP BY Department, OverTime
) AS Department_Overtime

GROUP BY Department

ORDER BY Standardised_Attrition_Rate DESC;

-- Analysis 2: Sales Job Role vs Overtime vs Attrition.
-- Break down Sales attrition by job role
SELECT
    JobRole,
    OverTime,

    COUNT(DISTINCT EmployeeNumber) AS Total_Employees,

    COUNT(DISTINCT CASE
        WHEN Attrition = 'Yes' THEN EmployeeNumber
    END) AS Employees_Lost,

    COUNT(DISTINCT CASE
        WHEN Attrition = 'No' THEN EmployeeNumber
    END) AS Employees_Retained,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN Attrition = 'Yes' THEN EmployeeNumber
        END) * 100.0
        / COUNT(DISTINCT EmployeeNumber),
        2
    ) AS Attrition_Rate

FROM employees

WHERE Department = 'Sales'

GROUP BY
    JobRole,
    OverTime

ORDER BY
    JobRole,
    OverTime;