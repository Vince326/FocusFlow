const express = require('express')
const router = express.Router()
const pool = require('../db')

//GET TASKS
router.get('/', async(req, res) => {
 try {
	const result = await pool.query('SELECT * FROM tasks WHERE user_id = $1', 
	[req.userId])

  res.status(200).json(result.rows)

	} catch(error) {
		res.status(500).json({error: error.message})
	}
})

//POST tasks
router.post('/', async(req, res) => {
	
	try {
		const {title, priority, due_date} = req.body
		const result = await pool.query('INSERT INTO tasks (user_id, title, priority, due_date) VALUES ($1, $2, $3, $4) RETURNING *',
	[req.userId, title, priority, due_date])

	res.status(201).json(result.rows[0])

	} catch(error) {
		res.status(500).json({error: error.message})
	}
	
})

//PUT tasks/:id
router.put('/:id', async(req, res) => {
	try {
		const {title, priority, due_date, is_completed} = req.body
		const result = await pool.query('UPDATE tasks SET title = $1, priority = $2, due_date = $3, is_completed = $4 WHERE id = $5 AND user_id = $6 RETURNING *',
			[title, priority, due_date, is_completed, req.params.id, req.userId])

	res.status(200).json(result.rows[0])
	} catch(error) {
		res.status(500).json({error: error.message})
	}
})

//DELETE tasks/:id
router.delete('/:id', async(req, res) => {
	try {
		const result = await pool.query('DELETE FROM tasks WHERE id = $1 AND user_id = $2', 
			[req.params.id, req.userId])

		res.status(200).json({message: 'Task deleted'})
	} catch(error) {
		res.status(500).json({error: error.message})
	}
})

module.exports = router