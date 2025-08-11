const mysql = require("mysql2/promise");
const { dev } = require("../config/dbConfig");

const pool = mysql.createPool(dev);

module.exports = pool;
