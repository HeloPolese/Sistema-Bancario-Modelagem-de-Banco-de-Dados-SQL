create database banco_financeiro;
use `banco_financeiro`;

drop table if exists Transacoes;
drop table if exists ClientesContas;
drop table if exists ClientesEnderecos;
drop table if exists AgenciasEnderecos;
drop table if exists Cartoes;
drop table if exists ContasCorrentes;
drop table if exists ContasPoupancas;
drop table if exists Contas;
drop table if exists Clientes;
drop table if exists Agencias;
drop table if exists Enderecos;


create table Enderecos(
id_endereco int unsigned not null auto_increment,
rua varchar(30),
numero int,
bairro varchar(30),
cidade varchar(30),
UF varchar(2),
cep varchar(10),
complemento varchar(30),
	constraint id_endereco_pk primary key (id_endereco)
)engine=innodb;


create table Agencias(
id_agencia int unsigned not null auto_increment,
numero_agencia int,
nome varchar(30),
	constraint id_agencia_pk primary key (id_agencia)
)engine=innodb;


create table Clientes(
id_cliente int unsigned not null auto_increment,
nome varchar(30),
cpf varchar(11) unique, -- nao permite cpfs iguais 
data_nascimento date,
telefone varchar(15),
	constraint id_cliente_pk primary key (id_cliente)
)engine=innodb;


create table AgenciasEnderecos(
id_agencia int unsigned not null,
id_endereco int unsigned not null,
	constraint id_agencia_enderecos_pk primary key (id_agencia,id_endereco),
	constraint id_agencia_fk foreign key (id_agencia)
		references Agencias (id_agencia),
	constraint id_endereco_fk foreign key (id_endereco)
		references Enderecos (id_endereco)
)engine=innodb;


create table ClientesEnderecos(
id_cliente int unsigned not null,
id_endereco int unsigned not null,
	constraint id_cliente_enderecos_pk primary key (id_cliente,id_endereco),
	constraint id_cliente_endereco_fk foreign key (id_cliente)
		references Clientes (id_cliente),
	constraint id_endereco_clientes_fk foreign key (id_endereco)
		references Enderecos (id_endereco)
)engine=innodb;



create table Contas(
id_conta int unsigned not null auto_increment,
numero_conta int,
saldo decimal(10,2),
data_abertura date,
id_agencia int unsigned not null,
	constraint id_contas_pk primary key (id_conta),
	constraint id_agencia_conta_fk foreign key (id_agencia)
		references Agencias (id_agencia)
)engine = innodb;

create table ClientesContas(
id_cliente int unsigned not null,
id_conta int unsigned not null,
data_vinculo date,
tipo_relacao varchar(30),
	constraint id_clientes_contas_pk primary key (id_cliente,id_conta),
	constraint id_cliente_fk foreign key (id_cliente)
		references Clientes (id_cliente),
	constraint id_conta_fk foreign key (id_conta)
		references Contas (id_conta)
)engine=innodb;

create table Transacoes(
id_transacao int unsigned not null auto_increment,
tipo varchar(30),
valor decimal(10,2),
data_transacao date,
id_conta_origem int unsigned not null,
id_conta_destino int unsigned not null,
	constraint id_transacao_pk primary key (id_transacao),
	constraint id_conta_origem_fk foreign key (id_conta_origem)
		references Contas (id_conta),
	constraint id_conta_destino_fk foreign key (id_conta_destino)
		references Contas (id_conta)
)engine=innodb;


create table Cartoes(
id_cartao int unsigned not null auto_increment,
id_conta int unsigned not null,
numero varchar(16),
validade date,

	constraint id_cartao_pk primary key (id_cartao),
	constraint id_conta_cartao_fk foreign key (id_conta)
		references Contas (id_conta)
)engine=innodb;



create table ContasCorrentes(
id_conta int unsigned not null,
limite int,
taxa_manutencao int,
	constraint id_conta_corrente_pk primary key (id_conta),
	constraint id_conta_Corrente_fk foreign key (id_conta)
		references Contas (id_conta)
)engine=innodb;


create table ContasPoupancas(
id_conta int unsigned not null,
rendimento int,
data_aniversario date,
	constraint id_conta_poupanca_pk primary key (id_conta),
	constraint id_conta_poupanca_fk foreign key (id_conta)
		references Contas (id_conta)
)engine=innodb;


-- INSERTS 

