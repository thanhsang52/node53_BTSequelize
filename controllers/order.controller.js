const { Order } = require("../models");

const createOrder = async (req, res) => {
  const { user_id, food_id, amount, code, arr_sub_id } = req.body;

  await Order.create({
    user_id,
    food_id,
    amount,
    code,
    arr_sub_id,
  });

  res.json("Đặt món thành công");
};

module.exports = {
  createOrder,
};
