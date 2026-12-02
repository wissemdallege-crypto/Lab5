const express = require('express');
const cors = require('cors');
require('dotenv').config();

const loggerMiddleware = require('./middleware/logger');
const productRouter = require('./routes/productRoutes');


const app = express();
const PORT = process.env.PORT || 3000;


app.use(cors());
app.use(express.json()); 
app.use('/images', express.static('images'));

app.use(loggerMiddleware);


app.use('/api', productRouter);

// Démarrage du serveur
app.listen(PORT, '0.0.0.0', () => {
    console.log(`Serveur actif sur : port ${PORT}`);
});