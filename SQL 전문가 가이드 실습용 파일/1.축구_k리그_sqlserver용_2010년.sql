--  DROP TABLES
IF OBJECT_ID('PLAYER', 'U') IS NOT NULL
    DROP TABLE PLAYER;

IF OBJECT_ID('SCHEDULE', 'U') IS NOT NULL
    DROP TABLE SCHEDULE;

IF OBJECT_ID('TEAM', 'U') IS NOT NULL
    DROP TABLE TEAM;

IF OBJECT_ID('STADIUM', 'U') IS NOT NULL
    DROP TABLE STADIUM;
--  create TABLES
CREATE TABLE STADIUM (
STADIUM_ID    CHAR(3) NOT NULL,
STADIUM_NAME  NVARCHAR(40) NOT NULL,
HOMETEAM_ID   CHAR(3),
SEAT_COUNT    int,
ADDRESS       NVARCHAR(60),
DDD           NVARCHAR(3),
TEL           NVARCHAR(10),
CONSTRAINT STADIUM_PK PRIMARY KEY (STADIUM_ID)
);
CREATE TABLE TEAM (
TEAM_ID     CHAR(3) NOT NULL,
REGION_NAME NVARCHAR(8) NOT NULL,
TEAM_NAME   NVARCHAR(40) NOT NULL,
E_TEAM_NAME NVARCHAR(50),
ORIG_YYYY   CHAR(4),
STADIUM_ID  CHAR(3) NOT NULL,
ZIP_CODE1   CHAR(3),
ZIP_CODE2   CHAR(3),
ADDRESS     NVARCHAR(80),
DDD         NVARCHAR(3),
TEL         NVARCHAR(10),
FAX         NVARCHAR(10),
HOMEPAGE    NVARCHAR(50),
OWNER       NVARCHAR(10),
CONSTRAINT TEAM_PK PRIMARY KEY (TEAM_ID),
CONSTRAINT TEAM_FK FOREIGN KEY (STADIUM_ID) REFERENCES STADIUM(STADIUM_ID)
);
CREATE TABLE SCHEDULE (
STADIUM_ID   CHAR(3) NOT NULL,
SCHE_DATE    CHAR(8) NOT NULL,
GUBUN        CHAR(1) NOT NULL,
HOMETEAM_ID  CHAR(3) NOT NULL,
AWAYTEAM_ID  CHAR(3) NOT NULL,
HOME_SCORE   tinyint,
AWAY_SCORE   tinyint,
CONSTRAINT SCHEDULE_PK PRIMARY KEY (STADIUM_ID, SCHE_DATE),
CONSTRAINT SCHEDULE_FK FOREIGN KEY (STADIUM_ID) REFERENCES STADIUM(STADIUM_ID)
);
CREATE TABLE  PLAYER (
PLAYER_ID     CHAR(7) NOT NULL,
PLAYER_NAME   NVARCHAR(20) NOT NULL,
TEAM_ID       CHAR(3) NOT NULL,
E_PLAYER_NAME NVARCHAR(40),
NICKNAME      NVARCHAR(30),
JOIN_YYYY     CHAR(4),
POSITION      NVARCHAR(10),
BACK_NO       tinyint,
NATION        NVARCHAR(20),
BIRTH_DATE    DATE,
SOLAR         CHAR(1),
HEIGHT        smallint,
WEIGHT        smallint,
CONSTRAINT PLAYER_PK PRIMARY KEY (PLAYER_ID),
CONSTRAINT PLAYER_FK FOREIGN KEY (TEAM_ID) REFERENCES TEAM(TEAM_ID)
);

--  insert STADIUM 20 data
INSERT INTO stadium VALUES ('D03',N'전주월드컵경기장','K05',28000,N'전북 전주시 덕진구 반월동 763-1','063','273-1763');
INSERT INTO stadium VALUES ('B02',N'성남종합운동장','K08',27000,N'경기도 성남시 분당구 야탑동 486','031','753-3956');
INSERT INTO stadium VALUES ('C06',N'포항스틸야드','K03',25000,N'경북 포항시 남구 괴동 1','054','282-2002');
INSERT INTO stadium VALUES ('D01',N'광양전용경기장','K07',20009,N'전남 광양시 금호동 700','061','792-5600');
INSERT INTO stadium VALUES ('B05',N'서울월드컵경기장','K09',66806,N'서울특별시 마포구 난지도길 66','02','2128-2973');
INSERT INTO stadium VALUES ('B01',N'인천월드컵경기장','K04',35000,N'인천광역시 남구 문학동 482','031','666-0496');
INSERT INTO stadium VALUES ('C05',N'창원종합운동장','K11','27085',N'경남 창원시 두대동 145','055','6644-8468');
INSERT INTO stadium VALUES ('C04',N'울산문수경기장','K01',46102,N'울산광역시 남구 옥산 산5','052','220-2468');
INSERT INTO stadium VALUES ('D02',N'대전월드컵경기장','K10',41000,N'대전광역시 유성구 노은동 270','042','252-2002');
INSERT INTO stadium VALUES ('B04',N'수원월드컵경기장','K02',50000,N'수원시 팔달구 우만1동 228번지','031','259-2150');
INSERT INTO stadium VALUES ('A02',N'광주월드컵경기장','K12','40245',N'광주광역시 서구 풍암동 423-2','062','2468-8642');
INSERT INTO stadium VALUES ('C02',N'부산아시아드경기장','K06',30000,N'부산광역시 서구 서대신동 3가 210번지','051','247-5771');
INSERT INTO stadium VALUES ('A03',N'강릉종합경기장','K13',33000,N'강원 강릉시 교동 산58','033','459-3631');
INSERT INTO stadium VALUES ('A04',N'제주월드컵경기장','K14',42256,N'제주 서귀포시 법환동','064','3631-2460');
INSERT INTO stadium VALUES ('A05',N'대구월드컵경기장','K15',66422,N'대구광역시 수성구 대흥동 504','053','602-2011');
INSERT INTO stadium VALUES ('F01',N'대구시민경기장','',30000,N'대구광역시','054','');
INSERT INTO stadium VALUES ('F02',N'부산시민경기장','',30000,N'부산광역시','051','');
INSERT INTO stadium VALUES ('F03',N'일산경기장','',20000,N'경기도 일산시','031','');
INSERT INTO stadium VALUES ('F04',N'마산경기장','',20000,N'경남 마산시','055','');

--select count(*) from stadium

--  insert TEAM 15 data
INSERT INTO team VALUES ('K05',N'전북',N'현대모터스','CHUNBUK HYUNDAI MOTORS FC','1995','D03','560','190',
N'전북 전주시 덕진구 반월동 763-1 전주월드컵경기장 내','063','273-1763','273-1762','http://www.hyundai-motorsfc.com','');
INSERT INTO team VALUES ('K08',N'성남',N'일화천마','SEONGNAM ILHWA CHUNMA FC','1988','B02','462',
'130',N'경기도 성남시 분당구 야탑동 486번지 성남 제2종합운동장 내','031','753-3956','753-4443','http://www.esifc.com','');
INSERT INTO team VALUES ('K03',N'포항',N'스틸러스','FC POHANG STEELERS','1973','C06','790','050',
N'경북 포항시 죽도동 614-8 동양빌딩 7층','054','282-2002','282-5955','http://www.steelers.co.kr','');
INSERT INTO team VALUES ('K07',N'전남',N'드래곤즈','CHUNNAM DRAGONS FC','1994','D01','544','010',
N'전남 광양시 중동 1318-5 신한은행빌딩 2층','061','792-5600','792-5605','http://www.dragons.co.kr','');
INSERT INTO team VALUES ('K09',N'서울',N'FC서울','FOOTBALL CLUB SEOUL','1983','B05','138','221',
N'서울 마포구 성산동 515 월드컵 경기장 내','02','2005-5746','2005-5802','http://www.fcseoul.com','');
INSERT INTO team VALUES ('K04',N'인천',N'유나이티드','INCHEON UNITED FC','2004','B01','110','728',
N'인천광역시 남구 문학동 482 인천월드컵경기장 내','032','2121-5271','2121-5276','http://www.incheonutd.com','');
INSERT INTO team VALUES ('K11',N'경남',N'경남FC','GYEONGNAM FC','2006','C05','111','222',
N'경남 창원시 두대동 145 창원종합운동장','055','6644-8468','6644-8488','http://www.gsndfc.co.kr','');
INSERT INTO team VALUES ('K01',N'울산',N'울산현대','ULSAN HYUNDAI FC','1986','C04','682','060',
N'울산광역시 동구 서부동 산137-1 현대스포츠클럽하우스','052','230-6141','230-6145','http://www.uhfc.tv','');
INSERT INTO team VALUES ('K10',N'대전',N'시티즌','DAEJEON CITIZEN FC','1996','D02','301','030',
N'대전광역시 유성구 노은동 270 대전월드컵경기장 서관 3층','042','252-2002','221-0669','http://www.dcfc.co.kr','');
INSERT INTO team VALUES ('K02',N'수원',N'삼성블루윙즈','SUWON SAMSUNG BLUEWINGS FC','1995','B04','440','220',
N'수원시 팔달구 우만1동 228 수원월드컵경기장 4층','031','247-2002','257-0766','http://www.bluewings.kr','');
INSERT INTO team VALUES ('K12',N'광주',N'광주상무','GWANGJU SANGMU FC','1984','A02','450','419',
N'광주광역시 서구 풍암동 423-2 광주월드컵경기장 내','062','777-5180','777-5181','http://www.gwangjusmfc.co.kr','');
INSERT INTO team VALUES ('K06',N'부산',N'아이파크','BUSAN IPARK FC','1983','C02','570','050',
N'부산광역시 강서구 대저1동 2155번지 강서체육공원 내','051','555-7101','555-7103','http://www.busanipark.co.kr','');
INSERT INTO team VALUES ('K13',N'강원',N'강원FC','GANGWON FC','2008','A03','333','444',
N'강원 춘천시 중앙로 7 강원도 개발공사 빌딩 내','033','459-3631','459-3630','http://www.gangwon-fc.com','');
INSERT INTO team VALUES ('K14',N'제주',N'제주유나이티드FC','JEJU UNITED FC','1982','A04','555','666',
N'제주 서귀포시 강정동 3355-5','064','3631-2460','3631-2468','http://www.jeju-utd.com','');
INSERT INTO team VALUES ('K15',N'대구',N'대구FC','DAEGU FC','2002','A05','777','888',
'대구광역시 수성구 대흥동 504 대구스타디움 내','053','5566-3967','5566-3970','http://www.daegufc.co.kr','');

--select count(*) from team


