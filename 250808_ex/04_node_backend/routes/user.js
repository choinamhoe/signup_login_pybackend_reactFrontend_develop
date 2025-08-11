const express = require("express");
const router = express.Router();
const controller = require("../controllers/user");

router.post("/users", controller.register);
router.post("/login", controller.login);
router.get("/users", controller.list);
router.delete("/users/:userid", controller.remove);

module.exports = router;
