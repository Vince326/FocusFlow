const express = require('express')
const authRoutes = require('./routes/auth')
const taskRoutes = require('./routes/tasks')
const authenticateToekn = require('./middleware/auth')


//Creates the app and load dotenv
require('dotenv').config()
const app = express()

//Registers the middleware for express to parse incoming JOSN bodies:
app.use(express.json())

//Routes
app.use('/auth', authRoutes)
app.use('/tasks', authenticateToken, taskRoutes)

//Starts the server
const port = process.env.PORT
app.listen(port, () => {
	console.log(`Server is running on the port ${port}`)
})