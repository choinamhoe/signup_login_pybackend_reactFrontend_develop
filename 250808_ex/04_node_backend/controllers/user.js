const userService = require("../services/user");

async function register(req, res) {
  try {
    const { userid, username, password } = req.body;
    const result = await userService.registerUser(userid, username, password);
    res.status(201).json(result);
  } catch (err) {
    res.status(400).json({ message: err.message });
  }
}

async function login(req, res) {
  try {
    const { userid, password } = req.body;
    const result = await userService.loginUser(userid, password);
    res.cookie("access_token", result.token, {
      httpOnly: true,
      maxAge: 3600 * 1000,
      sameSite: "lax",
      secure: false,
    });
    res.status(200).json({ message: result.message });
  } catch (err) {
    res.status(400).json({ message: err.message });
  }
}

async function list(req, res) {
  const users = await userService.listUsers();
  res.json(users);
}

async function remove(req, res) {
  try {
    const { userid } = req.params;
    const result = await userService.removeUser(userid);
    res.json(result);
  } catch (err) {
    res.status(400).json({ message: err.message });
  }
}

module.exports = {
  register,
  login,
  list,
  remove,
};
