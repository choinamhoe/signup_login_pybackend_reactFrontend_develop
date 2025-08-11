const mysql = require("mysql2/promise");
const bcrypt = require("bcrypt");

(async () => {
  const rootConfig = {
    host: "localhost",
    port: 3307,
    user: "root",
    password: "test",
    multipleStatements: true,
  };

  // root 계정 연결
  const rootConn = await mysql.createConnection(rootConfig);

  // dev 계정 생성 + 권한 부여
  const queries = [
    "CREATE USER IF NOT EXISTS 'dev'@'%' IDENTIFIED BY 'dev';",
    "CREATE DATABASE IF NOT EXISTS auth;",
    "GRANT ALL PRIVILEGES ON *.* TO 'dev'@'%';",
    "FLUSH PRIVILEGES;",
  ];

  for (const q of queries) {
    await rootConn.execute(q);
  }
  console.log("✅ dev 계정 및 DB 생성 완료");
  await rootConn.end();

  // dev 계정으로 접속
  const devConfig = {
    host: "localhost",
    port: 3307,
    user: "dev",
    password: "dev",
    database: "auth",
  };
  const devConn = await mysql.createConnection(devConfig);

  // users 테이블 생성
  await devConn.execute(`
    CREATE TABLE IF NOT EXISTS users (
      id INT AUTO_INCREMENT PRIMARY KEY,
      userid VARCHAR(255) NOT NULL UNIQUE KEY,
      username VARCHAR(255) NOT NULL,
      password VARCHAR(255) NOT NULL
    );
  `);
  console.log("✅ users 테이블 생성 완료");

  // bcrypt 해싱
  const userid = "cjcho";
  const username = "조창제";
  const password = "cjcho1992";
  const hashed = await bcrypt.hash(password, 10);

  // 기존 데이터 삭제
  await devConn.execute("TRUNCATE TABLE users");

  // 유저 생성
  await devConn.execute(
    "INSERT INTO users (userid, username, password) VALUES (?, ?, ?)",
    [userid, username, hashed]
  );
  console.log("✅ 유저 생성 완료");

  // 유저 검증 (SQL 인젝션 방지: Prepared Statement)
  const [rows] = await devConn.execute(
    "SELECT password FROM users WHERE userid = ?",
    [userid]
  );
  const hashedPassword = rows[0].password;
  const match = await bcrypt.compare(password, hashedPassword);
  console.log("비밀번호 일치 여부:", match);

  // SQL 인젝션 예시 1
  const injected_userid = "abc' OR '1'='1";
  const injectionQuery = `SELECT * FROM users WHERE userid ='${injected_userid}';`;
  const [injRows1] = await devConn.query(injectionQuery);
  console.log("SQL 인젝션 1 결과:", injRows1);

  // SQL 인젝션 예시 2
  const add_query = "show databases;-- ";
  const injected_userid2 = `abc' OR '1'='1'; ${add_query}`;
  const injectionQuery2 = `SELECT * FROM users WHERE userid ='${injected_userid2}';`;
  const [injRows2] = await devConn.query(injectionQuery2);
  console.log("SQL 인젝션 2 결과:", injRows2);

  await devConn.end();
})();
