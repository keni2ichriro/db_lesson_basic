CREATE TABLE reports (
    report_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    person_id INT UNSIGNED NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

INSERT INTO reports (person_id, content) VALUES
(1, '本日はHTMLの学習を行いました。'),
(2, 'CSSでレイアウト調整を行いました。'),
(3, 'JavaScriptの基礎を学びました。'),
(4, 'Gitのbranch操作を練習しました。'),
(5, 'GitHubへpushしてPRを作成しました。'),
(6, 'MySQLでテーブル作成を行いました。'),
(7, 'SELECT文の練習をしました。'),
(8, 'UPDATE文の確認をしました。'),
(9, 'DELETE文の動作確認をしました。'),
(10, 'JOIN句について学習しました。'),
(999, 'peopleに存在しないユーザーの日報データです。');

--Q1
CREATE TABLE departments (
    department_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

--Q2
ALTER TABLE people
ADD COLUMN department_id INT UNSIGNED NULL AFTER email;

--Q3
INSERT INTO departments (name) VALUES
('営業'),
('開発'),
('経理'),
('人事'),
('情報システム');

INSERT INTO people (name, email, age, gender, department_id) VALUES
('田中太郎', 'tanaka@example.com', 45, 1, 1),
('佐藤花子', 'sato@example.com', 32, 2, 1),
('鈴木一郎', 'suzuki@example.com', 38, 1, 1),
('高橋健太', 'takahashi@example.com', 29, 1, 2),
('伊藤美咲', 'ito@example.com', 27, 2, 2),
('渡辺翔太', 'watanabe@example.com', 35, 1, 2),
('山本彩', 'yamamoto@example.com', 26, 2, 2),
('中村直子', 'nakamura@example.com', 41, 2, 3),
('小林大輔', 'kobayashi@example.com', 33, 1, 4),
('加藤真由', 'kato@example.com', 30, 2, 5);

INSERT INTO reports (person_id, content) VALUES
(1, '本日は営業資料の作成と顧客対応を行いました。'),
(2, '新規顧客への提案内容を整理し、商談準備を進めました。'),
(3, '既存顧客へのフォロー連絡と見積内容の確認を行いました。'),
(4, '新機能の実装作業とコードレビュー対応を行いました。'),
(5, '画面レイアウトの修正と動作確認を実施しました。'),
(6, 'データベース設計の見直しとSQLの確認を行いました。'),
(7, '不具合の原因調査と修正対応を進めました。'),
(8, '経費精算の確認と月次処理の準備を行いました。'),
(9, '採用面談の日程調整と応募者対応を行いました。'),
(10, '社内システムの利用状況確認と問い合わせ対応を行いました。');

--Q4
UPDATE people
SET department_id = 1
WHERE person_id = 1;

UPDATE people
SET department_id = 2
WHERE person_id = 2;

UPDATE people
SET department_id = 3
WHERE person_id = 3;

UPDATE people
SET department_id = 4
WHERE person_id = 4;

UPDATE people
SET department_id = 5
WHERE person_id = 5;

--Q5
SELECT name, age
FROM people
WHERE gender = 1
ORDER BY age DESC;

--Q6
peopleテーブルの中から、
department_idカラムが「1」の条件に一致するレコードを取得し、
その中の name・email・age カラムの情報を created_at カラムの順番で並べて表示するSQL文です。
またcreated_at カラムの順番は（ASC）の昇順です。