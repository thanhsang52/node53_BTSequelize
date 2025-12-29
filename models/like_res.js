module.exports = (sequelize, DataTypes) => {
  return sequelize.define(
    "like_res",
    {
      user_id: DataTypes.INTEGER,
      res_id: DataTypes.INTEGER,
      date_like: DataTypes.DATE,
    },
    {
      timestamps: false,
      tableName: "like_res",
    }
  );
};
