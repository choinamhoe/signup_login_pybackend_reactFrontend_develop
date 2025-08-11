const bcrypt = require("bcrypt");
const jwt = require("jsonwebtoken");
const userModel = require("../models/user");

const SECRET_KEY = "your_secret_key_here";

async function registerUser(userid, username, password) {
  const existing = await userModel.findUserById(userid);
  if (existing) throw new Error("이미 존재하는 아이디입니다.");

  const hashed = await bcrypt.hash(password, 10);
  await userModel.createUser(userid, username, hashed);
  return { message: "회원가입 성공" };
}

async function loginUser(userid, password) {
  const user = await userModel.findUserById(userid);
  if (!user) throw new Error("유저를 찾을 수 없습니다.");

  const match = await bcrypt.compare(password, user.password);
  if (!match) throw new Error("비밀번호가 일치하지 않습니다.");

  const token = jwt.sign(
    { userid: user.userid, username: user.username },
    SECRET_KEY,
    { expiresIn: "1h" }
  );

  return { message: "로그인 성공", token };
}

async function listUsers() {
  return await userModel.getAllUsers();
}

async function removeUser(userid) {
  const deleted = await userModel.deleteUser(userid);
  if (deleted === 0) throw new Error("유저를 찾을 수 없습니다.");
  return { message: "유저 삭제 성공" };
}

module.exports = {
  registerUser,
  loginUser,
  listUsers,
  removeUser,
};
