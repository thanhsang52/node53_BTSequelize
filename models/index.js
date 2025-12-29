const sequelize = require("../config/database");
const { DataTypes } = require("sequelize");

const User = require("./user")(sequelize, DataTypes);
const Restaurant = require("./restaurant")(sequelize, DataTypes);
const LikeRes = require("./like_res")(sequelize, DataTypes);
const RateRes = require("./rate_res")(sequelize, DataTypes);
const Order = require("./order")(sequelize, DataTypes);

module.exports = {
  sequelize,
  User,
  Restaurant,
  LikeRes,
  RateRes,
  Order,
};
