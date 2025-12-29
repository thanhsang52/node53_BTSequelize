const express = require("express");
const router = express.Router();

const likeCtrl = require("../controllers/like.controller");
const rateCtrl = require("../controllers/rate.controller");
const orderCtrl = require("../controllers/order.controller");

// LIKE
router.post("/like", likeCtrl.likeRestaurant);
router.delete("/like", likeCtrl.unlikeRestaurant);
router.get("/like/restaurant/:res_id", likeCtrl.getLikeByRestaurant);
router.get("/like/user/:user_id", likeCtrl.getLikeByUser);

// RATE
router.post("/rate", rateCtrl.rateRestaurant);
router.get("/rate/restaurant/:res_id", rateCtrl.getRateByRestaurant);
router.get("/rate/user/:user_id", rateCtrl.getRateByUser);

// ORDER
router.post("/order", orderCtrl.createOrder);

module.exports = router;