insert into Enderecos (rua, numero, bairro, cidade, UF, cep, complemento) values
('Rua A', 10, 'Centro', 'Linhares', 'ES', '29900000', 'Casa'),
('Rua B', 20, 'Centro', 'Linhares', 'ES', '29900001', 'Apto'),
('Rua C', 30, 'Bairro 1', 'Vitória', 'ES', '29000000', 'Casa'),
('Rua D', 40, 'Bairro 2', 'Vitória', 'ES', '29000001', 'Apto'),
('Rua E', 50, 'Centro', 'Serra', 'ES', '29100000', 'Casa'),
('Rua F', 60, 'Centro', 'Serra', 'ES', '29100001', 'Apto'),
('Rua G', 70, 'Bairro 3', 'Cariacica', 'ES', '29150000', 'Casa'),
('Rua H', 80, 'Bairro 4', 'Cariacica', 'ES', '29150001', 'Apto'),
('Rua I', 90, 'Centro', 'Vila Velha', 'ES', '29100002', 'Casa'),
('Rua J', 100, 'Centro', 'Vila Velha', 'ES', '29100003', 'Apto'),
('Rua K', 110, 'Bairro 5', 'Linhares', 'ES', '29900002', 'Casa'),
('Rua L', 120, 'Bairro 6', 'Linhares', 'ES', '29900003', 'Apto'),
('Rua M', 130, 'Centro', 'Vitória', 'ES', '29000002', 'Casa'),
('Rua N', 140, 'Centro', 'Vitória', 'ES', '29000003', 'Apto'),
('Rua O', 150, 'Bairro 7', 'Serra', 'ES', '29100004', 'Casa'),
('Rua P', 160, 'Bairro 8', 'Serra', 'ES', '29100005', 'Apto'),
('Rua Q', 170, 'Centro', 'Cariacica', 'ES', '29150002', 'Casa'),
('Rua R', 180, 'Centro', 'Cariacica', 'ES', '29150003', 'Apto'),
('Rua S', 190, 'Bairro 9', 'Vila Velha', 'ES', '29100006', 'Casa'),
('Rua T', 200, 'Bairro 10', 'Vila Velha', 'ES', '29100007', 'Apto');

insert into Agencias (numero_agencia, nome) values
(1001,'Agencia Centro'),(1002,'Agencia Norte'),(1003,'Agencia Sul'),
(1004,'Agencia Leste'),(1005,'Agencia Oeste'),(1006,'Agencia A'),
(1007,'Agencia B'),(1008,'Agencia C'),(1009,'Agencia D'),
(1010,'Agencia E'),(1011,'Agencia F'),(1012,'Agencia G'),
(1013,'Agencia H'),(1014,'Agencia I'),(1015,'Agencia J'),
(1016,'Agencia K'),(1017,'Agencia L'),(1018,'Agencia M'),
(1019,'Agencia N'),(1020,'Agencia O');


insert into Clientes (nome, cpf, data_nascimento, telefone) values
('Ana','11111111101','2000-01-01','2799990001'),
('Bruno','11111111102','1999-02-02','2799990002'),
('Carlos','11111111103','1998-03-03','2799990003'),
('Daniela','11111111104','1997-04-04','2799990004'),
('Eduardo','11111111105','1996-05-05','2799990005'),
('Fernanda','11111111106','1995-06-06','2799990006'),
('Gabriel','11111111107','1994-07-07','2799990007'),
('Helena','11111111108','1993-08-08','2799990008'),
('Igor','11111111109','1992-09-09','2799990009'),
('Juliana','11111111110','1991-10-10','2799990010'),
('Lucas','11111111111','1990-11-11','2799990011'),
('Marina','11111111112','1989-12-12','2799990012'),
('Nicolas','11111111113','1988-01-13','2799990013'),
('Olivia','11111111114','1987-02-14','2799990014'),
('Paulo','11111111115','1986-03-15','2799990015'),
('Renata','11111111116','1985-04-16','2799990016'),
('Sergio','11111111117','1984-05-17','2799990017'),
('Tatiane','11111111118','1983-06-18','2799990018'),
('Ursula','11111111119','1982-07-19','2799990019'),
('Victor','11111111120','1981-08-20','2799990020');



insert into ClientesEnderecos values
(1,1),(1,2),(2,3),(3,4),(4,5),(5,6),(6,7),(7,8),(8,9),(9,10),
(10,11),(11,12),(12,13),(13,14),(14,15),(15,16),(16,17),(17,18),(18,19),(19,20);


