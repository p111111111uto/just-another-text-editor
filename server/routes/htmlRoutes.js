const path = require('path');

module.exports = (app) => {
  // Health check endpoint
  app.get('/health', (req, res) => {
    res.status(200).json({ 
      status: 'OK', 
      message: 'Just Another Text Editor is running',
      timestamp: new Date().toISOString()
    });
  });

  // Serve the main application
  app.get('/', (req, res) =>
    res.sendFile(path.join(__dirname, '../../client/dist/index.html'))
  );
};
