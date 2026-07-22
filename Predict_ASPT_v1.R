# 1. Load model
best_model <- readRDS("best_model.rds")

# 2. Read prediction data
dat <- read.csv("260722_model_input_data.csv")

# 3. Predict ASPT
dat$ASPT_pred <- predict(best_model, newdata = dat)

# 4. Save -- Not Run
# write.csv(dat, "predicted_ASPT.csv", row.names = FALSE)