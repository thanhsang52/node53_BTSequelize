const { LikeRes } = require("../models");

const likeRestaurant = async (req, res) => {
  const { user_id, res_id } = req.body;

  await LikeRes.create({
    user_id,
    res_id,
    date_like: new Date(),
  });

  res.json("Like thành công");
};

const unlikeRestaurant = async (req, res) => {
  const { user_id, res_id } = req.body;

  await LikeRes.destroy({
    where: { user_id, res_id },
  });

  res.json("Unlike thành công");
};

const getLikeByRestaurant = async (req, res) => {
  const data = await LikeRes.findAll({
    where: { res_id: req.params.res_id },
  });
  res.json(data);
};

const getLikeByUser = async (req, res) => {
  const data = await LikeRes.findAll({
    where: { user_id: req.params.user_id },
  });
  res.json(data);
};

module.exports = {
  likeRestaurant,
  unlikeRestaurant,
  getLikeByRestaurant,
  getLikeByUser,
};
