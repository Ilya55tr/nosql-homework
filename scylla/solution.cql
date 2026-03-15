CREATE TABLE posts_by_user
(
    user_id    int,
    created_at timestamp,
    post_id    int,
    username   text,
    content    text,
    PRIMARY KEY (user_id, created_at, post_id)
) WITH CLUSTERING ORDER BY (created_at DESC);

CREATE TABLE posts_by_topic_day
(
    topic_id   int,
    post_date  date,
    created_at timestamp,
    user_id    int,
    username   text,
    post_id    int,
    PRIMARY KEY ((topic_id, post_date), created_at, post_id)
) WITH CLUSTERING ORDER BY (created_at DESC);

--1.Запрос, который достает посты заданного пользователя, упорядоченные по времени создания поста (сначала новые). Возвращает: post_id, content, дату создания поста.
SELECT post_id, content, created_at
FROM posts_by_user
WHERE user_id = ?;

--2.Запрос, который достает последний пост заданного пользователя. Возвращает: post_id, content, дату создания поста, username.
SELECT post_id, content, created_at, username
FROM posts_by_user
WHERE user_id = ?
LIMIT 1;

--3.Запрос, который достает посты заданного пользователя после заданной даты. Возвращает: post_id, content, дату создания поста.
SELECT post_id, content, created_at
FROM posts_by_user
WHERE user_id = ?
  AND created_at > ?;

--4. Запрос, который достает  пользователей, сделавших пост в заданный день по заданной теме, упорядоченные по времени (сначала новые). Возвращает: user_id, username, post_id, время создания поста.
SELECT user_id, username, post_id, created_at
FROM posts_by_topic_day
WHERE topic_id = ?
  AND post_date = ?;
