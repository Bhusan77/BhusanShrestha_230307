library(tidyverse)
url = "https://raw.githubusercontent.com/fivethirtyeight/data/master/unisex-names/unisex_names_table.csv"
namesdata = read_csv(url)
namesdata

View(namesdata)
colnames(namesdata)
view(arrange(namesdata,gap))
ggplot(namesdata,aes(x=names(),y=gap))+
  geom_bar()