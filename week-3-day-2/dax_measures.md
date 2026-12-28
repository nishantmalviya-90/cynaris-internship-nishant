# Week 3 Day 2 – DAX Basics

## 1. CALCULATE() – Filtered Sales Measure

**DAX Expression:**

```DAX
Total Delivered Sales =
CALCULATE(
    [Total Sales],
    orders[order_status] = "Delivered"
)
```

**Explanation:**

- `CALCULATE()` modifies the filter context of a calculation.
- `[Total Sales]` is the existing sales measure.
- `orders[order_status] = "Delivered"` applies a filter to include only delivered orders.

**Purpose:** Calculates total sales generated from delivered orders only.

---

## 2. DATESYTD() – Year-to-Date Sales Measure

**DAX Expression:**

```DAX
Total Sales YTD =
CALCULATE(
    [Total Sales],
    DATESYTD(orders[order_date])
)
```

**Explanation:**

- `DATESYTD()` returns dates from the beginning of the year up to the current date in the filter context.
- `[Total Sales]` is the existing sales measure.
- `CALCULATE()` evaluates sales over the Year-to-Date date range.
- `orders[order_date]` provides the date column.

**Purpose:** Calculates cumulative sales from the beginning of the year up to the selected date.

---

## 3. EARLIER() – Running Total Calculated Column

**DAX Expression:**

```DAX
Running Total Sales =
CALCULATE(
    [Total Sales],
    FILTER(
        ALL(orders),
        orders[order_date] <= EARLIER(orders[order_date])
    )
)
```

**Explanation:**

- `EARLIER()` retrieves the order date from the outer row context.
- `FILTER()` selects orders whose dates are earlier than or equal to the current row's date.
- `ALL(orders)` removes existing filters from the orders table.
- `CALCULATE()` evaluates cumulative sales for the selected dates.

**Purpose:** Calculates running total sales based on order dates.

**Note:** Create this expression as a calculated column in the `orders` table. It uses the existing `[Total Sales]` measure and requires the appropriate relationship with `order_items`.

---

## 4. Calculated Column – Profit Margin %

**DAX Expression:**

```DAX
Profit Margin % =
DIVIDE(
    products[unit_price] - products[unit_cost],
    products[unit_price],
    0
)
```

**Explanation:**

- `products[unit_price]` represents the product selling price.
- `products[unit_cost]` represents the product cost.
- Subtracting cost from selling price gives the profit amount.
- `DIVIDE()` calculates profit as a proportion of selling price and handles division by zero.

**Purpose:** Calculates the profit margin percentage for each product.

**Note:** Create this as a calculated column in the `products` table and set its format to Percentage.

---

## 5. Context Transition – Row Context to Filter Context

**DAX Expression:**

```DAX
Sales for Current Order =
CALCULATE(
    [Total Sales]
)
```

**Explanation:**

- Row Context refers to the current row being evaluated in a calculated column.
- Filter Context determines which rows are included in a calculation.
- `CALCULATE()` performs context transition by converting the existing row context into filter context.
- The current order row filters the related order items when the model relationships are configured correctly.

**Purpose:** Demonstrates how CALCULATE() converts row context into filter context to calculate sales for the current order.

---

## Key Learning

Learned how to use CALCULATE(), DATESYTD(), and EARLIER() for business calculations, create calculated columns for profit margin, and understand context transition between row context and filter context.
