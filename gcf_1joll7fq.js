/**
 * HTTP Cloud Function that returns 'Hello from GCF'
 *
 * @param {Object} req Cloud Function request context.
 * @param {Object} res Cloud Function response context.
 */
module.exports.helloGET = (req, res) => {
  res.status(200).send('Hello from GCF');
};

// Alternative export for a simple function
exports.helloWorld = (req, res) => {
  res.status(200).send('Hello from GCF');
};