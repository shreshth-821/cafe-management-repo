create database if not exists workers;

use workers;

create table if not exists admins(
    id int primary key not null auto_increment,
    Name text not null,
    DOB date not null,
    gender enum('male','female','other') not null,
    branch text not null,
    username text unique not null,
    hash_password text not null
);

create table if not exists managers(
    id int primary key not null auto_increment,
    Name text not null,
    DOB date not null,
    gender enum('male','female','other') not null,
    branch text unique not null,
    username text unique not null,
    hash_password text not null
);

create table if not exists employees(
    id int primary key not null auto_increment,
    Name text not null,
    DOB date not null,
    gender enum('male','female','other') not null,
    branch text not null,
    role text not null,
    username text unique not null,
    hash_password text not null
);

insert ignore into admins(id,Name,DOB,gender,branch,username,hash_password)
values(
    "1",
    "Shreshth",
    "2008-07-21",
    "male",
    "main",
    "default_adm",
    "0000"
);