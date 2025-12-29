const { Sequelize } = require("sequelize");

const sequelize = new Sequelize("db_food", "root", "123456", {
  host: "localhost",
  port: 3307,
  dialect: "mysql",
  logging: false,
});

module.exports = sequelize;