--  insert schedule 180 data
INSERT INTO schedule VALUES ('C02','20120501','Y','K06','K10','2','0');
INSERT INTO schedule VALUES ('B04','20120505','Y','K02','K01','1','2');
INSERT INTO schedule VALUES ('B05','20120505','Y','K09','K08','1','3');
INSERT INTO schedule VALUES ('B02','20120512','Y','K08','K01','1','1');
INSERT INTO schedule VALUES ('C02','20120707','Y','K06','K01','1','2');
INSERT INTO schedule VALUES ('B02','20120707','Y','K08','K03','3','2');
INSERT INTO schedule VALUES ('D03','20120707','Y','K05','K09','2','1');
INSERT INTO schedule VALUES ('D01','20120707','Y','K07','K10','1','0');
INSERT INTO schedule VALUES ('B04','20120710','Y','K02','K01','2','1');
INSERT INTO schedule VALUES ('D03','20120710','Y','K05','K03','1','1');
INSERT INTO schedule VALUES ('D02','20120710','Y','K10','K04','0','2');
INSERT INTO schedule VALUES ('C02','20120710','Y','K06','K08','3','1');
INSERT INTO schedule VALUES ('D01','20120710','Y','K07','K09','0','0');
INSERT INTO schedule VALUES ('C06','20120713','Y','K03','K06','2','1');
INSERT INTO schedule VALUES ('B05','20120714','Y','K09','K02','3','0');
INSERT INTO schedule VALUES ('B01','20120714','Y','K04','K07','1','0');
INSERT INTO schedule VALUES ('D02','20120714','Y','K10','K08','1','1');
INSERT INTO schedule VALUES ('D01','20120717','Y','K07','K01','0','0');
INSERT INTO schedule VALUES ('C06','20120717','Y','K03','K02','2','0');
INSERT INTO schedule VALUES ('B02','20120717','Y','K08','K04','2','1');
INSERT INTO schedule VALUES ('C02','20120717','Y','K06','K05','1','2');
INSERT INTO schedule VALUES ('B05','20120717','Y','K09','K10','1','1');
INSERT INTO schedule VALUES ('D01','20120720','Y','K07','K03','1','1');
INSERT INTO schedule VALUES ('B04','20120721','Y','K02','K06','2','2');
INSERT INTO schedule VALUES ('D03','20120721','Y','K05','K08','2','2');
INSERT INTO schedule VALUES ('B01','20120721','Y','K04','K09','1','3');
INSERT INTO schedule VALUES ('D03','20120724','Y','K05','K02','1','1');
INSERT INTO schedule VALUES ('D02','20120724','Y','K10','K03','1','1');
INSERT INTO schedule VALUES ('C02','20120724','Y','K06','K07','0','1');
INSERT INTO schedule VALUES ('B02','20120724','Y','K08','K09','1','1');
INSERT INTO schedule VALUES ('C06','20120727','Y','K03','K04','2','1');
INSERT INTO schedule VALUES ('D01','20120727','Y','K07','K05','2','1');
INSERT INTO schedule VALUES ('C02','20120727','Y','K06','K10','3','0');
INSERT INTO schedule VALUES ('B05','20120728','Y','K09','K01','1','1');
INSERT INTO schedule VALUES ('B04','20120728','Y','K02','K08','2','2');
INSERT INTO schedule VALUES ('B02','20120731','Y','K08','K01','2','0');
INSERT INTO schedule VALUES ('B05','20120731','Y','K09','K03','3','1');
INSERT INTO schedule VALUES ('D02','20120731','Y','K10','K05','1','0');
INSERT INTO schedule VALUES ('B01','20120731','Y','K04','K06','3','2');
INSERT INTO schedule VALUES ('B04','20120731','Y','K02','K07','1','2');
INSERT INTO schedule VALUES ('B02','20120803','Y','K08','K07','1','0');
INSERT INTO schedule VALUES ('C02','20120803','Y','K06','K09','2','1');
INSERT INTO schedule VALUES ('D02','20120804','Y','K10','K02','0','3');
INSERT INTO schedule VALUES ('D03','20120804','Y','K05','K04','2','1');
INSERT INTO schedule VALUES ('B01','20120811','Y','K04','K02','0','2');
INSERT INTO schedule VALUES ('B05','20120811','Y','K09','K05','0','1');
INSERT INTO schedule VALUES ('C06','20120811','Y','K03','K08','2','0');
INSERT INTO schedule VALUES ('D01','20120811','Y','K07','K10','1','1');
INSERT INTO schedule VALUES ('D03','20120818','Y','K05','K01','0','2');
INSERT INTO schedule VALUES ('C02','20120818','Y','K06','K03','3','1');
INSERT INTO schedule VALUES ('B01','20120818','Y','K04','K07','1','0');
INSERT INTO schedule VALUES ('B04','20120818','Y','K02','K09','1','2');
INSERT INTO schedule VALUES ('B02','20120818','Y','K08','K10','3','1');
INSERT INTO schedule VALUES ('B04','20120824','Y','K02','K01','1','1');
INSERT INTO schedule VALUES ('D03','20120824','Y','K05','K03','3','3');
INSERT INTO schedule VALUES ('B02','20120824','Y','K08','K06','4','3');
INSERT INTO schedule VALUES ('D02','20120825','Y','K10','K04','1','1');
INSERT INTO schedule VALUES ('B05','20120825','Y','K09','K07','1','1');
INSERT INTO schedule VALUES ('C06','20120828','Y','K03','K02','0','0');
INSERT INTO schedule VALUES ('C02','20120828','Y','K06','K05','1','1');
INSERT INTO schedule VALUES ('B01','20120828','Y','K04','K08','2','3');
INSERT INTO schedule VALUES ('B05','20120828','Y','K09','K10','2','0');
INSERT INTO schedule VALUES ('D02','20120901','Y','K10','K01','2','3');
INSERT INTO schedule VALUES ('D01','20120901','Y','K07','K03','0','1');
INSERT INTO schedule VALUES ('B04','20120901','Y','K02','K06','1','1');
INSERT INTO schedule VALUES ('D03','20120901','Y','K05','K08','3','3');
INSERT INTO schedule VALUES ('B01','20120901','Y','K04','K09','2','1');
INSERT INTO schedule VALUES ('D01','20120911','N','K07','K05','','');
INSERT INTO schedule VALUES ('B05','20120911','N','K09','K01','','');
INSERT INTO schedule VALUES ('B04','20120911','N','K02','K08','','');
INSERT INTO schedule VALUES ('B01','20120911','N','K04','K03','','');
INSERT INTO schedule VALUES ('D02','20120911','N','K10','K06','','');
INSERT INTO schedule VALUES ('C02','20120914','N','K06','K04','','');
INSERT INTO schedule VALUES ('C06','20120914','N','K03','K09','','');
INSERT INTO schedule VALUES ('B02','20120914','N','K08','K01','','');
INSERT INTO schedule VALUES ('D01','20120914','N','K07','K02','','');
INSERT INTO schedule VALUES ('D03','20120915','N','K05','K10','','');
INSERT INTO schedule VALUES ('D02','20120918','N','K10','K02','','');
INSERT INTO schedule VALUES ('B02','20120918','N','K08','K07','','');
INSERT INTO schedule VALUES ('B05','20120918','N','K09','K06','','');
INSERT INTO schedule VALUES ('D03','20120918','N','K05','K04','','');
INSERT INTO schedule VALUES ('B04','20120925','N','K02','K10','','');
INSERT INTO schedule VALUES ('C06','20120925','N','K03','K01','','');
INSERT INTO schedule VALUES ('B01','20120925','N','K04','K05','','');
INSERT INTO schedule VALUES ('D01','20120925','N','K07','K08','','');
INSERT INTO schedule VALUES ('B05','20120925','N','K09','K06','','');
INSERT INTO schedule VALUES ('D01','20121019','N','K07','K02','','');
INSERT INTO schedule VALUES ('C06','20121019','N','K03','K09','','');
INSERT INTO schedule VALUES ('D02','20121020','N','K10','K05','','');
INSERT INTO schedule VALUES ('C02','20121020','N','K06','K04','','');
INSERT INTO schedule VALUES ('C06','20121023','N','K03','K04','','');
INSERT INTO schedule VALUES ('D03','20121023','N','K05','K07','','');
INSERT INTO schedule VALUES ('C02','20121023','N','K06','K10','','');
INSERT INTO schedule VALUES ('B02','20121023','N','K08','K02','','');
INSERT INTO schedule VALUES ('D01','20121026','N','K07','K06','','');
INSERT INTO schedule VALUES ('D02','20121027','N','K10','K03','','');
INSERT INTO schedule VALUES ('B01','20121027','N','K04','K01','','');
INSERT INTO schedule VALUES ('B05','20121027','N','K09','K08','','');
INSERT INTO schedule VALUES ('B04','20121027','N','K02','K05','','');
INSERT INTO schedule VALUES ('B04','20121030','N','K02','K04','','');
INSERT INTO schedule VALUES ('D02','20121030','N','K10','K08','','');
INSERT INTO schedule VALUES ('C06','20121102','N','K03','K07','','');
INSERT INTO schedule VALUES ('B05','20121103','N','K09','K04','','');
INSERT INTO schedule VALUES ('C02','20121103','N','K06','K02','','');
INSERT INTO schedule VALUES ('B02','20121103','N','K08','K05','','');
INSERT INTO schedule VALUES ('D03','20121106','N','K05','K06','','');
INSERT INTO schedule VALUES ('D01','20121106','N','K07','K01','','');
INSERT INTO schedule VALUES ('D02','20121106','N','K10','K09','','');
INSERT INTO schedule VALUES ('B01','20121106','N','K04','K08','','');
INSERT INTO schedule VALUES ('B04','20121106','N','K02','K03','','');
INSERT INTO schedule VALUES ('C06','20121109','N','K03','K05','','');
INSERT INTO schedule VALUES ('B05','20121110','N','K09','K07','','');
INSERT INTO schedule VALUES ('B01','20121110','N','K04','K10','','');
INSERT INTO schedule VALUES ('B02','20121110','N','K08','K06','','');
INSERT INTO schedule VALUES ('D01','20121113','N','K07','K04','','');
INSERT INTO schedule VALUES ('C02','20121113','N','K06','K03','','');
INSERT INTO schedule VALUES ('B04','20121113','N','K02','K09','','');
INSERT INTO schedule VALUES ('D03','20121113','N','K05','K01','','');
INSERT INTO schedule VALUES ('B05','20121117','N','K09','K05','','');
INSERT INTO schedule VALUES ('D02','20121117','N','K10','K07','','');
INSERT INTO schedule VALUES ('C06','20121117','N','K03','K08','','');
INSERT INTO schedule VALUES ('B01','20121117','N','K04','K02','','');
INSERT INTO schedule VALUES ('C04','20120508','Y','K01','K08','1','3');
INSERT INTO schedule VALUES ('C04','20120713','Y','K01','K05','0','0');
INSERT INTO schedule VALUES ('C04','20120720','Y','K01','K10','0','0');
INSERT INTO schedule VALUES ('C04','20120724','Y','K01','K04','1','1');
INSERT INTO schedule VALUES ('C04','20120803','Y','K01','K03','3','0');
INSERT INTO schedule VALUES ('C04','20120811','Y','K01','K06','0','0');
INSERT INTO schedule VALUES ('C04','20120828','Y','K01','K07','0','1');
INSERT INTO schedule VALUES ('C04','20120918','N','K01','K03','','');
INSERT INTO schedule VALUES ('C04','20121019','N','K01','K08','','');
INSERT INTO schedule VALUES ('C04','20121023','N','K01','K09','','');
INSERT INTO schedule VALUES ('C04','20121102','N','K01','K10','','');
INSERT INTO schedule VALUES ('C04','20121110','N','K01','K02','','');
INSERT INTO schedule VALUES ('C04','20121117','N','K01','K06','','');
INSERT INTO schedule VALUES ('C04','20121124','N','K01','K08','','');
INSERT INTO schedule VALUES ('C06','20120317','Y','K03','K02','1','2');
INSERT INTO schedule VALUES ('B02','20120317','Y','K08','K04','6','0');
INSERT INTO schedule VALUES ('D02','20120317','Y','K10','K06','2','1');
INSERT INTO schedule VALUES ('C05','20120317','Y','K11','K09','2','2');
INSERT INTO schedule VALUES ('D01','20120320','Y','K07','K01','1','2');
INSERT INTO schedule VALUES ('D03','20120320','Y','K05','K03','1','0');
INSERT INTO schedule VALUES ('B04','20120320','Y','K02','K08','2','3');
INSERT INTO schedule VALUES ('B05','20120320','Y','K09','K10','2','0');
INSERT INTO schedule VALUES ('B04','20120323','Y','K02','K05','2','0');
INSERT INTO schedule VALUES ('C02','20120324','Y','K06','K01','1','2');
INSERT INTO schedule VALUES ('B01','20120324','Y','K04','K03','1','1');
INSERT INTO schedule VALUES ('B05','20120324','Y','K09','K07','1','0');
INSERT INTO schedule VALUES ('D01','20120327','Y','K07','K06','2','1');
INSERT INTO schedule VALUES ('C06','20120327','Y','K03','K08','1','0');
INSERT INTO schedule VALUES ('C05','20120327','Y','K11','K10','0','1');
INSERT INTO schedule VALUES ('D03','20120406','Y','K05','K04','3','2');
INSERT INTO schedule VALUES ('B01','20120410','Y','K04','K02','2','0');
INSERT INTO schedule VALUES ('B02','20120410','Y','K08','K05','2','1');
INSERT INTO schedule VALUES ('D02','20120410','Y','K10','K07','1','1');
INSERT INTO schedule VALUES ('C02','20120410','Y','K06','K09','1','4');
INSERT INTO schedule VALUES ('D02','20120414','Y','K10','K01','0','2');
INSERT INTO schedule VALUES ('B02','20120414','Y','K08','K03','1','1');
INSERT INTO schedule VALUES ('B01','20120414','Y','K04','K05','1','0');
INSERT INTO schedule VALUES ('C02','20120414','Y','K06','K07','2','0');
INSERT INTO schedule VALUES ('D03','20120420','Y','K05','K08','2','2');
INSERT INTO schedule VALUES ('D01','20120420','Y','K07','K10','0','1');
INSERT INTO schedule VALUES ('B04','20120421','Y','K02','K04','3','2');
INSERT INTO schedule VALUES ('B05','20120421','Y','K09','K06','1','0');
INSERT INTO schedule VALUES ('B02','20120424','Y','K08','K02','1','1');
INSERT INTO schedule VALUES ('C06','20120424','Y','K03','K05','1','2');
INSERT INTO schedule VALUES ('C05','20120424','Y','K11','K07','1','2');
INSERT INTO schedule VALUES ('D02','20120424','Y','K10','K09','1','3');
INSERT INTO schedule VALUES ('C06','20120427','Y','K03','K04','0','3');
INSERT INTO schedule VALUES ('C05','20120427','Y','K11','K06','5','2');
INSERT INTO schedule VALUES ('D01','20120427','Y','K07','K09','0','1');
INSERT INTO schedule VALUES ('D03','20120428','Y','K05','K02','1','2');
INSERT INTO schedule VALUES ('B05','20120501','Y','K09','K01','0','0');
INSERT INTO schedule VALUES ('B04','20120501','Y','K02','K03','1','2');
INSERT INTO schedule VALUES ('B01','20120501','Y','K04','K08','2','2');
INSERT INTO schedule VALUES ('D03','20120904','Y','K05','K02','1','2');
INSERT INTO schedule VALUES ('B02','20120904','Y','K08','K09','1','0');
INSERT INTO schedule VALUES ('C05','20120904','Y','K11','K04','2','2');
INSERT INTO schedule VALUES ('C06','20120904','Y','K03','K10','0','0');
INSERT INTO schedule VALUES ('C02','20120904','Y','K06','K07','2','2');