insert into AgenciasEnderecos values
(1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9),(10,10),
(11,11),(12,12),(13,13),(14,14),(15,15),(16,16),(17,17),(18,18),(19,19),(20,20);



insert into Contas (numero_conta, saldo, data_abertura, id_agencia) values
(2001,1000,'2024-01-01',1),(2002,2000,'2024-01-02',2),
(2003,1500,'2024-01-03',3),(2004,3000,'2024-01-04',4),
(2005,2500,'2024-01-05',5),(2006,1200,'2024-01-06',6),
(2007,800,'2024-01-07',7),(2008,900,'2024-01-08',8),
(2009,1100,'2024-01-09',9),(2010,500,'2024-01-10',10),
(2011,700,'2024-01-11',11),(2012,1300,'2024-01-12',12),
(2013,1700,'2024-01-13',13),(2014,2100,'2024-01-14',14),
(2015,2600,'2024-01-15',15),(2016,300,'2024-01-16',16),
(2017,450,'2024-01-17',17),(2018,600,'2024-01-18',18),
(2019,750,'2024-01-19',19),(2020,950,'2024-01-20',20);



insert into ClientesContas values
(1,1,'2024-01-01','titular'),
(2,2,'2024-01-02','titular'),
(3,3,'2024-01-03','titular'),
(4,4,'2024-01-04','titular'),
(5,5,'2024-01-05','titular'),
(6,6,'2024-01-06','titular'),
(7,7,'2024-01-07','titular'),
(8,8,'2024-01-08','titular'),
(9,9,'2024-01-09','titular'),
(10,10,'2024-01-10','titular'),
(11,11,'2024-01-11','titular'),
(12,12,'2024-01-12','titular'),
(13,13,'2024-01-13','titular'),
(14,14,'2024-01-14','titular'),
(15,15,'2024-01-15','titular'),
(16,16,'2024-01-16','titular'),
(17,17,'2024-01-17','titular'),
(18,18,'2024-01-18','titular'),
(19,19,'2024-01-19','titular'),
(20,20,'2024-01-20','titular');


insert into Transacoes (tipo,valor,data_transacao,id_conta_origem,id_conta_destino) values
('transferencia',100,'2024-02-01',1,2),
('transferencia',200,'2024-02-02',2,3),
('transferencia',150,'2024-02-03',3,4),
('transferencia',300,'2024-02-04',4,5),
('transferencia',250,'2024-02-05',5,6),
('transferencia',120,'2024-02-06',6,7),
('transferencia',80,'2024-02-07',7,8),
('transferencia',90,'2024-02-08',8,9),
('transferencia',110,'2024-02-09',9,10),
('transferencia',50,'2024-02-10',10,11),
('transferencia',70,'2024-02-11',11,12),
('transferencia',130,'2024-02-12',12,13),
('transferencia',170,'2024-02-13',13,14),
('transferencia',210,'2024-02-14',14,15),
('transferencia',260,'2024-02-15',15,16),
('transferencia',300,'2024-02-16',16,17),
('transferencia',450,'2024-02-17',17,18),
('transferencia',600,'2024-02-18',18,19),
('transferencia',750,'2024-02-19',19,20),
('transferencia',950,'2024-02-20',20,1);


insert into Cartoes (id_conta,numero,validade) values
(1,'1111222233330001','2028-01-01'),
(2,'1111222233330002','2028-01-01'),
(3,'1111222233330003','2028-01-01'),
(4,'1111222233330004','2028-01-01'),
(5,'1111222233330005','2028-01-01'),
(6,'1111222233330006','2028-01-01'),
(7,'1111222233330007','2028-01-01'),
(8,'1111222233330008','2028-01-01'),
(9,'1111222233330009','2028-01-01'),
(10,'1111222233330010','2028-01-01'),
(11,'1111222233330011','2028-01-01'),
(12,'1111222233330012','2028-01-01'),
(13,'1111222233330013','2028-01-01'),
(14,'1111222233330014','2028-01-01'),
(15,'1111222233330015','2028-01-01'),
(16,'1111222233330016','2028-01-01'),
(17,'1111222233330017','2028-01-01'),
(18,'1111222233330018','2028-01-01'),
(19,'1111222233330019','2028-01-01'),
(20,'1111222233330020','2028-01-01');

