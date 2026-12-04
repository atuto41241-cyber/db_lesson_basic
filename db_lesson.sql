-- Q1 --
 CREATE TABLE departments(
  -> department_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  -> name VARCHAR(20) NOT NULL,
  -> created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  -> updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
  -> );

-- Q2 --
ALTER TABLE people
  -> ADD department_id INT UNSIGNED;

ALTER TABLE people
  -> MODIFY created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE people
  -> MODIFY updated_at TIMESTAMP NOT NULL
  -> DEFAULT CURRENT_TIMESTAMP
  -> ON UPDATE CURRENT_TIMESTAMP;

ALTER TABLE people
  -> MODIFY department_id INT UNSIGNED AFTER email;


-- Q3 --
INSERT INTO departments (name) VALUES ('営業'),('開発'),('経理'),('人事'),('情報システム');

INSERT INTO people (name,email,department_id,age,gender) VALUES 
('佐藤花子','sato@gizumo.jp','1','40','2'),
('伊藤翔太','ito@gizumo.jp','1','32','1'),
('高橋美咲','takahashi@gizumo.jp','1','25','2'),
('渡辺結衣','watanabe@gizumo.jp','2','28','2'),
('山本大輝','yamamoto@gizumo.jp','2','38','1'),
('中村愛実','nakamura@gizumo.jp','2','48','2'),
('小林直樹','kobayasi@gizumo.jp','2','35','1'),
('加藤彩花','kato@gizumo.jp','3','22','2'),
('吉村悠真','yosimura@gizumo.jp','4','47','1'),
('松本莉子','matumoto@gizumo.jp','5','46','2');

INSERT INTO reports (person_id, content) VALUES
(7, '本日はチームメンバーと進捗状況を共有しました。'),
(8, 'プログラムのエラー原因を調査して修正しました。'),
(9, '変数とデータ型の使い方について確認しました。'),
(10, '配列を利用したデータ管理の方法を学びました。'),
(11, 'Webサイトの表示崩れを確認して修正しました。'),
(12, '開発環境の設定と動作確認を行いました。'),
(13, '作業手順を整理して効率化に取り組みました。'),
(14, '不明点を講師に質問して解決することができました。'),
(15, '課題の進捗を確認して残りの作業を整理しました。'),
(16, '明日の作業内容と目標を明確にしました。');

-- Q4 --
UPDATE people
SET department_id = 3
WHERE person_id = 1;

UPDATE people
SET department_id = 4
WHERE person_id = 2;

UPDATE people
SET department_id = 5
WHERE person_id = 3;

UPDATE people
SET department_id = 3
WHERE person_id = 4;

UPDATE people
SET department_id = 5
WHERE person_id = 6;

-- Q5 --
SELECT name, age FROM people ORDER BY age DESC;

-- Q6 --
peopleテーブルからdepartment_idカラムの値が1のレコードを抽出しcreated_atカラムの値を昇順に並べ替えたうえで、name,email,ageの各カラムのデータを取得。

-- Q7 --
SELECT name FROM people WHERE (age >= 20 AND age < 30 AND gender = 2) OR (age >= 40 AND age < 50 AND gender = 1);

-- Q8 --
SELECT name, age FROM people WHERE department_id = 1  ORDER BY age;

-- Q9 --
SELECT AVG(age) AS average_age FROM people WHERE department_id = 2;

-- Q10 --
SELECT p.person_id, p.name, d.name, r.content FROM people p join departments d AND reports r ON p.department_id = d.department_id, OR p.person_id = r.person_id;

SELECT p.name, d.name, r.content
FROM people p
INNER JOIN departments d
ON p.department_id = d.department_id
INNER JOIN reports r
ON p.person_id = r.person_id;

-- Q11 --
SELECT p.name
FROM people p
LEFT JOIN reports r
ON p.person_id = r.person_id
WHERE r.person_id IS NULL;