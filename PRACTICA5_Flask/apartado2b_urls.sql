USE iroom;

CREATE TABLE urls (
    codigo VARCHAR(20) PRIMARY KEY,
    url VARCHAR(2048) NOT NULL
);

INSERT INTO urls (codigo, url) VALUES
('Git1', 'https://opensource.com/article/22/9/git-configuration-linux'),
('Flask1', 'https://realpython.com/flask-connexion-rest-api/'),
('Flask2', 'https://blog.logrocket.com/creating-python-rest-apis-flask-connexion-sqlalchemy/');