
const express = require('express')
const router = express.Router()
const bcrypt = require('bcryptjs')
const jwt = require('jsonwebtoken')
const pool = require('../db')

//POST /auth/register
router.post('/register', async (req, res) => {
try {
	//Get email and password form the request
const {email, password} = req.body

//Hash the password
const hashedPassword = await bcrypt.hash(password, 10)

//Insert the query
const result = await pool.query(
	'INSERT INTO users (email, password_hash) VALUES ($1, $2) RETURNING id',
	[email, hashedPassword]
	)

	//Create JWT Token
const token = jwt.sign(
	{userId: result.rows[0].id},
	process.env.JWT_SECRET,
	{expiresIn: '7d'}
 )

res.status(201).json({ token })

} catch(error) {
	res.status(500).json({error: error.message})
	}	
})

//POST auth/login
//Login Endpoint
router.post('/login', async (req, res) => {
	try {
		//Get email and password
	const {email, password} = req.body

	const result = await pool.query(
		'SELECT * FROM users WHERE email = $1',
		[email]
		)

	const user = result.rows[0]

		//Check if user exists
		if(!user){
			return res.status(404).json({error: 'User not found' })
		}

		//compare the password
	const comparePassword = await bcrypt.compare(password, user.password_hash)

	if (!comparePassword){
		return res.status(401).json({ error: 'Invalid Credentials'})
	}

	//Create JWT token
	const token = jwt.sign(
		{userId: user.id},
		process.env.JWT_SECRET,
		{ expiresIn: '7d' }
		)
	res.status(200).json({token})
	
	} catch(error) {
		res.status(500).json({ error: error.message })
	}
})
module.exports = router

