const pool = require("../db/connection");

async function findUserById(userid) {
  const [rows] = await pool.execute("SELECT * FROM users WHERE userid = ?", [
    userid,
  ]);
  return rows[0];
}

async function createUser(userid, username, password) {
  const [result] = await pool.execute(
    "INSERT INTO users (userid, username, password) VALUES (?, ?, ?)",
    [userid, username, password]
  );
  return result;
}

async function getAllUsers() {
  const [rows] = await pool.execute("SELECT userid, username FROM users");
  return rows;
}

async function deleteUser(userid) {
  const [result] = await pool.execute("DELETE FROM users WHERE userid = ?", [
    userid,
  ]);
  return result.affectedRows;
}

module.exports = {
  findUserById,
  createUser,
  getAllUsers,
  deleteUser,
};
