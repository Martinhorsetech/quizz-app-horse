const express = require('express');
const app = express();
const path = require('path');
const router = require('./src/routes/router');

const PORT = process.env.PORT || 8080;

// Servir archivos estáticos (HTML, CSS, JS) desde src/public
app.use(express.static(path.join(__dirname, 'src/public')));

// Usar el router
app.use('/', router);

app.listen(PORT, () => {
    console.log(`Servidor escuchando en el puerto ${PORT}`);
});