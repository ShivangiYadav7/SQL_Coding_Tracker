SELECT 
    CASE 
        -- Step 1: Check if the three sides can form a valid triangle
        -- (Sum of any two sides must be strictly greater than the third side)
        WHEN A + B <= C OR A + C <= B OR B + C <= A THEN 'Not A Triangle'
        
        -- Step 2: Check if all three sides are equal
        WHEN A = B AND B = C THEN 'Equilateral'
        
        -- Step 3: Check if any two sides are equal
        WHEN A = B OR B = C OR A = C THEN 'Isosceles'
        
        -- Step 4: If none of the above, all three sides have different lengths
        ELSE 'Scalene'
    END AS Triangle_Type
FROM TRIANGLES;
