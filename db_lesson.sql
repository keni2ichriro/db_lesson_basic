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

CREATE TABLE departments (
    department_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
