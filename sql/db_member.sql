-- 데이터베이스 생성
create database db_member;

-- 데이터베이스 활성화
use db_member;

-- 테이블 생성
create table tbl_mamber(

	memId		varchar(20)		unique		not null,
	memPw		varchar(50)		not null,
	memName		varchar(50)		not null,
	memAge		int,
	memAddr		varchar(50)

);

-- 테이블 명세서 보기
desc tbl_mamber;

-- 현재 데이터베이스에 있는 모든 테이블 목록 보기
show tables;

-- 현재 서버에 있는 모든 데이터베이스 목록 보기
show databases;

-- CRUD(, ,  )
-- Create (생성)
insert into tbl_mamber(memId, memPw, memName) values("gildong", "1234", "Hong Gildong");
insert into tbl_mamber(memId, memPw, memName) values("chanho", "5678", "Park Chanho");
insert into tbl_mamber(memId, memPw, memName) values("saeri", "9012", "Park Saeri");


-- Read (조회)
select * from tbl_mamber;
select * from tbl_mamber where memId = 'saeri' and memPw = '9012';

-- Update(수정)
update tbl_mamber set memPw = '0000' where memId = 'gildong';

-- Delete (삭제)
delete from tbl_mamber where memId = 'gildong';

-- Alter (컬럼 추가)
alter table tbl_mamber add column memRegData dateTime;
alter table tbl_mamber add column memModeDate dateTime;

-- Alter (삭제 추가)
alter table tbl_mamber drop column memModeDate;

-- Alter (컬럼 이름, 데이터타입 변경) -> memAdd varchar(100)
alter table tbl_mamber change column memAddr memAdd varchar(100);

-- 테이블 삭제
drop table tbl_mamber;

-- ----------------------------------------------------------------------------------
create database db_ourmember;
use db_ourmember;

create table tbl_member(
	memNo			int				auto_increment,
    memId			varchar(20)		unique				not null,
    memPw			varchar(20)		not null,
    memMail			varchar(50)		not null,		
    memRegDate		timestamp		default current_timestamp,
    primary key(memNo)
);

desc tbl_member;

-- create
insert into tbl_member(memId, memPw, memMail)
values('gildong', '1234', 'gildong@gmail.com');

-- read
select * from tbl_member;

-- delete
delete from tbl_member where memId = 'gildong';