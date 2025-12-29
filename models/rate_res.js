module.exports = (sequelize, DataTypes) => {
  return sequelize.define(
    "rate_res",
    {
      user_id: DataTypes.INTEGER,
      res_id: DataTypes.INTEGER,
      amount: DataTypes.INTEGER,
      date_rate: DataTypes.DATE,
    },
    {
      timestamps: false,
      tableName: "rate_res",
    }
  );
};
