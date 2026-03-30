CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    login_id VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    name VARCHAR(100) NOT NULL,
    authority VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    client VARCHAR(255),
    reception_date VARCHAR(50),
    project_limit VARCHAR(50),
    project_progress VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id) ON DELETE CASCADE,
    employee_id INT REFERENCES employees(employee_id) ON DELETE SET NULL,
    task_detail TEXT,
    task_limit VARCHAR(50),
    task_importance VARCHAR(50),
    task_progress VARCHAR(50),
    comment TEXT,
    editor INT
);

-- 追加する初期ユーザー（管理者）
INSERT INTO employees (login_id, password, name, authority) VALUES ('admin', 'password', '管理者', 'admin');
