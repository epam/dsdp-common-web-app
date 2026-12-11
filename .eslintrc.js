const { builders } = require('./eslint-base-config');

module.exports = {
  root: true,
  ...builders.base(),
  overrides: [
    {
      files: ['*.json'],
      ...builders.json(),
    },
  ],
};
