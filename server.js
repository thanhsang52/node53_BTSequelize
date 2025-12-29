const express = require("express");
const app = express();
const { sequelize } = require("./models");

app.use(express.json());

app.use("/api", require("./routes/food.route"));

app.listen(3000, async () => {
  await sequelize.authenticate();
  console.log("Server running http://localhost:3000");
});
