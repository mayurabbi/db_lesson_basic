CREATE TABLE `departments` (
`department_id` INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
`name` VARCHAR (20) NOT NULL,
`created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
`updated_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP);

DESC departments;

ALTER TABLE people ADD department_id INT UNSIGNED AFTER email;

INSERT INTO departments (name)
VALUES
('営業'),
('開発'),
('経理'),
('人事'),
('情報システム');

INSERT INTO people (name, email, department_id, age, gender )
VALUES
('Aさん', 'a@gizumo.jp', 1, 26, 2),
('Bさん', 'b@gizumo.jp', 1, 30, 1),
('Cさん', 'c@gizumo.jp', 1, 28, 1),
('Dさん', 'd@gizumo.jp', 2, 35, 2),
('Eさん', 'e@gizumo.jp', 2, 50, 1),
('Fさん', 'f@gizumo.jp', 2, 38, 2),
('Gさん', 'g@gizumo.jp', 2, 43, 1),
('Hさん', 'h@gizumo.jp', 3, 59, 1),
('Iさん', 'i@gizumo.jp', 4, 25, 1),
('Jさん', 'j@gizumo.jp', 5, 33, 2);
--person_idの値も必要か？--

INSERT INTO reports (person_id,content)
VALUES
(1, '日報いちご進捗記録について'),
(2, '日報ばなな進捗記録について'),
(3, '日報もも進捗記録について'),
(4, '日報みかん進捗記録について'),
(5, '日報メロン進捗記録について'),
(6, '日報ぶどう進捗記録について'),
(7, '日報マンゴー進捗記録について'),
(8, '日報マスカット進捗記録について'),
(9, '日報キウイ進捗記録について'),
(10, '日報パイナップル進捗記録について'),

UPDATE people SET department_id = 1 WHERE person_id IN (1, 3);
UPDATE people SET department_id = 2 WHERE person_id = 3;
UPDATE people SET department_id = 4 WHERE person_id IN (4, 6);
UPDATE people SET department_id = 3 WHERE person_id = 2

DELETE FROM people WHERE created_at = '2026-04-27 12:28:03';
--↑存在しないperson IDの対象を消してしまったものです。。--

--Q5 年齢の降順(ORDER BY DESC)で男性の(gender)名前と年齢(name,age)を取得(SELECT)してください--
SELECT name, age FROM people WHERE gender = 1 ORDER BY age DESC;


--Q6--
作成日時の昇順で営業の人の名前とアドレスと年齢を取得する。

--Q7 20代の女性と40代の男性の名前一覧を取得してください--
SELECT name FROM people WHERE age  BETWEEN 20 AND 29 AND gender = 2 OR age BETWEEN 40 AND 49 AND gender = 1;

--Q8営業部に所属する人だけを年齢の昇順で取得してください--
SELECT name FROM people WHERE department_id = 1 ORDER BY age ;

--Q9開発部に所属している女性の平均年齢を取得してください--
SELECT AVG(age) AS average_age FROM people WHERE department_id = 2 AND gender = 2;

--Q10 結合→ 名前と部署名とその人が提出した日報の内容を同時に取得してください。（日報を提出していない人は含めない）--
SELECT people.name, departments.name, reports.content
FROM people 
INNER JOIN departments
ON people.department_id = departments.department_id
INNER JOIN reports
ON people.person_id = reports.person_id;

SELECT people.name as 未提出者 FROM people LEFT OUTER JOIN reports ON people.person_id = reports.person_id  WHERE reports.person_id IS NULL;


--Q11  日報を一つも提出していない人の名前一覧を取得してください--
SELECT people.name FROM people LEFT OUTER JOIN reports ON people.person_id = reports.person_id 
WHERE reports.content  IS NULL;

ALTER TABLE departments 
RENAME COLUMN ` department_id` TO department_id;

DROP TABLE departments;

SELECT * FROM people LEFT OUTER JOIN reports ON people.person_id = reports.person_id
