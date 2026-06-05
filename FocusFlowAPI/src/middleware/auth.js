const jwt = require('jsonwebtoken')
const authenticateToken = (req, res, next) => {
	
	//Get the token from authorization header
	const authHeader = req.headers['authorization']
	const token = authHeader && authHeader.split(' ')[1]

	if (!token) return res.status(401).json({error: 'No token provided'})

		jwt.verify(token, process.env.JWT_SECRET, (error, decoded) => {
		if(error) {
			//If the token is invalid or expired
			return res.status(401).json({error: 'Invalid token' })
		}
		//the token is valid - decoded contains the user id, exp, etc...
		req.userId = decoded.userId // attach userId to the request
		next() // pass control to the route handler
	})

}


	

module.exports = authenticateToken