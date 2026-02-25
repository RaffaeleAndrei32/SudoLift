
const express = require('express');

// for database connection with PostgreSQL
const { Pool } = require('pg');

// Middleware to handle CORS (Cross-Origin Resource Sharing)
const cors = require('cors');
require('dotenv').config();

const app = express();
const port = 5000;

app.use(cors({ origin: process.env.CORS_ORIGIN || 'http://localhost:3000' }));
app.use(express.json());

const pool = new Pool({
  connectionString: process.env.DB_URL,
});

app.get('/', (req, res) => {
  res.send('SudoLift API is running!');
});

app.get('/exercise', async (req, res) => {
  try {
    const result = await pool.query('SELECT * FROM exercise');
    res.json(result.rows);
  } catch (err) {
    console.error(err);
    res.status(500).send('Database query failed');
  }
});

app.get('/muscle', async (req, res) => {
  try {
    const result = await pool.query('SELECT * FROM muscle');
    res.json(result.rows);
  } catch (err) {
    console.error(err);
    res.status(500).send('Database query failed');
  }
});

app.listen(port, () => {
  console.log(`Server is running on port ${port}`);
});