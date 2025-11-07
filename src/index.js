const express = require('express');
const app = express();
const PORT = process.env.PORT || 3000;

app.get('/api', (req, res) => {
  res.json({ message: 'Hello, MERN CI/CD Pipeline!' });
});

app.listen(PORT, () => {
  console.log(`Server is running on port ${PORT}`);
});ports:
  - "4000:3000"