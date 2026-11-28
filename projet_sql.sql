-- CREATE DATABASE social_media;
USE social_media;

-- 1. show total users
select count(user_id)from users; 
select * from users;

-- 2. Check total posts
select * from post;

-- 3. Check locations
select DISTINCT location from post;

-- 4. Check average posts per user
select * from users; 
select * from post;
select U.user_id,avg(P.post_id) from users U join post P on U.user_id=P.user_id group by  U.user_id;
select *,avg(P.post_id) over( partition by U.user_id order by P.created_at desc )  as avg_of_user from users U join post P on U.user_id=P.user_id ;


-- 5. Find user who have not posted yet
select * from users; 
select * from post ;
select *  from users U left join post P on U.user_id=P.user_id  where U.user_id IS  NULL;

-- 6. display users who have posted 5 or more than 5 post
select * from users; 
select * from post ;
with  total_post_count as(
select   U.user_id,U.username,
        P.post_id ,count(P.post_id) over (partition by U.user_id order by P.post_id desc ) 
as total_post from users U right join post P on U.user_id=P.user_id )  
select distinct user_id, username,total_post
from total_post_count
where total_post >= 5;

select U.user_id,U.username,count(P.post_id) as total_post
from users U right join post P on U.user_id=P.user_id  
group by  U.user_id,U.username having   total_post>=5;


-- 7. Show all tables using show tables query
SHOW TABLES;

-- 8. Display users with 0 comment
select * from users; 
select U.user_id ,U.username from  users U  
 left join comments C on U.user_id = C.user_id  where C.comment_id Is null;
 
-- 9. People who have been using the platform for longest time

select user_id, username,created_at from users
order by created_at asc limit 1;

-- 10. Find longest caption in post
select * from post;
select U.user_id,U.username,P.caption,length(P.caption) 
 from users U join post P on U.user_id=P.user_id order by length(P.caption)  desc limit 1;


-- 11. Find the post which has beauty or beautifull word in caption
select U.user_id,U.username,P.caption
 from users U join post P on U.user_id=P.user_id
 where P.caption like "%beauty%" or  P.caption like "%beautifull%" ;


-- 12. Display comments where len > 12

select U.user_id,U.username,C.comment_text,length(C.comment_text) as length_count
 from users U join Comments C on U.user_id=C.user_id
 where  length(C.comment_text)  > 12;


-- 13 . check longest comment
select U.user_id,U.username,C.comment_text,length(C.comment_text) as length_count
 from users U join Comments C on U.user_id=C.user_id
 order by   length(C.comment_text) desc limit 1;



-- 14 . Find users who has followers above 40
select u.user_id, u.username, count(f.follower_id) as total_followers
from users u join follows f on u.user_id = f.following_id
group by u.user_id, u.username having count(f.follower_id) > 40;


-- 15 . Find users who has most followers
select u.user_id, u.username, count(f.follower_id) as total_followers
from users u left join follows f on u.user_id = f.following_id
group by u.user_id, u.username order by total_followers desc
limit 1;




-- 16 display most liked post
select p.post_id, p.user_id, p.caption,count(pl.user_id) as total_likes
from post p join post_likes pl on p.post_id = pl.post_id 
group by p.post_id, p.user_id, p.caption order by total_likes desc limit 1;




-- 17 . Display user who don’t follow anybody
select u.user_id, u.username from users u
left join follows f on u.user_id = f.follower_id where f.follower_id is null;



-- 18 . list users who have not received any comments or likes on their posts




-- 19 . Check most inactive user post wise

select u.user_id, u.username, count(p.post_id) as total_posts
from users u left join post p on u.user_id = p.user_id
group by u.user_id, u.username ;


-- 20 . Check most inactive user comment wise
select u.user_id, u.username, count(c.comment_id) as total_comments
from users u left join comments c on u.user_id = c.user_id
group by u.user_id, u.username order by total_comments asc limit 1;


select * from users; 
select * from photos ;
select * from videos ;
select * from post;
select * from comments ;
select * from post_likes ;
select * from follows;
select * from hashtags ;
select * from hashtag_follow; 
select * from post_tags;
select * from bookmarks ;
select * from login ;
