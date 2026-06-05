
install.packages("readr")
install.packages("dplyr")
install.packages("tidytext")
install.packages("stringr")
install.packages("ggplot2")
install.packages("wordcloud")
install.packages("spacyr")
install.packages("tm")
install.packages("SnowballC")




library(readr)
library(dplyr)
library(tidytext)
library(stringr)
library(ggplot2)
library(wordcloud)
library(spacyr)
library(tm)
library(SnowballC)

spacy_install()




dataset_url <- "https://storage.googleapis.com/dataset-uploader/bbc/bbc-text.csv"
news_data <- read_csv(dataset_url)

news_data <- news_data %>%
  mutate(doc_id = row_number())




news_data <- news_data %>%
  mutate(
    doc_id = row_number(),
    category = ifelse(is.na(category) | category == "", "Unknown", category),
    text = ifelse(is.na(text) | text == "", "NoText", text)
  ) %>%
  filter(text != "NoText")




tidy_news <- news_data %>%
  unnest_tokens(word, text) %>%          
  anti_join(stop_words) %>%              
  filter(!str_detect(word, "^\\d+$"))    

tidy_news <- tidy_news %>%
  mutate(word = wordStem(word, language = "en"))


news_data <- news_data %>% filter(text != "NoText")















news_data <- news_data %>%
  mutate(doc_id = row_number()) %>%
  filter(category == "tech")

tidy_tech <- news_data %>%
  unnest_tokens(word, text) %>%
  anti_join(stop_words) %>%
  filter(!str_detect(word, "^\\d+$"))

bing_lex <- get_sentiments("bing")

tech_sentiment <- tidy_tech %>%
  inner_join(bing_lex, by = "word") %>%
  count(sentiment, sort = TRUE)

ggplot(tech_sentiment, aes(x = sentiment, y = n, fill = sentiment)) +
  geom_col(show.legend = FALSE) +
  geom_text(aes(label = n), vjust = -0.3, size = 4) +
  labs(
    title = "Sentiment Analysis of Technology News",
    subtitle = "Positive vs Negative tone in Technology articles",
    x = "Sentiment",
    y = "Count"
  ) +
  theme_minimal()



news_data %>%
  count(category, sort = TRUE) %>%
  mutate(category = reorder(category, n)) %>%
  ggplot(aes(x = category, y = n, fill = category)) +
  geom_col(show.legend = FALSE) +
  geom_text(aes(label = n), vjust = -0.3, size = 3.5) +
  coord_flip() +
  labs(
    title = "Number of Articles per News Category",
    subtitle = "Distribution of documents in the BBC dataset",
    x = "Category",
    y = "Number of Articles"
  ) +
  theme_minimal()
# Calculate overall word frequencies
word_counts <- tidy_news %>%
  count(word, sort = TRUE)


word_counts %>%
  top_n(20, n) %>%
  mutate(word = reorder(word, n)) %>%
  ggplot(aes(x = word, y = n)) +
  geom_col(fill = "#0072B2") +
  coord_flip() +
  labs(
    title = "Top 20 Most Frequent Words in BBC News Articles",
    subtitle = "After removing stopwords and numbers",
    x = "Word",
    y = "Frequency"
  ) +
  theme_minimal()

word_counts %>%
  with(wordcloud(word, n, max.words = 100, colors = brewer.pal(8, "Dark2")))



words_by_doc <- tidy_news %>%
  count(doc_id, category, word, sort = TRUE)


tf_idf_words <- words_by_doc %>%
  bind_tf_idf(word, doc_id, n) %>%
  arrange(desc(tf_idf))


tf_idf_words %>%
  group_by(category) %>%
  slice_max(tf_idf, n = 8) %>%
  ungroup() %>%
  mutate(word = reorder(word, tf_idf)) %>%
  ggplot(aes(tf_idf, word, fill = category)) +
  geom_col(show.legend = FALSE) +
  facet_wrap(~category, scales = "free") +
  labs(
    title = "Top TF-IDF Keywords by News Category",
    subtitle = "Words that are most uniquely important to each topic",
    x = "TF-IDF Score",
    y = "Word"
  )


spacy_initialize(model = "en_core_web_sm")



spacy_parsed <- spacy_parse(news_data$text, entity = TRUE)


named_entities <- entity_extract(spacy_parsed)


named_entities %>%
  filter(entity_type == "PERSON") %>%
  count(entity, sort = TRUE) %>%
  top_n(10, n) %>%
  mutate(entity = reorder(entity, n)) %>%
  ggplot(aes(x = entity, y = n)) +
  geom_col(fill = "#009E73") +
  coord_flip() +
  labs(
    title = "Top 10 Most Mentioned People",
    subtitle = "Entities identified as PERSON in 200 sample articles",
    x = "Person",
    y = "Frequency"
  ) +
  theme_minimal()


named_entities %>%
  filter(entity_type == "ORG") %>%
  count(entity, sort = TRUE) %>%
  top_n(10, n) %>%
  mutate(entity = reorder(entity, n)) %>%
  ggplot(aes(x = entity, y = n)) +
  geom_col(fill = "#D55E00") +
  coord_flip() +
  labs(
    title = "Top 10 Most Mentioned Organizations",
    subtitle = "Entities identified as ORG in 200 sample articles",
    x = "Organization",
    y = "Frequency"
  ) +
  theme_minimal()


named_entities %>%
  filter(entity_type == "GPE") %>%
  count(entity, sort = TRUE) %>%
  top_n(10, n) %>%
  mutate(entity = reorder(entity, n)) %>%
  ggplot(aes(x = entity, y = n)) +
  geom_col(fill = "#56B4E9") +
  coord_flip() +
  labs(
    title = "Top 10 Most Mentioned Locations",
    subtitle = "Entities identified as GPE in 200 sample articles",
    x = "Location",
    y = "Frequency"
  ) +
  theme_minimal()



spacy_finalize()