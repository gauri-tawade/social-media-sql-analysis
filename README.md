# 📱 Social Media Database Analysis (MySQL)

A SQL project that analyzes a social media platform's database to find insights about users, posts, comments, likes, followers, and engagement.

## 🛠️ Tech Stack
- **Database:** MySQL
- **Tool:** MySQL Workbench
- **Concepts:** JOINs, Aggregations, GROUP BY / HAVING, CTEs, Window Functions, Subqueries, String Functions

## 🗂️ Database Tables
| Table | Description |
|---|---|
| users | User profiles and signup dates |
| post | Posts with captions and locations |
| comments | Comments made on posts |
| post_likes | Likes on posts |
| follows | Follower / following relationships |
| hashtags, hashtag_follow, post_tags | Hashtag data |
| photos, videos | Media attached to posts |
| bookmarks | Saved posts |
| login | User login records |

## ❓ Questions Answered
1. How many users and posts are there?
2. Which locations are posts made from?
3. What is the average number of posts per user?
4. Which users have never posted or commented?
5. Which users have 5 or more posts?
6. Who is the oldest user on the platform?
7. What is the longest caption and the longest comment?
8. Which posts mention "beautiful" in the caption?
9. Which users have more than 40 followers?
10. Who has the most followers?
11. What is the most liked post?
12. Which users don't follow anybody?
13. Who are the most inactive users (by posts and by comments)?

## 💡 Sample Query
**Find the user with the most followers**
```sql
SELECT u.user_id, u.username, COUNT(f.follower_id) AS total_followers
FROM users u
LEFT JOIN follows f ON u.user_id = f.following_id
GROUP BY u.user_id, u.username
ORDER BY total_followers DESC
LIMIT 1;
```

## 📊 Key Insights
- Most followed user: `<username>` with `<number>` followers
- Most liked post: post ID `<id>` with `<number>` likes
- `<number>` users have never posted
- (Replace the values above with your real results)

## 🚀 How to Run
1. Install MySQL and MySQL Workbench.
2. Create the database: `CREATE DATABASE social_media;`
3. Import your tables and data.
4. Open `social_media_analysis.sql` and run the queries.

## 🔮 Future Improvements
- Build a **Text-to-SQL chatbot** using an LLM so the database can be queried in plain English
- Add a Streamlit dashboard for visualizing engagement metrics

## 👩‍💻 Author
**Gauri Tawade**
- GitHub: [gauri-tawade](https://github.com/gauri-tawade)
- LinkedIn: [gauri-tawade](https://www.linkedin.com/in/gauri-tawade)
- Email: tawadegauri401@gmail.com
- 
