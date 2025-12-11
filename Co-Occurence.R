library(dplyr)
library(tidyr)

df <- Market_Sepet_Analizi


pairs <- df %>%
  # For each person, get all pairs (self join)
  inner_join(df, by = "person", suffix = c("_1", "_2")) %>%
  # Keep pairs where item1 <= item2 (avoid duplicates)
  filter(item_1 <= item_2) %>%
  count(item_1, item_2)

matrix_df <- pairs %>%
  tidyr::pivot_wider(
    names_from = item_2,
    values_from = n,
    values_fill = 0
  )

m <- as.matrix(matrix_df[ , -1])   # numeric part only

# make matrix symmetric
m <- pmax(m, t(m))

# set diagonal to zero
diag(m) <- 0

# put back into data frame
matrix_df[ , -1] <- m

matrix_df

matrix_df
