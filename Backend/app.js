const express = require('express');
const app = express();
const cors = require('cors');
const imgRoute = require('./routes/gemini_routes');

app.use(cors());
app.use(express.json());
app.use(express.urlencoded({required : true}));

app.use("/api/img", imgRoute);

module.exports = app;