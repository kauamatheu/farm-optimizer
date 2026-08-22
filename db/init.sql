CREATE TABLE IF NOT EXISTS sagas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(120) NOT NULL,
  cooldown_minutos INT NOT NULL DEFAULT 30,
  categoria ENUM('standard','daily','bardock') NOT NULL DEFAULT 'standard',
  ativo BOOLEAN NOT NULL DEFAULT TRUE,
  selecionada BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS saga_npcs (
  id INT AUTO_INCREMENT PRIMARY KEY,
  saga_id INT NOT NULL,
  nome VARCHAR(120) NOT NULL,
  tp_milhoes DECIMAL(18,3) NOT NULL DEFAULT 0,
  money_mil DECIMAL(18,3) NOT NULL DEFAULT 0,
  xp_mil DECIMAL(18,3) NOT NULL DEFAULT 0,
  ordem INT NOT NULL DEFAULT 0,
  FOREIGN KEY (saga_id) REFERENCES sagas(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS boosters (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(120) NOT NULL,
  afeta_tp BOOLEAN NOT NULL DEFAULT FALSE,
  afeta_money BOOLEAN NOT NULL DEFAULT FALSE,
  afeta_xp BOOLEAN NOT NULL DEFAULT FALSE,
  percentual DECIMAL(8,2) NOT NULL,
  ativo BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nick VARCHAR(64) NOT NULL UNIQUE,
  ativo BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS player_config (
  user_id INT PRIMARY KEY,
  rank_percent DECIMAL(8,2) NOT NULL DEFAULT 0,
  vip_percent DECIMAL(8,2) NOT NULL DEFAULT 0,
  clan_percent DECIMAL(8,2) NOT NULL DEFAULT 0,
  prestigio INT NOT NULL DEFAULT 0,
  horas_farm_dia DECIMAL(5,2) NOT NULL DEFAULT 8,
  bardock_execucoes_dia INT NOT NULL DEFAULT 3,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS player_boosters (
  user_id INT NOT NULL, booster_id INT NOT NULL, ativo BOOLEAN NOT NULL DEFAULT FALSE,
  PRIMARY KEY (user_id, booster_id),
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (booster_id) REFERENCES boosters(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS player_saga_selection (
  user_id INT NOT NULL, saga_id INT NOT NULL, selecionada BOOLEAN NOT NULL DEFAULT FALSE,
  PRIMARY KEY (user_id, saga_id),
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (saga_id) REFERENCES sagas(id) ON DELETE CASCADE
) ENGINE=InnoDB;

INSERT INTO users (nick) VALUES
('Mouse_Dirty'),('Gokachu'),('xcviniee'),('kauamatheussc')
ON DUPLICATE KEY UPDATE nick=VALUES(nick);

INSERT INTO player_config (user_id, rank_percent, vip_percent, clan_percent, prestigio, horas_farm_dia, bardock_execucoes_dia)
SELECT id,0,0,0,0,8,3 FROM users
ON DUPLICATE KEY UPDATE user_id=VALUES(user_id);

INSERT INTO boosters (nome, afeta_tp, afeta_money, afeta_xp, percentual, ativo) VALUES
('Booster TP 200%',1,0,0,200,0),
('Booster TP 300%',1,0,0,300,0),
('Booster Money 200%',0,1,0,200,0),
('Booster Money 300%',0,1,0,300,0),
('Booster XP 200%',0,0,1,200,0),
('Booster XP 300%',0,0,1,300,0),
('Booster TP 400%',1,0,0,400,0),
('Booster Money 400%',0,1,0,400,0),
('Booster XP 400%',0,0,1,400,0);


INSERT INTO sagas (id,nome,cooldown_minutos,categoria) VALUES (1,'Saga Grande Torneio',30,'standard');
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 1',375.000,17.000,57.000,1);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'Npc 2',375.000,17.000,57.000,2);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 3',375.000,17.000,57.000,3);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 4',375.000,17.000,57.000,4);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 5',375.000,17.000,57.000,5);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 6',375.000,17.000,57.000,6);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 7',400.000,17.000,65.000,7);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 8',400.000,17.000,65.000,8);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 9',400.000,17.000,65.000,9);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 10',425.000,17.000,65.000,10);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 11',425.000,17.000,65.000,11);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 12',425.000,17.000,65.000,12);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 13',425.000,17.000,65.000,13);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 14',425.000,17.000,65.000,14);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 15',425.000,17.000,65.000,15);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 16',450.000,17.000,85.000,16);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 17',450.000,17.000,85.000,17);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 18',450.000,17.000,85.000,18);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 19',475.000,17.000,85.000,19);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 20',475.000,17.000,85.000,20);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 21',475.000,17.000,85.000,21);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 22',500.000,17.000,100.000,22);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 23',500.000,17.000,100.000,23);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 24',500.000,17.000,100.000,24);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 25',500.000,17.000,100.000,25);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 26',500.000,17.000,100.000,26);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 27',500.000,17.000,100.000,27);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 28',525.000,17.000,125.000,28);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 29',525.000,17.000,125.000,29);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 30',525.000,17.000,125.000,30);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 31',525.000,17.000,125.000,31);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 32',550.000,17.000,125.000,32);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 33',550.000,17.000,125.000,33);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 34',575.000,17.000,140.000,34);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 35',575.000,17.000,140.000,35);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 36',575.000,17.000,140.000,36);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 37',600.000,17.000,150.000,37);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 38',600.000,17.000,150.000,38);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 39',600.000,17.000,150.000,39);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 40',625.000,17.000,175.000,40);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 41',625.000,17.000,175.000,41);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 42',625.000,17.000,175.000,42);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 43',625.000,17.000,175.000,43);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 44',625.000,17.000,175.000,44);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 45',625.000,17.000,175.000,45);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 46',650.000,17.000,175.000,46);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 47',650.000,17.000,175.000,47);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (1,'NPC 48',650.000,17.000,175.000,48);
INSERT INTO sagas (id,nome,cooldown_minutos,categoria) VALUES (2,'Saga Boo',30,'standard');
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 1',650.000,20.000,200.000,1);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'Npc 2',650.000,20.000,200.000,2);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 3',650.000,20.000,200.000,3);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 4',650.000,20.000,200.000,4);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 5',650.000,20.000,200.000,5);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 6',650.000,20.000,200.000,6);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 7',700.000,20.000,250.000,7);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 8',700.000,20.000,250.000,8);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 9',700.000,20.000,250.000,9);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 10',750.000,25.000,275.000,10);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 11',750.000,25.000,275.000,11);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 12',750.000,25.000,275.000,12);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 13',750.000,25.000,275.000,13);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 14',750.000,25.000,275.000,14);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 15',750.000,25.000,275.000,15);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 16',750.000,25.000,275.000,16);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 17',800.000,25.000,275.000,17);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 18',800.000,25.000,275.000,18);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 19',800.000,25.000,300.000,19);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 20',800.000,25.000,300.000,20);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 21',800.000,25.000,300.000,21);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 22',800.000,25.000,350.000,22);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 23',850.000,25.000,350.000,23);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 24',850.000,25.000,350.000,24);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 25',900.000,25.000,350.000,25);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 26',900.000,25.000,350.000,26);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 27',900.000,25.000,350.000,27);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 28',900.000,25.000,350.000,28);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 29',900.000,25.000,350.000,29);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 30',900.000,25.000,350.000,30);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 31',950.000,30.000,400.000,31);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 32',950.000,30.000,400.000,32);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 33',950.000,30.000,400.000,33);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 34',950.000,30.000,400.000,34);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 35',950.000,30.000,400.000,35);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 36',950.000,30.000,400.000,36);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 37',950.000,30.000,400.000,37);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 38',950.000,30.000,400.000,38);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 39',975.000,30.000,400.000,39);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 40',975.000,30.000,400.000,40);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 41',975.000,30.000,400.000,41);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 42',975.000,30.000,400.000,42);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 43',975.000,30.000,450.000,43);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 44',975.000,30.000,450.000,44);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 45',975.000,30.000,450.000,45);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 46',975.000,30.000,450.000,46);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 47',975.000,30.000,450.000,47);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 48',975.000,30.000,450.000,48);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 49',1000.000,30.000,450.000,49);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 50',1000.000,30.000,450.000,50);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 51',1000.000,30.000,450.000,51);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 52',1000.000,30.000,450.000,52);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (2,'NPC 53',1000.000,30.000,450.000,53);
INSERT INTO sagas (id,nome,cooldown_minutos,categoria) VALUES (3,'Saga Batalha dos Deuses',30,'standard');
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 1',1000.000,30.000,450.000,1);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'Npc 2',1000.000,30.000,450.000,2);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 3',1000.000,30.000,450.000,3);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 4',1000.000,35.000,500.000,4);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 5',1000.000,35.000,500.000,5);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 6',1000.000,35.000,500.000,6);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 7',1000.000,35.000,500.000,7);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 8',1000.000,35.000,500.000,8);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 9',1000.000,35.000,500.000,9);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 10',1000.000,35.000,500.000,10);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 11',1000.000,35.000,500.000,11);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 12',1000.000,35.000,500.000,12);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 13',1000.000,35.000,500.000,13);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 14',1000.000,35.000,500.000,14);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 15',1000.000,35.000,500.000,15);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 16',1000.000,40.000,600.000,16);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 17',1000.000,40.000,600.000,17);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 18',1000.000,40.000,600.000,18);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 19',1000.000,40.000,600.000,19);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 20',1000.000,40.000,600.000,20);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 21',1000.000,40.000,600.000,21);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 22',1250.000,45.000,650.000,22);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 23',1250.000,45.000,650.000,23);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 24',1250.000,45.000,650.000,24);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 25',1250.000,45.000,650.000,25);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 26',1250.000,45.000,650.000,26);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 27',1250.000,45.000,650.000,27);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 28',1250.000,45.000,650.000,28);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 29',1250.000,45.000,650.000,29);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 30',1250.000,45.000,650.000,30);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 31',1250.000,45.000,650.000,31);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 32',1250.000,45.000,650.000,32);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 33',1250.000,45.000,650.000,33);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 34',1500.000,50.000,700.000,34);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 35',1500.000,50.000,700.000,35);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 36',1500.000,50.000,700.000,36);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 37',1500.000,50.000,700.000,37);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 38',1500.000,50.000,700.000,38);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 39',1500.000,50.000,700.000,39);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 40',1500.000,50.000,700.000,40);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 41',1500.000,50.000,700.000,41);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 42',1500.000,50.000,700.000,42);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 43',1500.000,50.000,700.000,43);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 44',1750.000,75.000,800.000,44);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 45',1750.000,75.000,800.000,45);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 46',1750.000,75.000,800.000,46);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 47',2000.000,75.000,900.000,47);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 48',2000.000,75.000,900.000,48);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 49',2000.000,75.000,900.000,49);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (3,'NPC 50',2000.000,75.000,900.000,50);
INSERT INTO sagas (id,nome,cooldown_minutos,categoria) VALUES (4,'Saga Torneio Uni.6',30,'standard');
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 1',2000.000,75.000,900.000,1);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'Npc 2',2000.000,75.000,900.000,2);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 3',2000.000,75.000,900.000,3);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 4',2000.000,75.000,900.000,4);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 5',2000.000,75.000,900.000,5);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 6',2000.000,75.000,900.000,6);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 7',2000.000,75.000,900.000,7);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 8',2000.000,75.000,900.000,8);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 9',2000.000,75.000,900.000,9);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 10',2300.000,100.000,1000.000,10);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 11',2300.000,100.000,1000.000,11);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 12',2300.000,100.000,1000.000,12);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 13',2300.000,100.000,1000.000,13);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 14',2300.000,100.000,1000.000,14);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 15',2300.000,100.000,1000.000,15);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 16',2300.000,100.000,1000.000,16);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 17',2300.000,100.000,1000.000,17);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 18',2300.000,100.000,1000.000,18);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 19',2300.000,100.000,1000.000,19);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 20',2300.000,100.000,1000.000,20);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 21',2300.000,100.000,1000.000,21);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 22',2300.000,100.000,1000.000,22);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 23',2300.000,100.000,1000.000,23);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 24',2300.000,100.000,1000.000,24);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 25',2300.000,100.000,1000.000,25);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 26',2300.000,100.000,1000.000,26);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 27',2300.000,100.000,1000.000,27);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 28',2300.000,100.000,1000.000,28);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 29',2300.000,100.000,1000.000,29);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (4,'NPC 30',2300.000,100.000,1000.000,30);
INSERT INTO sagas (id,nome,cooldown_minutos,categoria) VALUES (5,'Saga Black',30,'standard');
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 1',2300.000,100.000,1000.000,1);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'Npc 2',2300.000,100.000,1000.000,2);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 3',2300.000,100.000,1000.000,3);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 4',2300.000,100.000,1000.000,4);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 5',2300.000,100.000,1000.000,5);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 6',2300.000,100.000,1000.000,6);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 7',2300.000,100.000,1000.000,7);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 8',2300.000,100.000,1000.000,8);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 9',2300.000,100.000,1000.000,9);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 10',2300.000,100.000,1000.000,10);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 11',2300.000,100.000,1000.000,11);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 12',2300.000,100.000,1000.000,12);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 13',2300.000,100.000,1000.000,13);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 14',2300.000,100.000,1000.000,14);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 15',2300.000,100.000,1000.000,15);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 16',2300.000,100.000,1000.000,16);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 17',2300.000,100.000,1000.000,17);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 18',2300.000,100.000,1000.000,18);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 19',2300.000,100.000,1000.000,19);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 20',2300.000,100.000,1000.000,20);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 21',2300.000,100.000,1000.000,21);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 22',2300.000,100.000,1000.000,22);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 23',2300.000,100.000,1000.000,23);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 24',2300.000,100.000,1000.000,24);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 25',2300.000,100.000,1000.000,25);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 26',2300.000,100.000,1000.000,26);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 27',2300.000,100.000,1000.000,27);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 28',2300.000,100.000,1000.000,28);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 29',2300.000,100.000,1000.000,29);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 30',2300.000,100.000,1000.000,30);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 31',2300.000,100.000,1000.000,31);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 32',2300.000,100.000,1000.000,32);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (5,'NPC 33',2300.000,100.000,1000.000,33);
INSERT INTO sagas (id,nome,cooldown_minutos,categoria) VALUES (6,'Saga Torneio do Poder',30,'standard');
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 1',2500.000,150.000,1500.000,1);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'Npc 2',2500.000,150.000,1500.000,2);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 3',2500.000,150.000,1500.000,3);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 4',2500.000,150.000,1500.000,4);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 5',2500.000,150.000,1500.000,5);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 6',2500.000,150.000,1500.000,6);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 7',2500.000,150.000,1500.000,7);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 8',2500.000,150.000,1500.000,8);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 9',2500.000,150.000,1500.000,9);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 10',2500.000,150.000,1500.000,10);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 11',2500.000,150.000,1500.000,11);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 12',2500.000,150.000,1500.000,12);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 13',2500.000,180.000,1800.000,13);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 14',2500.000,180.000,1800.000,14);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 15',2500.000,180.000,1800.000,15);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 16',2500.000,180.000,1800.000,16);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 17',2500.000,180.000,1800.000,17);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 18',2500.000,180.000,1800.000,18);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 19',2500.000,180.000,1800.000,19);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 20',2500.000,180.000,1800.000,20);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 21',2500.000,180.000,1800.000,21);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 22',2500.000,180.000,1800.000,22);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 23',2500.000,180.000,1800.000,23);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 24',2500.000,180.000,1800.000,24);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 25',2500.000,180.000,1800.000,25);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 26',2500.000,180.000,1800.000,26);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 27',2500.000,180.000,1800.000,27);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 28',2500.000,180.000,1800.000,28);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 29',2500.000,180.000,1800.000,29);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 30',2500.000,180.000,1800.000,30);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 31',2500.000,180.000,1800.000,31);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 32',2500.000,180.000,1800.000,32);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 33',2500.000,180.000,1800.000,33);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 34',2500.000,180.000,1800.000,34);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 35',2500.000,180.000,1800.000,35);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 36',2500.000,180.000,1800.000,36);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 37',2500.000,180.000,1800.000,37);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 38',2500.000,180.000,1800.000,38);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 39',2500.000,180.000,1800.000,39);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 40',2500.000,180.000,1800.000,40);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 41',2500.000,180.000,1800.000,41);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 42',2500.000,180.000,1800.000,42);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 43',2800.000,200.000,2000.000,43);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 44',2800.000,200.000,2000.000,44);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 45',2800.000,200.000,2000.000,45);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 46',2800.000,200.000,2000.000,46);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 47',2800.000,200.000,2000.000,47);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 48',2800.000,200.000,2000.000,48);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 49',2800.000,200.000,2000.000,49);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 50',2800.000,200.000,2000.000,50);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 51',2800.000,200.000,2000.000,51);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 52',2800.000,200.000,2000.000,52);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 53',2800.000,200.000,2000.000,53);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 54',2800.000,200.000,2000.000,54);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 55',2800.000,200.000,2000.000,55);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 56',2800.000,200.000,2000.000,56);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 57',2800.000,200.000,2000.000,57);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 58',2800.000,200.000,2000.000,58);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 59',2800.000,200.000,2000.000,59);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 60',2800.000,200.000,2000.000,60);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 61',3000.000,250.000,3000.000,61);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 62',3000.000,250.000,3000.000,62);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 63',3000.000,250.000,3000.000,63);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 64',3000.000,250.000,3000.000,64);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (6,'NPC 65',3000.000,250.000,3000.000,65);
INSERT INTO sagas (id,nome,cooldown_minutos,categoria) VALUES (7,'Saga Granolah',30,'standard');
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 1',3000.000,250.000,3000.000,1);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'Npc 2',3000.000,250.000,3000.000,2);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 3',3000.000,250.000,3000.000,3);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 4',3000.000,250.000,3000.000,4);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 5',3000.000,250.000,3000.000,5);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 6',3000.000,250.000,3000.000,6);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 7',3500.000,300.000,3000.000,7);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 8',3500.000,300.000,3000.000,8);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 9',3500.000,300.000,3000.000,9);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 10',3500.000,300.000,3000.000,10);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 11',3500.000,300.000,3000.000,11);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 12',3500.000,300.000,3000.000,12);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 13',3500.000,300.000,3000.000,13);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 14',3500.000,300.000,3000.000,14);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 15',3500.000,300.000,3000.000,15);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 16',3500.000,300.000,3000.000,16);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 17',3500.000,300.000,3000.000,17);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 18',3500.000,300.000,3000.000,18);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 19',4000.000,300.000,3000.000,19);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 20',4000.000,300.000,3000.000,20);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 21',4000.000,300.000,3000.000,21);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 22',4000.000,300.000,3000.000,22);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 23',4000.000,300.000,3000.000,23);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 24',4000.000,300.000,3000.000,24);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 25',4000.000,300.000,3000.000,25);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 26',4000.000,300.000,3000.000,26);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 27',4000.000,300.000,3000.000,27);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 28',4000.000,300.000,3000.000,28);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 29',4000.000,300.000,3000.000,29);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 30',4000.000,300.000,3000.000,30);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 31',4000.000,300.000,3000.000,31);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (7,'NPC 32',4000.000,300.000,3000.000,32);
INSERT INTO sagas (id,nome,cooldown_minutos,categoria) VALUES (8,'Desafio Broly',1440,'daily');
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (8,'Desafio Broly',100000.000,3000.000,3000.000,1);
INSERT INTO sagas (id,nome,cooldown_minutos,categoria) VALUES (9,'Desafio Jiren',1440,'daily');
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (9,'Desafio Jiren',200000.000,5000.000,5000.000,1);
INSERT INTO sagas (id,nome,cooldown_minutos,categoria) VALUES (10,'Desafio Moro',1440,'daily');
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (10,'Desafio Moro',300000.000,8000.000,8000.000,1);
INSERT INTO sagas (id,nome,cooldown_minutos,categoria) VALUES (11,'Desafio Zeno',1440,'daily');
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (11,'Desafio Zeno',400000.000,12000.000,12000.000,1);
INSERT INTO sagas (id,nome,cooldown_minutos,categoria) VALUES (12,'DLC Bardock',480,'bardock');
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 1',5000.000,15.000,50.000,1);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'Npc 2',5000.000,15.000,50.000,2);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 3',5000.000,15.000,50.000,3);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 4',5000.000,15.000,50.000,4);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 5',5000.000,15.000,50.000,5);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 6',5000.000,15.000,50.000,6);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 7',5000.000,15.000,50.000,7);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 8',5000.000,15.000,50.000,8);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 9',10000.000,15.000,75.000,9);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 10',10000.000,15.000,75.000,10);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 11',10000.000,15.000,75.000,11);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 12',10000.000,15.000,75.000,12);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 13',10000.000,15.000,75.000,13);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 14',10000.000,15.000,75.000,14);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 15',10000.000,15.000,75.000,15);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 16',10000.000,15.000,75.000,16);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 17',10000.000,15.000,75.000,17);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 18',10000.000,15.000,75.000,18);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 19',10000.000,15.000,75.000,19);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 20',10000.000,15.000,75.000,20);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 21',10000.000,15.000,75.000,21);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 22',10000.000,15.000,75.000,22);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 23',10000.000,15.000,75.000,23);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 24',10000.000,15.000,75.000,24);
INSERT INTO saga_npcs (saga_id,nome,tp_milhoes,money_mil,xp_mil,ordem) VALUES (12,'NPC 25',10000.000,15.000,75.000,25);


-- Cada jogador começa com os mesmos boosters disponíveis, mas a ativação é individual.
INSERT INTO player_boosters (user_id, booster_id, ativo)
SELECT u.id, b.id, 0 FROM users u CROSS JOIN boosters b
ON DUPLICATE KEY UPDATE user_id=VALUES(user_id);

-- Cada jogador começa sem nenhuma saga selecionada.
INSERT INTO player_saga_selection (user_id, saga_id, selecionada)
SELECT u.id, s.id, 0 FROM users u CROSS JOIN sagas s
ON DUPLICATE KEY UPDATE user_id=VALUES(user_id);
