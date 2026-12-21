
# SQL CASE Functions

## Project Overview

This project explores the use of SQL CASE statements to apply conditional logic and classify data into meaningful categories. Through practical exercises, different conditions are used to evaluate records and assign descriptive labels based on specific criteria.

The exercises cover a range of scenarios, from classifying product prices and customer orders to evaluating employee salaries, student performance, delivery times and inventory levels.

The project demonstrates how conditional SQL logic can transform raw data into more structured information that supports analysis and business decision-making.

## Project Objectives

- Understand how CASE statements work in SQL.
- Apply conditional logic using WHEN, THEN and ELSE.
- Classify records based on numerical and categorical conditions.
- Combine multiple conditions using logical operators such as AND.
- Create meaningful categories from existing data.
- Apply conditional logic to practical business and operational scenarios.

## SQL Concepts Covered

| SQL Concept | Application |
|---|---|
| CASE Statements | Evaluate conditions and return different outputs depending on whether conditions are met. |
| WHEN and THEN | Define the conditions and corresponding results within a CASE statement. |
| ELSE | Provide a default category when none of the specified conditions are met. |
| BETWEEN | Identify values that fall within specified numerical ranges. |
| Comparison Operators | Compare values using conditions such as greater than, less than and equal to. |
| Logical Operators | Combine multiple conditions using AND. |
| CAST() | Convert string values into numerical data types for calculations and comparisons. |

## Practical Applications

The exercises apply CASE statements across ten different scenarios:

1. **Product Pricing:** Classifying products into budget, mid-range and expensive categories based on their prices.
2. **Order Classification:** Categorising customer orders according to their monetary value.
3. **Employee Classification:** Evaluating employee departments and salaries to assign position-level categories.
4. **Student Grading:** Assigning letter grades based on examination scores.
5. **Delivery Performance:** Categorising deliveries according to the time taken to complete them.
6. **Ticket Prioritisation:** Converting numerical support ticket priorities into descriptive labels.
7. **Attendance Monitoring:** Calculating attendance percentages and classifying student attendance performance.
8. **Inventory Management:** Identifying products as out of stock, low stock or in stock.
9. **Class Size Classification:** Categorising classes according to student enrolment numbers.
10. **Payment Discount Eligibility:** Applying multiple conditions to determine whether transactions qualify for discounts.

## Tools and Technologies Used

| Tool | Purpose |
|---|---|
| SQL | Creating tables, inserting data and performing conditional analysis |
| Databricks | Writing and executing SQL queries and viewing results |
| GitHub | Storing and documenting the project |

## Exercises and Findings

| Exercise | Task | Findings |
|---|---|---|
| 1. Products | Categorise product prices | 1 expensive, 2 mid-range and 2 budget products. |
| 2. Orders | Classify order values | 1 high-value, 2 medium-value and 2 low-value orders. |
| 3. Employees | Classify employees by department and salary | 1 Senior IT, 1 Experienced HR and 3 Staff. |
| 4. Students | Assign grades based on scores | Each grade from A to F was represented once. |
| 5. Deliveries | Evaluate delivery performance | 3 late, 1 fast and 1 on-time delivery. |
| 6. Tickets | Categorise support ticket priorities | 1 high, 2 medium and 2 low-priority tickets. |
| 7. Attendance | Calculate attendance percentages | 3 excellent and 2 requiring improvement. |
| 8. Inventory | Determine stock availability | 1 out of stock, 2 low stock and 2 in stock. |
| 9. Classes | Categorise class sizes | 2 large, 2 medium and 1 small class. |
| 10. Payments | Determine discount eligibility | 2 eligible and 3 not eligible. |

## Key Insights

- 60% of sample deliveries were late.
- Three products had low or unavailable stock.
- Three students achieved excellent attendance.
- Two cash payments qualified for a discount.
- CASE expressions helped translate business rules into meaningful categories.


## Conclusion

This project demonstrates how SQL CASE statements can be used to evaluate conditions, classify records and create meaningful categories from raw data. By applying conditional logic across different scenarios, the exercises illustrate how SQL can support processes such as pricing analysis, customer order classification, inventory monitoring and performance evaluation.

The project strengthens practical understanding of conditional querying and demonstrates the value of SQL in organising information and supporting structured decision-making.
