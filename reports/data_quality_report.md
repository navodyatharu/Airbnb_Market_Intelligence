# Data Quality Report

## Column Analysis

### Column: price
- **Missing:** ~10% to 15% (varies by market)
- **Issue:** Price values are stored as text strings containing currency symbols (e.g., "$150.00") instead of raw numeric floats. Additionally, some listings do not have pricing info available.
- **Action:** Remove currency signs (`$`) and commas using string replacement, convert the column to a numeric float type, and drop or impute null rows during analysis.

### Column: bedrooms
- **Missing:** ~5% to 8%
- **Issue:** Missing values exist where hosts did not specify the bedroom count (often true for studio apartments or open lofts).
- **Action:** Fill missing bedroom values with `0` (for studios) or use the median bedroom count based on the property type.

### Column: review_scores_rating
- **Missing:** ~20%
- **Issue:** A significant portion of listings have missing review scores because they are new properties that have not received guest feedback yet.
- **Action:** Retain missing rows for general descriptive analysis, but filter them out or fill with a placeholder flag when conducting strict rating-based statistical modeling.

### Column: availability_365
- **Missing:** 0%
- **Issue:** No missing data found, but some listings show `0` availability days. This can either indicate a completely booked calendar or an inactive/hidden listing.
- **Action:** Create a boolean flag column to separate completely inactive properties from active ones during market analysis.