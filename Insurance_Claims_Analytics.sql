DROP DATABASE IF EXISTS Insurance_Claims_Analytics;
CREATE DATABASE Insurance_Claims_Analytics;

USE Insurance_Claims_Analytics;

CREATE TABLE PolicyHolders (
    policyholder_id INT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    city VARCHAR(50),
    policy_type VARCHAR(50)
);

CREATE TABLE Policies (
    policy_id INT PRIMARY KEY,
    policyholder_id INT,
    start_date DATE,
    end_date DATE,
    premium_amount DECIMAL(10,2),
    coverage_amount DECIMAL(10,2),
    FOREIGN KEY (policyholder_id) REFERENCES PolicyHolders(policyholder_id)
);

CREATE TABLE Agents (
    agent_id INT PRIMARY KEY,
    name VARCHAR(100),
    region VARCHAR(50),
    experience_years INT
);

CREATE TABLE Claims (
    claim_id INT PRIMARY KEY,
    policy_id INT,
    agent_id INT,
    claim_date DATE,
    claim_amount DECIMAL(10,2),
    claim_status VARCHAR(20),
    approval_date DATE,
    FOREIGN KEY (policy_id) REFERENCES Policies(policy_id),
    FOREIGN KEY (agent_id) REFERENCES Agents(agent_id)
);

-- PolicyHolders
INSERT INTO PolicyHolders VALUES
(1, 'Amit Sharma', 35, 'Male', 'Delhi', 'Health'),
(2, 'Priya Singh', 29, 'Female', 'Mumbai', 'Auto'),
(3, 'Ravi Verma', 42, 'Male', 'Pune', 'Property'),
(4, 'Neha Patel', 31, 'Female', 'Delhi', 'Health'),
(5, 'Rajesh Nair', 50, 'Male', 'Chennai', 'Auto');

-- Agents
INSERT INTO Agents VALUES
(101, 'Suman Rao', 'Delhi', 5),
(102, 'Arun Mehta', 'Mumbai', 8),
(103, 'Kiran Das', 'Pune', 6),
(104, 'Deepa Roy', 'Chennai', 4);

-- Policies
INSERT INTO Policies VALUES
(201, 1, '2023-01-01', '2024-01-01', 15000, 500000),
(202, 2, '2023-02-10', '2024-02-10', 10000, 400000),
(203, 3, '2023-03-15', '2024-03-15', 20000, 700000),
(204, 4, '2023-04-20', '2024-04-20', 12000, 300000),
(205, 5, '2023-05-05', '2024-05-05', 11000, 450000);

-- Claims
INSERT INTO Claims VALUES
(301, 201, 101, '2023-07-15', 100000, 'Approved', '2023-07-25'),
(302, 202, 102, '2023-08-02', 200000, 'Rejected', NULL),
(303, 203, 103, '2023-09-10', 150000, 'Approved', '2023-09-20'),
(304, 204, 104, '2023-09-25', 80000, 'Pending', NULL),
(305, 205, 102, '2023-10-01', 250000, 'Approved', '2023-10-12');


SELECT ph.policy_type, SUM(c.claim_amount) AS total_claimed
FROM Claims c
JOIN Policies p ON c.policy_id = p.policy_id
JOIN PolicyHolders ph ON p.policyholder_id = ph.policyholder_id
GROUP BY ph.policy_type
ORDER BY total_claimed DESC;

SELECT a.name AS agent_name,
       COUNT(*) AS total_claims,
       SUM(c.claim_status = 'Approved') AS approved_claims,
       ROUND(SUM(c.claim_status = 'Approved') * 100.0 / COUNT(*),2) AS approval_rate
FROM Claims c
JOIN Agents a ON c.agent_id = a.agent_id
GROUP BY a.name
ORDER BY approval_rate DESC;

SELECT ph.city, ROUND(AVG(c.claim_amount),2) AS avg_claim_amount
FROM Claims c
JOIN Policies p ON c.policy_id = p.policy_id
JOIN PolicyHolders ph ON p.policyholder_id = ph.policyholder_id
GROUP BY ph.city
ORDER BY avg_claim_amount DESC;


