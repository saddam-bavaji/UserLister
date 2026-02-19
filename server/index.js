const express = require('express');
const bodyParser = require('body-parser');
const adminRouter = require('./routes/admin');
const path = require('path');
const app = express();
const rootDir = require('./utils/path');

app.set('view engine', 'ejs');
app.set('views', path.join(rootDir, 'views'));

app.use(bodyParser.urlencoded({ extended: false }));
app.use(adminRouter);

app.use((req,res,next)=>{
	res.status(404).sendFile(path.join(rootDir,'views','404.html'))
})

app.listen(5000);