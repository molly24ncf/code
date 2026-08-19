library(tidyverse)

hist_p <- ggplot(data = diamonds,
                 mapping = aes(x = carat)) +
  geom_histogram(bins = 100,
                 color = "white") +
  scale_y_continuous(labels = scales::comma_format()) +
  labs(title = "Histogram of Carat (Weight) among 50,000 Diamonds",
       subtitle = "Carats just at or above meaningful numbers are very common",
       x = "Carat",
       y = "Count",
       caption = "diamonds dataset from ggplot2 package")

ggsave("tutorial_files/figure-html/unnamed-chunk-7-1.png", plot = hist_p, width = 12.48, height = 7.68, dpi = 100)
