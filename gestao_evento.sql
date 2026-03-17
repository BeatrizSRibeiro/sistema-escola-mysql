create database gestao_eventos;
use gestao_eventos;

create table endereco(
id_endereco int primary key auto_increment not null,
estado varchar(100) not null,
cidade varchar(100) not null,
rua varchar(100) not null,
numero int not null,
CEP char(8) not null
);


create table evento(
id_evento int primary key auto_increment,
nome varchar(100) not null,
data_evento date,
horario time,
id_endereco int,
capacidade int not null,
descricao varchar(350),

constraint fk_endereco foreign key(id_endereco) references endereco(id_endereco) on delete cascade
);

create table participante(
id_part int primary key auto_increment,
nome varchar(100) not null,
telefone varchar(15) not null unique,
email varchar(100) not null unique
);

create table inscricao(
id_insc int primary key auto_increment,
id_evento int not null,
id_part int not null,
unique (id_evento, id_part),
data_inscricao datetime default current_timestamp,
status enum('pendente','confirmada','cancelada')
default'pendente',

constraint fk_evento foreign key(id_evento) references evento(id_evento) on delete cascade,
constraint fk_part foreign key(id_part) references participante(id_part) on delete cascade

);

select*from evento;
select*from participante;
select*from inscricao;

select p.*, e.* from inscricao i join participante p on i.id_part = p.id_part
join evento e on i.id_evento = e.id_evento;
