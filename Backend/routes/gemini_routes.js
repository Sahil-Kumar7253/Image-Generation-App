const express = require('express');
const {generateImage} = require("../controller/gemini_controller")

const router = express.Router();

router.post("/generate", generateImage);

module.exports = router;