--select count(*) from schedule
--  insert player 480 data
INSERT INTO player VALUES ('2009175',N'우르모브','K06','','','2009','DF','4',N'유고','1987-08-30','1','180','70');
INSERT INTO player VALUES ('2007188',N'윤희준','K06','','','2005','DF','15','','1982-11-01','1','180','74');
INSERT INTO player VALUES ('2012073',N'김규호','K06','','','2011','DF','23','','1989-07-13','1','177','72');
INSERT INTO player VALUES ('2007178',N'김민성','K06','','','','DF','20','','01-06-1983','1','182','73');
INSERT INTO player VALUES ('2007191',N'김장관','K06','',N'배추도사,작은삼손','2007','DF','18','','05-06-1984','2','170','61');
INSERT INTO player VALUES ('2008384',N'김정효','K06','',N'깜둥이,통키통','2008','DF','19','','10-07-1985','2','174','68');
INSERT INTO player VALUES ('2008395',N'장대일','K06','',N'달구','2010','DF','7','','09-03-1985','2','184','79');
INSERT INTO player VALUES ('2011050',N'박상수','K06','',N'꼬마홍길동','2011','DF','36','','12-06-1988','1','173','65');
INSERT INTO player VALUES ('2007189',N'정재영','K06','',N'제리','2006','MF','6','','02-09-1983','2','187','75');
INSERT INTO player VALUES ('2011049',N'정태민','K06','',N'킹카','2011','MF','38','','05-25-1992','1','180','71');
INSERT INTO player VALUES ('2010107',N'정현우','K06','','','2010','MF','37','','04-06-1991','1','178','70');
INSERT INTO player VALUES ('2011043',N'송종국','K06','',N'썰렁왕자','2011','MF','24','','02-20-1989','1','177','73');
INSERT INTO player VALUES ('2011044',N'오정석','K06','',N'서경석','2011','MF','13','','08-09-1988','1','178','74');
INSERT INTO player VALUES ('2012137',N'이고르','K06',N'이골 실바 데 페리이따스',N'이골','2012','MF','21',N'브라질','02-10-1989','1','181','76');
INSERT INTO player VALUES ('2007200',N'김용하','K06','',N'용식이','2007','MF','26','','12-15-1983','2','173','66');
INSERT INTO player VALUES ('2012072',N'전상배','K06','','','2012','MF','14','','03-22-1989','1','176','67');
INSERT INTO player VALUES ('2009038',N'전우근','K06','',N'에너자이져','2009','MF','11','','02-02-1987','2','175','68');
INSERT INTO player VALUES ('2008365',N'이태성','K06','','','2011','MF','30','','06-16-1987','1','177','64');
INSERT INTO player VALUES ('2011047',N'황철민','K06','',N'사다리맨','2011','MF','35','','11-20-1988','1','175','68');
INSERT INTO player VALUES ('2008235',N'정관규','K06','','','','FW','39','','10-10-1986','1','178','71');
INSERT INTO player VALUES ('2011048',N'정기종','K06','','','2011','FW','25','','05-22-1985','1','182','78');
INSERT INTO player VALUES ('2012074',N'정창오','K06','',N'임땡','2012','FW','27','','01-10-1988','1','186','82');
INSERT INTO player VALUES ('2012127',N'디디','K06','Sebastiao Pereira do Nascimento','','2012','FW','8',N'브라질','02-24-1986','1','179','78');
INSERT INTO player VALUES ('2007182',N'마니치','K06','',N'바람의 아들','2006','FW','9','','01-16-1982','2','184','80');
INSERT INTO player VALUES ('2007195',N'우성용','K06','',N'따따','2006','FW','22','','08-18-1983','2','191','76');
INSERT INTO player VALUES ('2010103',N'장기봉','K06','',N'짝팔','2010','FW','12','','07-08-1987','1','180','71');
INSERT INTO player VALUES ('2012075',N'이광수','K06','','','2012','FW','29','','09-25-1989','1','177','73');
INSERT INTO player VALUES ('2010087',N'하리','K06','','','2010','FW','10',N'콜롬비아','05-14-1984','1','168','65');
INSERT INTO player VALUES ('2000017',N'박상남','K06','','','2008','FW','32','','07-09-1985','2','188','80');
INSERT INTO player VALUES ('2000018',N'빅토르','K06','',N'빅토르','2011','FW','28',N'나이지리아','05-01-1985','1','183','79');
INSERT INTO player VALUES ('2000021',N'이윤겸','K04','LEE, YOONGYUM','','2002','DF','','','','','178','80');
INSERT INTO player VALUES ('2000022',N'하재훈','K04','HA, JAEHON','','2002','DF','','','','','174','67');
INSERT INTO player VALUES ('2000023',N'김충호','K04','KIM, CHUNGHO','','2009','DF','','','','','185','83');
INSERT INTO player VALUES ('2000024',N'임기한','K04','LIM, GIHAN','','2004','DF','','','','','177','85');
INSERT INTO player VALUES ('2000025',N'김경태','K04','KIM, KYOUNGTAE','','','DF','','','','','','');
INSERT INTO player VALUES ('2012054',N'남현우','K04','','','','GK','31','','04-20-1989','2','180','72');
INSERT INTO player VALUES ('2008499',N'김충호','K04','','','','GK','60','','04-07-1978','2','185','83');
INSERT INTO player VALUES ('2011021',N'이현','K04','','','','GK','1','','07-11-1988','2','192','85');
INSERT INTO player VALUES ('2012052',N'한동진','K04','','','','GK','21','','08-25-1989','2','183','78');
INSERT INTO player VALUES ('2012126',N'다오','K04','','','','DF','61','','09-25-1992','2','190','80');
INSERT INTO player VALUES ('2008182',N'최철','K04','','','','DF','15','','08-20-1983','2','176','77');
INSERT INTO player VALUES ('2010112',N'송창남','K04','','','','DF','23','','12-31-1987','2','175','67');
INSERT INTO player VALUES ('2008424',N'조승호','K04','','','','DF','2','','05-13-1985','2','179','70');
INSERT INTO player VALUES ('2008450',N'윤중희','K04','','','','DF','5','','08-12-1985','1','177','75');
INSERT INTO player VALUES ('2011022',N'김범직','K04','','','','DF','25','','11-02-1989','1','182','75');
INSERT INTO player VALUES ('2012053',N'김상홍','K04','','','','DF','30','','04-02-1989','1','178','68');
INSERT INTO player VALUES ('2000001',N'김태호','K10','','','','DF','','','01-29-1971','1','','');
INSERT INTO player VALUES ('2000002',N'정상수','K10','JEONG, SAMSOO','','','DF','','','08-02-1973','1','','');
INSERT INTO player VALUES ('2000003',N'유동우','K10','YOU, DONGWOO','','','DF','40','','07-03-1978','1','177','70');
INSERT INTO player VALUES ('2000004',N'전기현','K10','JEON, GIHYUN','','','DF','','','06-06-1975','1','','');
INSERT INTO player VALUES ('2012047',N'강성일','K10','KANG, SUNGIL','','2012','GK','30','','04-06-1989','1','182','80');
INSERT INTO player VALUES ('2010057',N'김승준','K10','KIM, SEUNG06',N'개구멍','2010','GK','1','','01-09-1982','1','183','77');
INSERT INTO player VALUES ('2007298',N'이은성','K10','LEE, EUNSUNG',N'수호천황','2007','GK','21','','05-04-1981','1','184','82');
INSERT INTO player VALUES ('2007312',N'정대수','K10','JEONG, DAESOO','','2007','DF','15','','03-20-1985','1','184','74');
INSERT INTO player VALUES ('2012051',N'정민기','K10','','','','DF','3','','04-25-1988','1','171','65');
INSERT INTO player VALUES ('2010110',N'정성근','K10','JEONG, SUNGKEUN','','2010','DF','33','','06-06-1987','1','180','73');
INSERT INTO player VALUES ('2011098',N'정영근','K10','JEONG, YOUNGKWEN','','2011','DF','5','','12-10-1988','1','180','70');
INSERT INTO player VALUES ('2007301',N'정정수','K10','JEONG, 06GSOO','','2002','DF','36','','01-17-1985','2','180','74');
INSERT INTO player VALUES ('2007309',N'김창엽','K10','KIM, CHANGYUP','','2007','DF','6','','11-19-1984','2','174','64');
INSERT INTO player VALUES ('2007299',N'장철우','K10','01G, CHULWOO',N'폭주기관차','2010','DF','7','','01-04-1981','2','172','65');
INSERT INTO player VALUES ('2011116',N'콜리','K10','O03 PAPA COLY',N'검은낙타(Black Camel)','2011','DF','29',N'세네갈','05-20-1985','1','182','75');
INSERT INTO player VALUES ('2007313',N'홍광철','K10','HONG, KWANGCHUL','','2007','DF','4','','09-10-1984','2','172','65');
INSERT INTO player VALUES ('2008461',N'강정훈','K10','KANG, 06GHOON','','2008','MF','38','','02-20-1986','1','175','65');
INSERT INTO player VALUES ('2007306',N'공오균','K10','KONG, OHKYUN','CROW','2007','MF','22','','10-08-1984','2','177','72');
INSERT INTO player VALUES ('2012049',N'정국진','K10','JEONG, KOOKJIN','','2012','MF','16','','09-02-1988','1','172','62');
INSERT INTO player VALUES ('2011099',N'정동선','K10','JEONG, DONGSUN','','2011','MF','9','','03-15-1988','1','170','65');
INSERT INTO player VALUES ('2010109',N'최경규','K10','CHOI, KUNGGUY','','2010','MF','10','','10-03-1987','1','177','72');
INSERT INTO player VALUES ('2010111',N'최내철','K10','CHOI, RAECHEOL','','2010','MF','24','','08-20-1987','1','177','71');
INSERT INTO player VALUES ('2012048',N'배성재','K10','BAE, SUNGJAE','','2012','MF','28','','01-07-1989','1','178','74');
INSERT INTO player VALUES ('2012121',N'샴','K10','','','','MF','25','','04-30-1989','1','174','69');
INSERT INTO player VALUES ('2012136',N'오비나','K10','','','','MF','26','','03-06-1990','1','169','70');
INSERT INTO player VALUES ('2010056',N'김관우','K10','KIM, KWANWOO','SIRIUS','2010','MF','8','','02-25-1988','1','175','69');
INSERT INTO player VALUES ('2012050',N'김광진','K10','KIM, KWANGJIN','','2012','MF','13','','05-27-1982','1','175','75');
INSERT INTO player VALUES ('2010113',N'김상규','K10','KIM, SANGKYU','','2010','MF','27','','05-09-1987','1','175','65');
INSERT INTO player VALUES ('2009151',N'임영주','K10','LIM, YOUNGJOO','','2009','MF','23','','08-03-1986','2','176','68');
INSERT INTO player VALUES ('2011101',N'박영훈','K10','PARK, YOUNGHOON','','2011','MF','12','','01-05-1985','1','174','73');
INSERT INTO player VALUES ('2008178',N'한정국','K10','HAN, 06GKOOK','','2011','MF','19','','07-19-1981','1','179','71');
INSERT INTO player VALUES ('2012046',N'정광선','K10','JEONG, KWANGSUN','','2012','FW','32','','06-17-1993','1','175','68');
INSERT INTO player VALUES ('2007315',N'정은중','K10','JEONG, EUN06G',N'샤프(SHARP)','2007','FW','18','','08-04-1989','2','184','72');
INSERT INTO player VALUES ('2009152',N'정찬중','K10','JEONG. CHANJOONG','','2009','FW','17','','06-06-1986','2','182','72');
INSERT INTO player VALUES ('2011032',N'김석','K10','KIM, SEOK','','2012','FW','20','','01-02-1989','1','194','85');
INSERT INTO player VALUES ('2011100',N'탁준석','K10','TAK, 06SUK','','2011','FW','11','','08-03-1988','1','178','69');
INSERT INTO player VALUES ('2000011',N'정호곤','K06','','','2010','DF','','','11-03-1971','1','172','77');
INSERT INTO player VALUES ('2000012',N'최경훈','K06','','','','DF','','','05-01-1971','1','','');
INSERT INTO player VALUES ('2000013',N'정동훈','K06','','','2010','DF','','','11-06-1975','1','180','88');
INSERT INTO player VALUES ('2000014',N'정남표','K06','','','2005','DF','','','08-01-1974','2','180','77');
INSERT INTO player VALUES ('2000015',N'정광재','K06','','','2005','DF','','','05-05-1978','2','180','75');
INSERT INTO player VALUES ('2000016',N'권혁준','K06','','','2006','DF','','','03-05-1980','1','173','82');
INSERT INTO player VALUES ('2011052',N'정경진','K06','',N'임꺽정','2011','GK','41','','07-02-1988','2','186','78');
INSERT INTO player VALUES ('2012076',N'정용대','K06','','','2012','GK','40','','11-10-1989','1','189','83');
INSERT INTO player VALUES ('2010108',N'정지혁','K06','','','2010','GK','31','','02-11-1991','1','187','77');
INSERT INTO player VALUES ('2010059',N'박유석','K06','',N'터프가이','2010','GK','1','','10-06-1987','2','186','78');
INSERT INTO player VALUES ('2011053',N'정진우','K06','',N'터프가이','2011','DF','33','','02-25-1993','1','180','76');
INSERT INTO player VALUES ('2007185',N'정학철','K06','','','2005','DF','3','','07-11-1982','2','176','73');
INSERT INTO player VALUES ('2007193',N'류병훈','K06','','','2005','DF','17','','03-07-1986','2','184','68');
INSERT INTO player VALUES ('2011055',N'최준홍','K06','',N'말머리','2011','DF','2','','11-04-1988','1','178','70');
INSERT INTO player VALUES ('2011046',N'서용혁','K06','',N'터프가이','2011','DF','34','','02-07-1988','1','183','79');
INSERT INTO player VALUES ('2010058',N'심재원','K06','',N'도날드 덕','2010','DF','5','','11-03-1987','1','184','77');
INSERT INTO player VALUES ('2007123',N'김임생','K04','','','','DF','20','','09-11-1981','1','183','80');
INSERT INTO player VALUES ('2007022',N'장형석','K04','','','','DF','36','','07-07-1982','1','181','72');
INSERT INTO player VALUES ('2012058',N'박진성','K04','','','','DF','35','','10-08-1993','1','184','76');
INSERT INTO player VALUES ('2009125',N'이거룩','K04','','','','DF','4','','10-06-1986','1','183','77');
INSERT INTO player VALUES ('2010001',N'이정민','K04','','','','DF','3','','07-10-1987','1','183','78');
INSERT INTO player VALUES ('2012134',N'페르난도','K04','','','','DF','44','','01-02-1988','1','178','74');
INSERT INTO player VALUES ('2000094',N'김무건','K03','KIM, MUGYUN','','','DF','','','05-03-1971','1','','');
INSERT INTO player VALUES ('2007001',N'정병지','K03','JEONG, BYUNGJI','','2011','GK','1','','08-04-1980','1','184','77');
INSERT INTO player VALUES ('2011069',N'최주호','K03','CHOI, JUHO','','2011','GK','51','','07-07-1992','1','185','75');
INSERT INTO player VALUES ('2007130',N'김대희','K03','KIM, DAEHEE','','2010','GK','31','','04-04-1984','1','192','88');
INSERT INTO player VALUES ('2009133',N'김준호','K03','KIM, 06HO','','2009','GK','21','','03-04-1983','1','185','77');
INSERT INTO player VALUES ('2011065',N'허인무','K03','HEO, INMOO','','2011','GK','41','','02-04-1988','1','187','81');
INSERT INTO player VALUES ('2011056',N'강용','K03','KANG, YONG','','2011','DF','2','','07-01-1989','1','179','72');
INSERT INTO player VALUES ('2007080',N'고병운','K03','GO, BYUNGWOON','','2006','DF','16','','09-09-1983','1','180','73');
INSERT INTO player VALUES ('2012069',N'정광석','K03','JEONG, KWANGSUK','','2012','DF','39','','10-02-1993','1','183','72');
INSERT INTO player VALUES ('2007002',N'정상훈','K03','JEONG, SANGHUN','','2006','DF','13','','08-06-1983','1','183','76');
INSERT INTO player VALUES ('2012062',N'정석우','K03','JEONG, SEOKWOO','','2012','DF','32','','06-05-1993','1','181','72');
INSERT INTO player VALUES ('2009139',N'정은석','K03','JEONG, EUNSEOK','','2009','DF','5','','10-03-1982','1','185','80');
INSERT INTO player VALUES ('2009030',N'최민서','K03','CHOI, MINSEO','','2009','DF','3','','11-08-1986','2','180','78');
INSERT INTO player VALUES ('2012064',N'성종현','K03','SUNG, JONGHUN','','2012','DF','34','','02-04-1989','1','178','74');
INSERT INTO player VALUES ('2008468',N'싸빅','K03','Jasenko Sabitovic','','2007','DF','4','','03-03-1983','1','185','78');
INSERT INTO player VALUES ('2007277',N'오명관','K03','OH, MYUNGKWAN','','2008','DF','15','','04-04-1984','1','185','76');
INSERT INTO player VALUES ('2012063',N'김동식','K03','KIM, DONGSIK','','2012','MF','33','','05-03-1989','1','183','77');
INSERT INTO player VALUES ('2012067',N'김수길','K03','KIM, SOOKIL','','2012','DF','37','','09-04-1989','1','179','69');
INSERT INTO player VALUES ('2008444',N'김승엽','K03','KIM, SEUNGYUB','','2008','DF','12','','12-10-1985','1','180','74');
INSERT INTO player VALUES ('2007101',N'김종화','K03','','','','DF','25','','04-04-1984','1','182','76');
INSERT INTO player VALUES ('2007190',N'하석주','K03','HA, SEOKJU','','2011','DF','17','','06-02-1978','1','174','71');
INSERT INTO player VALUES ('2010065',N'허제정','K03','HEO, JAE06G','','2010','DF','29','','02-06-1987','1','175','70');
INSERT INTO player VALUES ('2007096',N'홍명보','K03','HONG, MYUNGBO','','2012','DF','20','','12-02-1979','1','181','72');
INSERT INTO player VALUES ('2008472',N'정기남','K03','JEONG, KINAM','','2010','MF','6','','07-01-1981','1','174','72');
INSERT INTO player VALUES ('2011059',N'정상록','K03','JEONG, SANGROK','','2011','MF','14','','08-02-1989','1','173','63');
INSERT INTO player VALUES ('2011068',N'나희근','K03','NA, HEEKEUN','','2011','FW','22','','05-05-1989','1','178','72');
INSERT INTO player VALUES ('2012133',N'레오','K03','','','','MF','45','','09-10-1984','1','179','74');
INSERT INTO player VALUES ('2012124',N'메도','K03','Medvid Ivan','','2012','MF','44','','11-10-1987','1','180','78');
INSERT INTO player VALUES ('2012068',N'최길영','K03','CHOI, KILYOUNG','','2012','MF','38','','04-02-1990','1','172','64');
INSERT INTO player VALUES ('2008203',N'최상인','K03','CHOI, SANGIN','','2005','DF','27','','10-03-1986','1','174','63');
INSERT INTO player VALUES ('2011131',N'옐라','K03','Josko Jelicic','','2012','MF','8','','05-01-1981','1','184','79');
INSERT INTO player VALUES ('2011061',N'유현구','K03','YOU, HYUNGOO','','2011','MF','26','','01-01-1993','1','170','68');
INSERT INTO player VALUES ('2009033',N'김기부','K03','KIM, KIBU','','2009','MF','18','','02-03-1986','2','183','76');
INSERT INTO player VALUES ('2012070',N'김상인','K03','KIM, SANGIN','','2012','DF','40','','11-07-1989','1','178','70');
INSERT INTO player VALUES ('2011062',N'김정운','K03','KIM, 06GWOON','','2011','MF','19','','03-04-1988','1','178','70');
INSERT INTO player VALUES ('2012071',N'김중규','K03','KIM, 06GJYU','','2012','MF','42','','06-06-1989','1','170','64');
INSERT INTO player VALUES ('2012066',N'김창호','K03','KIM, CHANGHO','','2012','MF','36','','04-03-1991','1','175','75');
INSERT INTO player VALUES ('2011063',N'이종범','K03','LEE, JONGBUM','','2011','MF','24','','05-03-1988','1','178','68');
INSERT INTO player VALUES ('2012061',N'남익경','K03','NAM, IKKYUNG','','2012','MF','30','','06-01-1993','1','177','70');
INSERT INTO player VALUES ('2011064',N'윤보영','K03','YOON, BOYOUNG','','2011','FW','23','','07-04-1988','1','177','63');
INSERT INTO player VALUES ('2008443',N'김동국','K03','KIM, DONGGOOK','','2008','FW','10','','08-04-1989','1','185','80');
INSERT INTO player VALUES ('2012060',N'박종완','K03','PARK, JONGWAN','','2012','DF','28','','05-08-1993','1','188','82');
INSERT INTO player VALUES ('2012059',N'김징요','K03','Jorge Claudio','','2011','FW','7',N'브라질','01-10-1985','1','174','70');
INSERT INTO player VALUES ('2010044',N'이철우','K03','LEE, CHULWOO','','2010','FW','9','','09-11-1987','1','185','78');
INSERT INTO player VALUES ('2011057',N'코난','K03','Goram Petreski','','2010','FW','11','','10-05-1982','1','180','76');
INSERT INTO player VALUES ('2000095',N'정민규','K03','JEONG, MINJYU','','2012','MF','35','','11-09-1989','1','178','71');
INSERT INTO player VALUES ('2000062',N'제형진','K01','JAE, HYUNGJIN','','2012','DF','38','','12-06-1989','1','179','75');
INSERT INTO player VALUES ('2000063',N'곽기훈','K01','KWAK, KIHOON','','2012','FW','33','','05-11-1989','1','177','72');
INSERT INTO player VALUES ('2000064',N'최민영','K01','CHOI, MINYOUNG','','2010','FW','37','','07-03-1991','1','174','67');
INSERT INTO player VALUES ('2000071',N'김회택','K07','','','','DF','','','11-10-1976','1','','');
INSERT INTO player VALUES ('2000072',N'서현옥','K07','','','','DF','','','01-10-1979','1','','');
INSERT INTO player VALUES ('2000073',N'정상호','K07','','','','DF','','','05-10-1974','1','','');
INSERT INTO player VALUES ('2000074',N'최철우','K07','','','','DF','','','02-09-1975','1','','');
INSERT INTO player VALUES ('2012081',N'정영광','K07','','','','GK','41','','03-06-1993','1','185','80');
INSERT INTO player VALUES ('2007227',N'최종문','K07','','','','GK','1','','02-10-1980','1','185','76');
INSERT INTO player VALUES ('2012088',N'염동균','K07','','','','GK','31','','06-09-1993','1','189','83');
INSERT INTO player VALUES ('2012089',N'김정래','K07','','','','GK','33','','12-11-1989','1','185','81');
INSERT INTO player VALUES ('2008212',N'강철','K07','','','','DF','3','','02-11-1981','1','178','72');
INSERT INTO player VALUES ('2012077',N'정강선','K07','','','','DF','37','','03-05-1989','1','180','73');
INSERT INTO player VALUES ('2012083',N'정인호','K07','','','','DF','39','','09-06-1993','1','184','79');
INSERT INTO player VALUES ('2007213',N'정태영','K07','','','','DF','7','','08-11-1980','1','180','74');
INSERT INTO player VALUES ('2007209',N'정현수','K07','','','','DF','21','','04-02-1983','1','176','74');
INSERT INTO player VALUES ('2012084',N'정형주','K07','','','','DF','42','','05-06-1989','1','','');
INSERT INTO player VALUES ('2012085',N'정홍철','K07','','','','DF','36','','02-06-1989','1','181','69');
INSERT INTO player VALUES ('2008359',N'마시엘','K07','','','','DF','24','','05-03-1982','1','177','70');
INSERT INTO player VALUES ('2011034',N'김창원','K07','','','','DF','5','','10-07-1985','1','183','75');
INSERT INTO player VALUES ('2012090',N'장경진','K07','','','','DF','34','','06-08-1993','1','184','82');
INSERT INTO player VALUES ('2008425',N'주영호','K07','','','','DF','6','','07-10-1985','1','185','80');
INSERT INTO player VALUES ('2012092',N'홍성요','K07','','','','DF','28','','08-05-1989','1','184','78');
INSERT INTO player VALUES ('2009115',N'정경일','K07','','','','MF','49','','09-08-1990','1','170','65');
INSERT INTO player VALUES ('2011035',N'정길식','K07','','','','MF','12','','10-08-1988','1','178','72');
INSERT INTO player VALUES ('2010030',N'정남일','K07','','','','MF','4','','11-03-1987','1','182','76');
INSERT INTO player VALUES ('2010032',N'정대욱','K07','','','','MF','18','','02-04-1988','1','182','73');
INSERT INTO player VALUES ('2007210',N'정도근','K07','','','','MF','10','','02-03-1982','2','181','69');
INSERT INTO player VALUES ('2012078',N'정동희','K07','','','','MF','38','','06-05-1993','1','174','64');
INSERT INTO player VALUES ('2007102',N'정명곤','K07','','','','MF','2','','12-04-1984','1','177','73');
INSERT INTO player VALUES ('2012079',N'정성진','K07','','','','MF','44','','01-01-1989','1','178','68');
INSERT INTO player VALUES ('2012080',N'정승현','K07','','','','MF','26','','02-08-1989','1','181','71');
INSERT INTO player VALUES ('2012082',N'정요환','K07','','','','MF','25','','03-05-1987','1','170','62');
INSERT INTO player VALUES ('2009100',N'정정겸','K07','','','','MF','13','','09-06-1986','2','172','65');
INSERT INTO player VALUES ('2008428',N'정종현','K07','','','','MF','11','','10-07-1983','1','173','68');
INSERT INTO player VALUES ('2012086',N'노병준','K07','','','','MF','22','','04-09-1989','1','177','67');
INSERT INTO player VALUES ('2012087',N'최종우','K07','','','','MF','43','','11-04-1989','1','176','69');
INSERT INTO player VALUES ('2007305',N'조진원','K07','','','','MF','9','','05-09-1984','1','176','75');
INSERT INTO player VALUES ('2012132',N'실바','K07','','','','MF','45','','06-06-1987','1','173','67');
INSERT INTO player VALUES ('2010031',N'윤용구','K07','','','','MF','15','','08-08-1987','1','168','60');
INSERT INTO player VALUES ('2011127',N'김반','K07','','','','MF','14','','07-10-1984','1','174','69');
INSERT INTO player VALUES ('2011038',N'김영수','K07','','','','MF','30','','08-07-1988','1','175','65');
INSERT INTO player VALUES ('2008423',N'임관식','K07','','','','MF','29','','09-07-1985','1','172','68');
INSERT INTO player VALUES ('2011036',N'이정호','K07','','','','MF','23','','06-04-1988','1','176','71');
INSERT INTO player VALUES ('2011039',N'하기윤','K07','','','','MF','32','','10-03-1992','1','180','65');
INSERT INTO player VALUES ('2010003',N'정대철','K07','','','','FW','20','','10-08-1987','1','183','78');
INSERT INTO player VALUES ('2010154',N'꼬레아','K07','','','','FW','16','','11-08-1984','1','172','70');
INSERT INTO player VALUES ('2007214',N'노상래','K07','','','','FW','8','','12-12-1980','1','175','74');
INSERT INTO player VALUES ('2009149',N'성한수','K07','','','','FW','40','','10-03-1986','2','177','69');
INSERT INTO player VALUES ('2009161',N'세자르','K07','','','','FW','17','','09-12-1983','1','180','78');
INSERT INTO player VALUES ('2012032',N'조병호','K07','','','','FW','27','','01-04-1987','1','177','75');
INSERT INTO player VALUES ('2011120',N'찌코','K07','','','','FW','27','','02-01-1985','1','180','67');
INSERT INTO player VALUES ('2010037',N'하성룡','K07','','','','FW','35','','03-02-1992','1','179','68');
INSERT INTO player VALUES ('2012091',N'홍복표','K07','','','','FW','19','','03-10-1989','1','182','73');
INSERT INTO player VALUES ('2000081',N'김윤환','K05','','','','DF','','','04-05-1971','1','','');
INSERT INTO player VALUES ('2000082',N'정은철','K05','','','','DF','','','05-05-1978','1','','');
INSERT INTO player VALUES ('2000083',N'김경춘','K05','','','','DF','','','06-04-1979','1','','');
INSERT INTO player VALUES ('2000084',N'최동우','K05','','','','DF','','','03-11-1980','1','','');
INSERT INTO player VALUES ('2000085',N'전명구','K05','','','','DF','','','07-03-1979','1','','');
INSERT INTO player VALUES ('2000086',N'박경치','K05','','','','DF','','','06-01-1979','1','','');
INSERT INTO player VALUES ('2007106',N'정이섭','K05','JEONG, ISUB',N'쾌남','2012','GK','45','','06-04-1984','1','185','78');
INSERT INTO player VALUES ('2012007',N'최관민','K05','CHOI, KWANMIN','','2012','GK','31','','08-05-1989','1','188','85');
INSERT INTO player VALUES ('2008179',N'최동우','K05','','','','GK','60','','03-11-1980','1','187','78');
INSERT INTO player VALUES ('2008138',N'김용발','K05','KIM, YONGBAL','','2004','GK','18','','09-03-1983','1','183','77');
INSERT INTO player VALUES ('2012006',N'김창민','K05','KIM, CHANGMIN',N'고릴라','2012','GK','1','','10-01-1990','1','191','87');
INSERT INTO player VALUES ('2010010',N'정대건','K05','JEONG, DAEKEON','','2010','DF','26','','11-04-1987','1','183','78');
INSERT INTO player VALUES ('2007159',N'정봉현','K05','JEONG, BONGHYUN','','2005','MF','23','','07-07-1984','1','188','74');
INSERT INTO player VALUES ('2012009',N'정창민','K05','JEONG, CHANGMIN',N'야생마','2012','DF','36','','12-09-1989','1','181','68');
INSERT INTO player VALUES ('2012005',N'최동혁','K05','CHOI, DONGHYUK',N'백호','2012','DF','23','','01-04-1989','1','185','78');
INSERT INTO player VALUES ('2012012',N'백인석','K05','BAEK, INSEOK',N'떡맨','2012','MF','40','','08-08-1989','1','179','72');
INSERT INTO player VALUES ('2008391',N'서혁수','K05','SEO, HYUKSU',N'맷돌','2008','DF','6','','01-10-1983','1','178','77');
INSERT INTO player VALUES ('2012004',N'안광호','K05','AN, KWANGHO',N'왕깡','2012','DF','15','','10-01-1989','1','190','78');
INSERT INTO player VALUES ('2009076',N'임종훈','K05','LIM, HONGHUN',N'꺼시','2009','DF','31','','02-06-1986','1','182','74');
INSERT INTO player VALUES ('2007148',N'이진철','K05','LEE, JINCHEUL','','2006','DF','4','','03-03-1981','1','187','75');
INSERT INTO player VALUES ('2009061',N'한종성','K05','HAN, JONGSUNG','','2009','DF','13','','04-01-1987','1','177','70');
INSERT INTO player VALUES ('2009160',N'호제리오','K05','Rogerio Prateat',N'저승사자','2009','DF','3','','09-03-1983','1','185','85');
INSERT INTO player VALUES ('2007031',N'황승주','K05','','','','DF','98','','09-05-1982','1','176','68');
INSERT INTO player VALUES ('2010023',N'고관영','K05','KO, KWANYOUNG',N'까우','2010','MF','32','','07-12-1991','1','180','72');
INSERT INTO player VALUES ('2007155',N'정경량','K05','JEONG, KYUNGRYANG','','2006','MF','19','','05-12-1983','1','173','65');
INSERT INTO player VALUES ('2010025',N'정은익','K05','','','','MF','35','','09-03-1991','1','176','63');
INSERT INTO player VALUES ('2012001',N'레오마르','K05','Leo03 Leiria',N'레오','2012','MF','5','','06-06-1981','1','183','77');
INSERT INTO player VALUES ('2008269',N'명재용','K05','MYUNG, JAEYOENG','','2007','MF','7','','07-02-1983','2','173','63');
INSERT INTO player VALUES ('2007149',N'변재섭','K05','BYUN, JAESUB',N'작은탱크','2007','MF','11','','08-09-1985','2','170','63');
INSERT INTO player VALUES ('2012002',N'보띠','K05','Raphael JoseBotti Zacarias Sena','Botti','2012','MF','10','','09-02-1991','1','174','68');
INSERT INTO player VALUES ('2011123',N'비에라','K05','Vieira','','2011','MF','21','','10-02-1984','1','176','73');
INSERT INTO player VALUES ('2008460',N'서동원','K05','SEO, DONGWON','','2008','MF','22','','11-08-1985','1','184','78');
INSERT INTO player VALUES ('2010019',N'안대현','K05','AN, DAEHYUN','','2010','MF','25','','12-08-1987','1','179','72');
INSERT INTO player VALUES ('2010018',N'양현정','K05','YANG, HYUN06G','','2010','MF','14','','01-07-1987','1','176','72');
INSERT INTO player VALUES ('2010022',N'유원섭','K05','YOU, WONSUOB',N'앙마','2010','MF','37','','02-05-1991','1','180','77');
INSERT INTO player VALUES ('2012008',N'김수철','K05','KIM, SUCHEUL','','2012','MF','34','','03-05-1989','1','171','68');
INSERT INTO player VALUES ('2012013',N'임다한','K05','LIM, DAHAN',N'달마','2012','DF','39','','04-07-1989','1','181','67');
INSERT INTO player VALUES ('2007087',N'전경준','K05','JEON, KYOUNGJOON','','2001','MF','16','','10-09-1983','1','178','68');
INSERT INTO player VALUES ('2010021',N'이영훈','K05','LEE, YOUNGHOON',N'깐돌이','2010','MF','27','','05-03-1991','1','178','71');
INSERT INTO player VALUES ('2011028',N'추운기','K05','CHOO, WOONKI',N'코알라','2011','MF','17','','03-04-1988','1','173','69');
INSERT INTO player VALUES ('2008393',N'하은철','K05','HA, EUNCHEUL','','2008','MF','29','','06-06-1985','1','176','69');
INSERT INTO player VALUES ('2011030',N'고민기','K05','GO, MINGI','','2011','FW','24','','01-07-1988','1','178','70');
INSERT INTO player VALUES ('2008143',N'정도훈','K05','JEONG, DOHOON',N'폭격기','2005','FW','9','','07-07-1980','1','182','77');
INSERT INTO player VALUES ('2012011',N'정연건','K05','JEONG, YEONGUN','','2012','FW','44','','12-03-1991','1','188','77');
INSERT INTO player VALUES ('2011002',N'정현기','K05','JEONG, HYUNKI','','2011','FW','28','','08-03-1992','1','190','82');
INSERT INTO player VALUES ('2011003',N'남궁도','K05','NAM, KUNGDO','','2011','FW','33','','04-06-1992','1','186','80');
INSERT INTO player VALUES ('2010101',N'문태혁','K05','MOON, TAEHYUK','','2012','FW','41','','09-03-1993','1','178','74');
INSERT INTO player VALUES ('2008392',N'최성배','K05','CHOI, SUNGBAE',N'흑상어','2008','FW','8','','10-11-1985','2','181','76');
INSERT INTO player VALUES ('2012125',N'에드밀손','K05','Edmilson','EDY','2012','FW','20','','11-05-1978','1','184','79');
INSERT INTO player VALUES ('2012003',N'쿠키','K05','','','','FW','99','','12-04-1981','1','170','76');
INSERT INTO player VALUES ('2000087',N'정은익','K05','JEONG, EUNIK','','2010','FW','35','','09-03-1991','1','176','65');
INSERT INTO player VALUES ('2000091',N'이순호','K03','LEE, SOONHO','','','DF','','','10-01-1972','1','','');
INSERT INTO player VALUES ('2000092',N'유동관','K03','YOU, DONGKWAN','','','DF','','','12-05-1973','1','','');
INSERT INTO player VALUES ('2000093',N'박기동','K03','PARK, GIDONG','','','DF','','','01-05-1971','1','','');
INSERT INTO player VALUES ('2011111',N'김반코비','K02','','','','MF','47','','08-02-1985','1','185','78');
INSERT INTO player VALUES ('2012020',N'김선우','K02','KIM, SUNWOO','','','FW','33','','01-04-1988','1','174','68');
INSERT INTO player VALUES ('2011074',N'김여성','K02','KIM, YEOSUNG','','','MF','36','','05-01-1993','1','179','63');
INSERT INTO player VALUES ('2007064',N'김용우','K02','KIM, YONGWOO','','','FW','27','','02-07-1987','1','175','70');
INSERT INTO player VALUES ('2012019',N'김종민','K02','KIM, JONGMIN','','','MF','30','','01-09-1993','1','174','65');
INSERT INTO player VALUES ('2008437',N'박용훈','K02','PARK, YONGHOON','','','MF','9','','11-03-1989','1','175','67');
INSERT INTO player VALUES ('2008436',N'김만근','K02','KIM, MANKEUN','','','FW','34','','03-11-1987','1','177','67');
INSERT INTO player VALUES ('2007070',N'김재민','K02','KIM, JAEMIN','','','MF','35','','04-05-1988','1','180','71');
INSERT INTO player VALUES ('2007043',N'김현두','K02','KIM, HYUNDOO','','','MF','12','','05-11-1983','1','176','68');
INSERT INTO player VALUES ('2012017',N'이성용','K02','LEE, SUNGYONG','','','DF','20','','06-12-1985','1','173','70');
INSERT INTO player VALUES ('2012018',N'하태근','K02','HA, TAEKEUN','','','MF','29','','01-07-1993','1','182','75');
INSERT INTO player VALUES ('2012122',N'미트로','K02','Mitrovic Slavisa','','','FW','19',N'보스니아','05-07-1987','1','192','89');
INSERT INTO player VALUES ('2007048',N'최건하','K02','CHOI, KUNHA','','','FW','18','','07-07-1981','1','180','75');
INSERT INTO player VALUES ('2010168',N'산드로','K02','Sandro Cardoso Dos Santos','','','FW','13',N'브라질','08-03-1990','1','182','78');
INSERT INTO player VALUES ('2012023',N'윤화평','K02','YOON, HWAPYUNG','','','FW','42','','09-03-1993','1','182','74');
INSERT INTO player VALUES ('2012022',N'김관희','K02','KIM, KWANHEE','','','FW','39','','10-06-1993','1','180','70');
INSERT INTO player VALUES ('2000051',N'김광래','K09','','','','DF','','','11-03-1974','1','','');
INSERT INTO player VALUES ('2000052',N'김춘석','K09','','','','DF','','','03-02-1979','1','','');
INSERT INTO player VALUES ('2000053',N'조재흠','K09','','','','DF','','','12-03-1979','1','','');
INSERT INTO player VALUES ('2000054',N'김영진','K09','','','','DF','','','01-10-1973','1','','');
INSERT INTO player VALUES ('2000055',N'정귀화','K09','','','','DF','','','02-03-1980','1','','');
INSERT INTO player VALUES ('2012094',N'최동석','K09','','','','GK','1','','03-05-1991','1','190','89');
INSERT INTO player VALUES ('2010125',N'백민철','K09','','','','GK','21','','03-07-1987','1','185','78');
INSERT INTO player VALUES ('2007236',N'조의손','K09','','','','GK','44','','12-01-1970','1','192','87');
INSERT INTO player VALUES ('2011018',N'우태식','K09','','','','GK','31','','08-01-1993','1','185','75');
INSERT INTO player VALUES ('2010117',N'정동진','K09','','','','DF','4','','04-01-1991','1','182','74');
INSERT INTO player VALUES ('2008414',N'정성일','K09','','','','DF','19','','05-04-1984','1','178','75');
INSERT INTO player VALUES ('2012093',N'정치곤','K09','','','','DF','17','','06-07-1993','1','183','76');
INSERT INTO player VALUES ('2012095',N'최요셉','K09','','','','DF','5','','03-12-1990','1','183','75');
INSERT INTO player VALUES ('2010119',N'최용호','K09','','','','DF','14','','06-03-1991','1','182','69');
INSERT INTO player VALUES ('2007068',N'최정석','K09','','','','DF','6','','07-04-1987','1','182','78');
INSERT INTO player VALUES ('2007266',N'손현준','K09','','','','DF','45','','08-03-1982','1','175','70');
INSERT INTO player VALUES ('2011012',N'안성훈','K09','','','','MF','2','','11-09-1992','1','176','63');
INSERT INTO player VALUES ('2008420',N'김상헌','K09','','','','DF','25','','11-10-1985','2','185','80');
INSERT INTO player VALUES ('2012102',N'박성호','K09','','','','DF','34','','07-04-1996','1','184','71');
INSERT INTO player VALUES ('2007225',N'이윤열','K09','','','','DF','3','','09-04-1984','1','185','79');
INSERT INTO player VALUES ('2009048',N'정도용','K09','','','','MF','40','','10-05-1986','1','168','68');
INSERT INTO player VALUES ('2011072',N'정민성','K09','','','','MF','24','','11-05-1992','1','175','64');
INSERT INTO player VALUES ('2011008',N'조재필','K09','','','','MF','41','','12-05-1992','1','180','70');
INSERT INTO player VALUES ('2012096',N'조현국','K09','','','','MF','37','','01-03-1993','1','172','65');
INSERT INTO player VALUES ('2010049',N'안드레','K09','','','','MF','18',N'브라질','02-11-1982','1','172','69');
INSERT INTO player VALUES ('2012097',N'안상현','K09','','','','MF','33','','05-03-1996','1','176','67');
INSERT INTO player VALUES ('2012098',N'우진석','K09','','','','MF','39','','03-08-1989','1','176','70');
INSERT INTO player VALUES ('2007133',N'유상수','K09','','','','MF','43','','04-08-1983','2','175','67');
INSERT INTO player VALUES ('2010048',N'김영표','K09','','','','MF','12','','05-25-1987','1','176','66');
INSERT INTO player VALUES ('2012100',N'김준기','K09','','','','MF','36','','06-04-1992','1','183','74');
INSERT INTO player VALUES ('2012101',N'김지남','K09','','','','MF','42','','07-11-1994','1','183','68');
INSERT INTO player VALUES ('2008413',N'박광민','K09','','','','FW','23','','08-01-1986','1','180','70');
INSERT INTO player VALUES ('2009051',N'박창근','K09','','','','MF','27','','10-08-1993','2','170','63');
INSERT INTO player VALUES ('2010118',N'이원권','K09','','','','MF','13','','08-11-1991','1','173','65');
INSERT INTO player VALUES ('2010120',N'정병채','K09','','','','FW','15','','09-04-1991','1','180','72');
INSERT INTO player VALUES ('2009046',N'정성재','K09','','','','MF','8','','10-09-1986','2','178','72');
INSERT INTO player VALUES ('2012119',N'뚜따','K09','','','','FW','99',N'브라질','11-06-1984','1','187','84');
INSERT INTO player VALUES ('2012105',N'마르코','K09','','','','FW','11',N'브라질','03-12-1986','1','175','77');
INSERT INTO player VALUES ('2011005',N'최성호','K09','','','','FW','30','','12-07-1992','1','187','73');
INSERT INTO player VALUES ('2011108',N'최윤화','K09','','','','MF','16','','01-06-1988','1','175','67');
INSERT INTO player VALUES ('2009047',N'최정환','K09','','','','FW','20','','02-01-1987','1','178','70');
INSERT INTO player VALUES ('2009005',N'왕정현','K09','','','','FW','28','','03-08-1986','2','181','73');
INSERT INTO player VALUES ('2012099',N'김정수','K09','','','','FW','7','','08-01-1990','1','184','74');
INSERT INTO player VALUES ('2012103',N'김원광','K09','','','','FW','22','','04-08-1995','1','183','68');
INSERT INTO player VALUES ('2009044',N'진순진','K09','','','','MF','26','','01-03-1984','2','180','78');
INSERT INTO player VALUES ('2010053',N'이태욱','K09','','','','FW','9','','05-03-1991','1','173','66');
INSERT INTO player VALUES ('2012104',N'한동원','K09','','','','FW','32','','06-04-1996','1','174','61');
INSERT INTO player VALUES ('2011004',N'한정화','K09','','','','FW','29','','06-10-1992','1','173','63');
INSERT INTO player VALUES ('2010164',N'히카르도','K09','','','','MF','10',N'브라질','08-06-1986','1','189','71');
INSERT INTO player VALUES ('2011082',N'권정혁','K01','KWON, 06GHYUK','','2011','GK','1','','02-08-1988','1','195','80');
INSERT INTO player VALUES ('2009070',N'최창주','K01','CHOI, CHANGZOO','','2009','GK','40','','07-09-1982','1','187','86');
INSERT INTO player VALUES ('2007020',N'서동명','K01','SEO, DONGMYUNG','','2012','GK','21','','04-05-1984','1','196','94');
INSERT INTO player VALUES ('2008410',N'양지원','K01','YANG, JIWON','','2008','GK','45','','08-04-1984','1','181','75');
INSERT INTO player VALUES ('2012039',N'이무림','K01','LEE, MOOLIM','','2012','GK','31','','09-04-1989','1','185','79');
INSERT INTO player VALUES ('2012034',N'정윤구','K01','JEONG, YOONGOO','','2012','DF','20','','01-09-1989','1','182','75');
INSERT INTO player VALUES ('2011106',N'끌레베르','K01','Cleber Arild','','2011','DF','3',N'브라질','10-01-1979','1','186','79');
INSERT INTO player VALUES ('2011080',N'최경삼','K01','CHOI, GYUNGSAM','','2011','DF','25','','06-06-1988','1','188','74');
INSERT INTO player VALUES ('2007004',N'최종욱','K01','CHOI, JONGWOOK','','2007','DF','29','','11-01-1985','1','185','74');
INSERT INTO player VALUES ('2012035',N'변성환','K01','BYUN, SUNGHWAN','','2012','DF','23','','11-12-1989','1','176','69');
INSERT INTO player VALUES ('2008366',N'손상호','K01','SON, SANGHO','','2007','DF','28','','04-05-1984','1','187','78');
INSERT INTO player VALUES ('2012044',N'유재형','K01','YOU, JAEHYUNG','','2012','DF','39','','12-08-1987','1','180','79');
INSERT INTO player VALUES ('2011077',N'김세권','K01','KIM, SAEKWON','','2011','DF','4','','01-06-1988','1','184','80');
INSERT INTO player VALUES ('2009069',N'하성용','K01','HA, SUNGYONG','','2009','DF','43','','05-10-1986','1','179','75');
INSERT INTO player VALUES ('2010082',N'한정일','K01','HAN, JEUNGIL','','2010','DF','41','','03-03-1987','1','172','65');
INSERT INTO player VALUES ('2010054',N'정건형','K01','JEONG, KUNHYUNG','','2010','MF','17','','11-09-1989','1','176','70');
INSERT INTO player VALUES ('2009058',N'정도균','K01','JEONG, DOKYUN','','2009','MF','6','','02-01-1987','1','184','78');
INSERT INTO player VALUES ('2011083',N'최기욱','K01','CHOI, KIWOOK','','2011','MF','18','','03-12-1988','1','175','68');
INSERT INTO player VALUES ('2012028',N'최진섭','K01','CHOI, JINSUP','','2012','MF','2','','11-03-1987','1','179','68');
INSERT INTO player VALUES ('2011079',N'서덕규','K01','SEO, DOUKGUY','','2011','DF','5','','04-10-1988','1','182','72');
INSERT INTO player VALUES ('2012130',N'에디','K01','Edmilson Alves','','2012','MF','7',N'브라질','05-02-1986','1','182','70');
INSERT INTO player VALUES ('2009055',N'김길용','K01','KIM, KILYONG','','2009','MF','22','','06-03-1986','2','183','78');
INSERT INTO player VALUES ('2012036',N'김윤섭','K01','KIM, YOONSUB','','2012','MF','26','','07-07-1989','1','184','77');
INSERT INTO player VALUES ('2012029',N'김천수','K01','KIM, CHUNSU','','2012','MF','9','','09-07-1991','1','174','65');
INSERT INTO player VALUES ('2012033',N'장성욱','K01','01G, SUNGWOOK','','2012','MF','19','','01-09-1989','1','174','71');
INSERT INTO player VALUES ('2007023',N'장철민','K01','01G, CHULMIN','','2007','MF','24','','08-05-1982','1','179','76');
INSERT INTO player VALUES ('2011084',N'전광철','K01','JEON, KWANGCHEOL','','2011','MF','34','','09-07-1992','1','186','74');
INSERT INTO player VALUES ('2012045',N'전재운','K01','JEON, JAEWOON','','2012','MF','42','','05-06-1991','1','177','67');
INSERT INTO player VALUES ('2007008',N'박정수','K01','PARK, JEONGSOO','','2003','MF','8','','10-11-1979','1','170','61');
INSERT INTO player VALUES ('2012042',N'박주영','K01','PARK, HUYOUNG','','2012','MF','36','','03-05-1989','1','172','65');
INSERT INTO player VALUES ('2012040',N'김원희','K01','KIM, WONHEE','','2012','MF','32','','11-04-1993','1','178','71');
INSERT INTO player VALUES ('2012041',N'곽기훈','K01','','','','FW','33','','05-11-1989','1','177','72');
INSERT INTO player VALUES ('2007010',N'정현석','K01','JEONG, HYUNSEOK','','2011','FW','16','','05-05-1977','1','178','70');
INSERT INTO player VALUES ('2011105',N'마르코스','K01','03cos Antonio','','2011','FW','44',N'브라질','07-04-1987','1','170','73');
INSERT INTO player VALUES ('2010045',N'최규선','K01','CHOI, GYUSUN','','2010','FW','15','','12-09-1991','1','182','66');
INSERT INTO player VALUES ('2012129',N'알리송','K01','Alison Barros Moraes','','','FW','14',N'브라질','01-06-1992','1','171','60');
INSERT INTO player VALUES ('2012038',N'김태유','K01','KIM, TAEYOO','','2012','FW','30','','01-10-1989','1','175','64');
INSERT INTO player VALUES ('2012030',N'박성훈','K01','','','','FW','10','','04-07-1989','1','187','83');
INSERT INTO player VALUES ('2012037',N'이인석','K01','LEE, INSUK','','2012','FW','27','','07-08-1989','1','181','74');
INSERT INTO player VALUES ('2011104',N'파울링뇨','K01','03cos Paulo Paulrini','','2011','FW','11',N'브라질','04-03-1987','1','174','75');
INSERT INTO player VALUES ('2012031',N'현영민','K01','HYUN, YOUNGMIN','','2012','FW','13','','02-12-1989','1','179','73');
INSERT INTO player VALUES ('2000061',N'홍인기','K01','HONG, INKI','','2008','DF','35','','03-03-1989','1','182','75');
INSERT INTO player VALUES ('2007114',N'정기동','K04','','','','MF','6','','12-01-1981','1','171','66');
INSERT INTO player VALUES ('2010005',N'정기형','K04','','','','MF','19','','10-07-1987','1','173','64');
INSERT INTO player VALUES ('2012055',N'정정현','K04','','','','MF','32','','01-04-1989','1','176','68');
INSERT INTO player VALUES ('2007122',N'정한윤','K04','','','','MF','14','','11-07-1984','1','185','74');
INSERT INTO player VALUES ('2007137',N'남기일','K04','','','','MF','29','','04-08-1984','1','177','69');
INSERT INTO player VALUES ('2012131',N'무스타파','K04','','','','MF','77','','08-01-1985','1','180','73');
INSERT INTO player VALUES ('2012056',N'최정주','K04','','','','MF','33','','05-06-1989','1','177','73');
INSERT INTO player VALUES ('2010004',N'조현호','K04','','','','MF','22','','07-07-1987','1','183','71');
INSERT INTO player VALUES ('2007125',N'윤정춘','K04','','','','MF','17','','06-02-1983','1','173','66');
INSERT INTO player VALUES ('2011103',N'장경호','K04','','','','MF','39','','07-02-1993','1','174','66');
INSERT INTO player VALUES ('2008209',N'이문식','K04','','','','MF','10','','08-10-1981','1','173','66');
INSERT INTO player VALUES ('2008457',N'곽경근','K04','GWAK, JYUNGKEUN',N'골든맨','2008','FW','9','','10-10-1982','1','184','81');
INSERT INTO player VALUES ('2012120',N'다보','K04','Chelck Ou03 Dabo','','2012','FW','63','','','1','183','76');
INSERT INTO player VALUES ('2007126',N'최성철','K04','CHOI, SUNGCHUL',N'코미디언','2007','FW','28','','09-03-1985','1','190','78');
INSERT INTO player VALUES ('2007153',N'비탈리','K04','VITALIY','','2012','FW','24','','04-05-1979','1','183','74');
INSERT INTO player VALUES ('2009026',N'안승인','K04','AN, SEUNGIN',N'안뽕','2009','FW','13','','10-03-1983','1','182','75');
INSERT INTO player VALUES ('2011019',N'윤원철','K04','','','','FW','8','','06-01-1989','1','184','75');
INSERT INTO player VALUES ('2009027',N'김성재','K04','KIM, SUNGJAE',N'까치,돌쇠','2009','FW','11','','11-05-1986','1','178','67');
INSERT INTO player VALUES ('2007135',N'김원식','K04','KIM, WONSHIK',N'뺀, 밥식이','2006','FW','27','','12-05-1983','1','172','64');
INSERT INTO player VALUES ('2012057',N'김종민','K04','KIM, JONGMIN','','2012','FW','34','','01-08-1993','1','184','77');
INSERT INTO player VALUES ('2011020',N'박필석','K04','PARK, PILSUK',N'장신','2011','FW','18','','01-07-1988','1','190','83');
INSERT INTO player VALUES ('2010084',N'제프유','K04','JEFF JI YOUNG','','2011','FW','16',N'미국','02-10-1988','1','184','76');
INSERT INTO player VALUES ('2000026',N'롤란','K04','','','2010','FW','',N'리투아니아','','','184','81');
INSERT INTO player VALUES ('2000027',N'셀라하틴','K04','Selahattin','','2012','FW','11',N'김탈리아','','','180','75');
INSERT INTO player VALUES ('2000031',N'차경복','K08','','','2008','DF','','','10-01-1977','1','','');
INSERT INTO player VALUES ('2000032',N'정학범','K08','','','','','','','','','','');
INSERT INTO player VALUES ('2000033',N'안익수','K08','','','','','','','','','','');
INSERT INTO player VALUES ('2000034',N'차상광','K08','','','','','','','','','','');
INSERT INTO player VALUES ('2009045',N'권찬수','K08','KWON, CHANSOO','','','GK','21','','03-05-1984','2','183','77');
INSERT INTO player VALUES ('2012107',N'정경두','K08','JEONG, KYOUNGDOO','','','GK','41','','','1','194','76');
INSERT INTO player VALUES ('2007255',N'정해운','K08','JEONG, HAEWOON','','','GK','1','','04-12-1983','2','185','79');
INSERT INTO player VALUES ('2009101',N'양영민','K08','YANG, YOUNGMIN','','','GK','31','','05-07-1984','1','190','80');
INSERT INTO player VALUES ('2011087',N'가이모토','K08','KAIMOTO KOJIRO','','','DF','3','','06-10-1987','1','182','77');
INSERT INTO player VALUES ('2012108',N'정두영','K08','JEONG, DOYOUNG','','','DF','30','','07-10-1990','1','181','75');
INSERT INTO player VALUES ('2012118',N'정명휘','K08','JEONG, MYONGHWI','','','DF','37','','08-05-1991','1','185','76');
INSERT INTO player VALUES ('2007329',N'정영철','K08','JEONG, YOUNGCHUL','','','DF','5','','07-06-1986','1','183','80');
INSERT INTO player VALUES ('2007259',N'정정재','K08','JEONG, 06GJAE','','','DF','13','','08-05-1984','2','184','80');
INSERT INTO player VALUES ('2007186',N'정현수','K08','JEONG, HYUNSOO','','','DF','15','','09-03-1983','2','186','80');
INSERT INTO player VALUES ('2007089',N'노태경','K08','NO, TAEKYOUNG','','','DF','25','','10-04-1982','1','175','68');
INSERT INTO player VALUES ('2009098',N'문삼진','K08','MOON, SAMJIN','','','DF','2','','03-03-1983','1','173','68');
INSERT INTO player VALUES ('2012111',N'민경인','K08','MIN, KYUNGIN','','','DF','12','','09-05-1989','1','177','71');
INSERT INTO player VALUES ('2011091',N'최종남','K08','CHOI, JONGNAM','','','DF','34','','11-11-1986','1','182','76');
INSERT INTO player VALUES ('2007055',N'최충균','K08','CHOI, CHOONGKYUN','','','DF','20','','12-06-1983','1','184','70');
INSERT INTO player VALUES ('2010034',N'배진수','K08','BAE, JINSOO','','','DF','38','','01-01-1986','1','178','72');
INSERT INTO player VALUES ('2008471',N'김영진','K08','KIM, YOUNGJIN','','','DF','23','','02-03-1982','2','180','75');
INSERT INTO player VALUES ('2008399',N'임규식','K08','LIM, KYUSIK','','','DF','27','','09-05-1985','1','182','75');
INSERT INTO player VALUES ('2012106',N'곽치국','K08','KWAK, CHIGOOG','','','MF','32','','03-04-1989','1','170','68');
INSERT INTO player VALUES ('2009095',N'정상식','K08','JEONG, SANGSIK','','','MF','4','','04-12-1986','1','184','71');
INSERT INTO player VALUES ('2011086',N'정용희','K08','JEONG, YONGHEE','','','MF','18','','05-10-1988','1','178','70');
INSERT INTO player VALUES ('2012109',N'노규영','K08','','','','MF','33','','06-04-1988','1','180','83');
INSERT INTO player VALUES ('2010126',N'최강조','K08','CHOI, KANGJO','','','MF','6','','07-01-1990','1','165','57');
INSERT INTO player VALUES ('2008171',N'최남열','K08','CHOI, NAMRYUL','','','MF','8','','07-05-1980','2','178','70');
INSERT INTO player VALUES ('2011088',N'백영철','K08','BAEK, YOUNGCHUL','','','MF','22','','11-11-1988','1','177','71');
INSERT INTO player VALUES ('2007242',N'조태용','K08','CHO, TAEYONG','','','MF','7','','11-10-1980','1','174','67');
INSERT INTO player VALUES ('2012117',N'올리베','K08','Alcir de Oliveira fonseca','','','MF','29',N'브라질','08-11-1987','1','175','73');
INSERT INTO player VALUES ('2011128',N'김리네','K08','Ricardo Irineu','','','MF','26',N'브라질','12-07-1987','1','172','69');
INSERT INTO player VALUES ('2012128',N'쟈스민','K08','Jasmin Mujidza','','','MF','33',N'크로아티아','02-03-1984','1','180','78');
INSERT INTO player VALUES ('2012114',N'전재호','K08','CHUN, JAEHO','','','MF','14','','08-08-1989','1','168','64');
INSERT INTO player VALUES ('2008131',N'김진호','K08','KIM, JINHO','','','MF','11','','02-08-1983','1','174','68');
INSERT INTO player VALUES ('2012115',N'이낙훈','K08','LEE, NAKHOON','','','MF','35','','09-12-1989','1','172','62');
INSERT INTO player VALUES ('2007100',N'홍도표','K08','HONG, DOPYO','','','MF','9','','10-07-1983','1','173','66');
INSERT INTO player VALUES ('2010127',N'정대의','K08','JEONG, DAEEUI','','','FW','19','','11-05-1987','1','174','70');
INSERT INTO player VALUES ('2009084',N'정우재','K08','JEONG, WOOJAE','','','FW','24','','12-09-1986','1','173','71');
INSERT INTO player VALUES ('2007192',N'샤샤','K08','Drakulic sasa','','','FW','10','','01-08-1982','1','190','84');
INSERT INTO player VALUES ('2012112',N'서관수','K08','SEO, KWANSOO','','','FW','17','','02-02-1990','1','179','74');
INSERT INTO player VALUES ('2011095',N'김성운','K08','KIM, SUNGWOON','','','FW','40','','03-12-1988','1','173','64');
INSERT INTO player VALUES ('2012113',N'김정운','K08','KIM, 06GWOON','','','FW','28','','04-03-1993','1','170','68');
INSERT INTO player VALUES ('2011094',N'장동현','K08','01G, DONGHYUN','','','FW','39','','05-03-1992','1','178','67');
INSERT INTO player VALUES ('2007250',N'황연석','K08','HWANG, YOUNSUCK','','','FW','16','','06-10-1983','1','192','81');
INSERT INTO player VALUES ('2000041',N'정호','K02','JEONG, HO','','','DF','','','07-11-1974','1','','');
INSERT INTO player VALUES ('2000042',N'왕선재','K02','WANG, SUNJAE','','','DF','','','08-03-1979','1','','');
INSERT INTO player VALUES ('2000043',N'코샤','K02','03co Antonio Alvarez Ferreira','','','DF','',N'브라질','08-07-1970','1','','');
INSERT INTO player VALUES ('2000044',N'윤성효','K02','YOON, SUNGHYO','','','DF','','','09-05-1972','1','','');
INSERT INTO player VALUES ('2007067',N'정광수','K02','JEONG, GWANGSOO','','','GK','41','','10-03-1987','1','182','79');
INSERT INTO player VALUES ('2009004',N'최호진','K02','CHOI, HOJIN','','','GK','31','','10-10-1986','1','190','82');
INSERT INTO player VALUES ('2007203',N'조범철','K02','CHO, BUMCHUL','','','GK','21','','11-09-1980','2','185','85');
INSERT INTO player VALUES ('2007035',N'김운재','K02','KIM, WOONJAE','','','GK','1','','12-04-1983','1','182','82');
INSERT INTO player VALUES ('2008429',N'정영선','K02','JEONG, YOUNGSUN','','','DF','16','','03-04-1985','1','184','81');
INSERT INTO player VALUES ('2012021',N'정유진','K02','JEONG, YOUJIN','','','DF','37','','01-06-1993','1','188','76');
INSERT INTO player VALUES ('2011073',N'손승준','K02','SON, SEUNG06','','','DF','32','','02-05-1992','1','186','72');
INSERT INTO player VALUES ('2007007',N'조홍기','K02','CHO, HONGGI','','','DF','15','','04-05-1978','1','175','66');
INSERT INTO player VALUES ('2012027',N'안동원','K02','AN, DONGWON','','','DF','49','','03-09-1992','1','184','78');
INSERT INTO player VALUES ('2012024',N'김강진','K02','KIM, KANGJIN','','','DF','43','','04-04-1996','1','181','65');
INSERT INTO player VALUES ('2007036',N'김병근','K02','KIM, BYOUNGKEUN','','','DF','3','','05-04-1983','1','175','63');
INSERT INTO player VALUES ('2012026',N'김태권','K02','KIM, TAE-KWON','','','DF','46','','06-07-1990','1','180','75');
INSERT INTO player VALUES ('2012014',N'김병국','K02','KIM, BYUNGKOOK','','','DF','2','','01-07-1991','1','183','78');
INSERT INTO player VALUES ('2011075',N'김성환','K02','KIM, SUNGHWAN','','','DF','5','','09-04-1992','1','183','75');
INSERT INTO player VALUES ('2012123',N'가비','K02','Gabriel Popescu','','','MF','10',N'루마니아','07-12-1983','1','177','74');
INSERT INTO player VALUES ('2010089',N'강대희','K02','','','','MF','26','','02-02-1987','1','174','65');
INSERT INTO player VALUES ('2007051',N'고종수','K02','KO, JONGSU','','','MF','22','','08-10-1988','1','176','70');
INSERT INTO player VALUES ('2012015',N'고창현','K02','KO, CHANGHYUN','','','MF','8','','09-09-1993','1','170','64');
INSERT INTO player VALUES ('2009089',N'정기범','K02','JEONG, KIBUM','','','MF','28','','10-08-1986','1','173','65');
INSERT INTO player VALUES ('2009083',N'정동현','K02','JEONG, DONGHYUN','','','MF','25','','11-08-1990','1','175','72');
INSERT INTO player VALUES ('2011071',N'정두현','K02','JEONG, DOOHYUN','','','MF','4','','12-07-1992','1','175','67');
INSERT INTO player VALUES ('2012025',N'정준','K02','JEONG, 06','','','MF','44','','09-12-1996','1','170','65');
INSERT INTO player VALUES ('2007040',N'정진우','K02','JEONG, JINWOO','','','DF','7','','09-10-1985','1','179','72');
INSERT INTO player VALUES ('2007069',N'데니스','K02','Laktio11 Denis','','','FW','11',N'러시아','04-09-1987','1','176','71');
INSERT INTO player VALUES ('2007274',N'서정원','K02','SEO, 06GWON','','','FW','14','','01-12-1980','1','173','66');
INSERT INTO player VALUES ('2012016',N'손대호','K02','SON, DAEHO','','','DF','17','','11-09-1991','1','186','79');
INSERT INTO player VALUES ('2011070',N'오규찬','K02','OH, GUCHAN','','','MF','24','','02-08-1992','1','178','71');
INSERT INTO player VALUES ('2012135',N'윤원일','K02','','','','MF','45','','03-03-1993','1','176','70');
INSERT INTO player VALUES ('2009131',N'김동욱','K02','KIM, DONGWOOK','','','MF','40','','10-04-1986','1','176','68');
INSERT INTO player VALUES ('2010901',N'장성철','K11','','','','MF','27','','09-03-1991','1','176','75');
INSERT INTO player VALUES ('2010902',N'장윤정','K11','','','','DF','17','','04-03-1993','1','173','63');
INSERT INTO player VALUES ('2010903',N'장서연','K11','','','','FW','07','','05-01-1995','1','180','60');
INSERT INTO player VALUES ('2009901',N'고규억','K12','','','','DF','29','','06-08-1994','1','175','70');
INSERT INTO player VALUES ('2009902',N'장재우','K12','','','','FW','12','','07-02-1987','1','172','63');
INSERT INTO player VALUES ('2008901',N'오재진','K13','','','','DF','49','','08-07-1992','1','173','72');
INSERT INTO player VALUES ('2008902',N'선원길','K13','','','','GK','46','','09-04-1996','1','174','66');
INSERT INTO player VALUES ('2008903',N'안소정','K13','','','','FW','38','','10-10-1997','1','174','63');
INSERT INTO player VALUES ('2007901',N'주시형','K14','','','','DF','33','','11-11-1992','1','170','72');
INSERT INTO player VALUES ('2007902',N'홍종하','K14','','','','MF','32','','11-12-1988','1','169','74');
INSERT INTO player VALUES ('2010801',N'오춘식','K15','','','','MF','22','','08-03-1988','1','168','75');
INSERT INTO player VALUES ('2010802',N'박창우','K15','','','','DF','13','','12-05-1989','1','177','68');
INSERT INTO player VALUES ('2010803',N'박진하','K15','','','','FW','11','','09-01-1989','1','181','62');


