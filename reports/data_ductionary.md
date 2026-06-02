\# Data Dictionary



\## dim\_fund



| Column | Type | Description |

|----------|----------|----------|

| fund\_id | INTEGER | Unique Fund ID |

| scheme\_name | TEXT | Mutual Fund Name |

| category | TEXT | Equity/Debt/Hybrid |

| sub\_category | TEXT | Fund Sub-category |

| fund\_house | TEXT | AMC Name |

| risk\_level | TEXT | Risk Classification |

| expense\_ratio | REAL | Fund Expense Ratio |



Source:

cleaned mutual fund master dataset



\------------------------------------------------



\## dim\_date



| Column | Type | Description |

|----------|----------|----------|

| date\_id | INTEGER | Date Key |

| full\_date | DATE | Calendar Date |

| month | INTEGER | Month Number |

| quarter | INTEGER | Quarter |

| year | INTEGER | Calendar Year |

