--Create table
CREATE TABLE Posts(
Post_id INT UNIQUE,
Title VARCHAR(200),
Content TEXT NOT NULL,
Author VARCHAR(50) NOT NULL,
Created_At DATETIME DEFAULT CURRENT_TIMESTAMP,
Updated_At DATETIME DEFAULT CURRENT_TIMESTAMP,
Likes INT DEFAULT 0 ,
Comments INT DEFAULT 0,
Is_published BOOLEAN DEFAULT TRUE
);

-- Insert Values in the table.
INSERT INTO Posts
(Post_id, Title, Content, Author, Created_At, Updated_At, Likes, Comments, Is_published)
VALUES
(1, 'Sunset Vibes', 'Chilling by the beach with friends. Perfect evening!', 'Aditi', '2025-09-01 19:10:00', '2025-09-01 19:10:00', 320, 45, TRUE),
(2, 'New Movie Release', 'Secret Wars is finally out in theatres! Who’s watching this weekend?', 'Rahul', '2025-09-02 09:30:00', '2025-09-02 09:30:00', 1200, 350, TRUE),
(3, 'Morning Motivation', 'Wake up with determination, go to bed with satisfaction.', 'Sneha', '2025-09-03 07:00:00', '2025-09-03 07:00:00', 560, 90, TRUE),
(4, 'Tech Update', 'Apple just announced the iPhone 17 Pro with an AI-powered camera system.', 'TechWorld', '2025-09-05 11:45:00', '2025-09-05 11:45:00', 2300, 610, TRUE),
(5, 'Coffee Time', 'Trying out a new caramel latte at Starbucks today. So good!', 'Kiran', '2025-09-06 16:20:00', '2025-09-06 16:20:00', 150, 20, TRUE);

--Select statement(All the values in a Posts Table.)
SELECT * FROM Posts;


Output:
| Post\_id | Title              | Content                                                                  | Author    | Created\_At         | Updated\_At         | Likes | Comments | Is\_published |
| -------- | ------------------ | ------------------------------------------------------------------------ | --------- | ------------------- | ------------------- | ----- | -------- | ------------- |
| 1        | Sunset Vibes       | Chilling by the beach with friends. Perfect evening!                     | Aditi     | 2025-09-01 19:10:00 | 2025-09-01 19:10:00 | 320   | 45       | TRUE          |
| 2        | New Movie Release  | Secret Wars is finally out in theatres! Who’s watching this weekend?     | Rahul     | 2025-09-02 09:30:00 | 2025-09-02 09:30:00 | 1200  | 350      | TRUE          |
| 3        | Morning Motivation | Wake up with determination, go to bed with satisfaction.                 | Sneha     | 2025-09-03 07:00:00 | 2025-09-03 07:00:00 | 560   | 90       | TRUE          |
| 4        | Tech Update        | Apple just announced the iPhone 17 Pro with an AI-powered camera system. | TechWorld | 2025-09-05 11:45:00 | 2025-09-05 11:45:00 | 2300  | 610      | TRUE          |
| 5        | Coffee Time        | Trying out a new caramel latte at Starbucks today. So good!              | Kiran     | 2025-09-06 16:20:00 | 2025-09-06 16:20:00 | 150   | 20       | TRUE          |


--Select all posts by a specific author
SELECT * FROM Posts
WHERE Author = 'Aditi';

Output:
| Post\_id | Title        | Content                                              | Author | Created\_At         | Updated\_At         | Likes | Comments | Is\_published |
| -------- | ------------ | ---------------------------------------------------- | ------ | ------------------- | ------------------- | ----- | -------- | ------------- |
| 1        | Sunset Vibes | Chilling by the beach with friends. Perfect evening! | Aditi  | 2025-09-01 19:10:00 | 2025-09-01 19:10:00 | 320   | 45       | TRUE          |

