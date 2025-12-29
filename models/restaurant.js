module.exports = (sequelize, DataTypes) => {
  return sequelize.define(
    "restaurant",
    {
      res_id: {
        type: DataTypes.INTEGER,
        primaryKey: true,
        autoIncrement: true,
      },
      res_name: DataTypes.STRING,
      image: DataTypes.STRING,
      desc: DataTypes.STRING,
    },
    {
      timestamps: false,
      tableName: "restaurant",
    }
  );
};
