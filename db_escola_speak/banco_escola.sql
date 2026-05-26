drop database if exists db_banco_escola;
create database db_banco_escola;
use db_banco_escola;

create table aluno (
    id_aluno int auto_increment primary key,
    nome_aluno varchar(100) not null,
    data_nasc date not null,
    genero enum('f', 'm', 'outro') not null,
    data_cadastro date not null,
    email_aluno varchar(100) not null
);

create table curso (
    id_curso int auto_increment primary key,
    nome_curso varchar(50) not null,
    descricao varchar(100) not null,
    data_cadastro date not null,
    valor_curso decimal(7,2),
    carga_horaria varchar(20) not null default '0h'
);

create table professor (
    id_professor int auto_increment primary key,
    nome_professor varchar(100) not null,
    data_nasc date not null,
    genero enum('f', 'm', 'outro') not null,
    especialidade varchar(50) not null,
    salario decimal(8,2) not null,
    email_professor varchar(100) not null,
    telefone varchar(15) not null
);

create table matricula(
    id_matricula int auto_increment primary key,
    id_aluno int not null,
    id_curso int not null,
    data_matricula date not null,
    valor_matricula decimal(7,2) not null,
    status_matricula enum ('ativa', 'concluida', 'cancelada', 'trancada'),
    status_pagamento enum ('pago', 'pendente', 'em atraso'),

    foreign key (id_aluno)
    references aluno(id_aluno),

    foreign key (id_curso)
    references curso(id_curso)
);

create table turma (
    id_turma int auto_increment primary key,
    nome_turma varchar(50) not null,
    horario varchar(30) not null,
    sala varchar(20) not null,
    id_curso int not null,
    id_professor int not null,

    foreign key (id_curso)
    references curso(id_curso),

    foreign key (id_professor)
    references professor(id_professor)
);

create table pagamento (
    id_pagamento int auto_increment primary key,
    id_matricula int not null,
    valor_pago decimal(7,2) not null,
    data_pagamento date not null,
    forma_pagamento enum('pix', 'cartao', 'boleto', 'dinheiro') not null,

    foreign key (id_matricula)
    references matricula(id_matricula)
);

insert into aluno
(nome_aluno, data_nasc, genero, data_cadastro, email_aluno)
values
('Ana Souza', '2005-02-21', 'f', '2026-05-18', 'ana@email.com'),
('Arthur Andrade', '2000-07-15', 'm', '2025-03-27', 'arthur@email.com'),
('Beatriz Silva', '2007-03-22', 'f', '2026-07-02', 'bia@email.com'),
('Thalyson Pereira', '2004-03-14', 'm', '2026-02-22', 'thalyson@email.com');

insert into curso
(nome_curso, descricao, data_cadastro, valor_curso, carga_horaria)
values
('sql server', 'curso voltado para banco de dados', '2026-05-20', 1200.00, '40 horas'),
('java', 'curso de linguagem de programação java', '2026-05-20', 2300.00, '80 horas'),
('poo', 'curso de orientação a objetos', '2026-05-20', 500.00, '60 horas'),
('front-end', 'curso de html e css', '2026-05-20', 800.00, '90 horas'),
('angular', 'curso de framework', '2026-05-20', 1000.00, '50 horas');

insert into professor
(nome_professor, data_nasc, genero, especialidade, salario, email_professor, telefone)
values
('Carlos Henrique', '1985-04-12', 'm', 'banco de dados', 5500.00, 'carlos@email.com', '11999990001'),
('Fernanda Lima', '1990-08-25', 'f', 'front-end', 4800.00, 'fernanda@email.com', '11999990002'),
('Marcos Silva', '1982-11-03', 'm', 'java', 6200.00, 'marcos@email.com', '11999990003'),
('Juliana Souza', '1995-01-18', 'f', 'ui/ux', 4500.00, 'juliana@email.com', '11999990004'),
('Ricardo Alves', '1988-06-30', 'm', 'angular', 5300.00, 'ricardo@email.com', '11999990005');

alter table professor
add column estado_civil varchar(20);

update professor
set estado_civil = 'solteiro'
where id_professor = 1;

update professor
set estado_civil = 'solteira'
where id_professor = 2;

update professor
set estado_civil = 'casado'
where id_professor = 3;

update professor
set estado_civil = 'solteira'
where id_professor = 4;

update professor
set estado_civil = 'casado'
where id_professor = 5;

insert into matricula
(id_aluno, id_curso, data_matricula, valor_matricula,
status_matricula, status_pagamento)
values
(1, 1, '2026-05-22', 1200.00, 'ativa', 'pago'),
(2, 2, '2026-05-22', 2300.00, 'ativa', 'pendente'),
(3, 3, '2026-05-21', 1800.00, 'concluida', 'pago'),
(4, 4, '2026-05-20', 1500.00, 'cancelada', 'em atraso'),
(1, 5, '2026-05-19', 2100.00, 'ativa', 'pago');

insert into turma
(nome_turma, horario, sala, id_curso, id_professor)
values
('Java Noturno', '19:00 às 22:00', 'Sala 01', 2, 3),
('Front-end Manhã', '08:00 às 11:00', 'Sala 02', 4, 2),
('SQL Server Tarde', '13:00 às 16:00', 'Sala 03', 1, 1);

insert into pagamento
(id_matricula, valor_pago, data_pagamento, forma_pagamento)
values
(1, 1200.00, '2026-05-22', 'pix'),
(2, 1000.00, '2026-05-23', 'cartao'),
(3, 1800.00, '2026-05-24', 'boleto');

select * from aluno;
select * from curso;
select * from professor;
select * from matricula;
select * from turma;
select * from pagamento;

select * from matricula
where status_matricula = 'ativa';

select * from matricula
where id_curso = 3;