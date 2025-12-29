const { RateRes } = require("../models");

const rateRestaurant = async (req, res) => {
  const { user_id, res_id, amount } = req.body;

  await RateRes.create({
    user_id,
    res_id,
    amount,
    date_rate: new Date(),
  });

  res.json("Đánh giá thành công");
};

const getRateByRestaurant = async (req, res) => {
  const data = await RateRes.findAll({
    where: { res_id: req.params.res_id },
  });
  res.json(data);
};

const getRateByUser = async (req, res) => {
  const data = await RateRes.findAll({
    where: { user_id: req.params.user_id },
  });
  res.json(data);
};

module.exports = {
  rateRestaurant,
  getRateByRestaurant,
  getRateByUser,
};
