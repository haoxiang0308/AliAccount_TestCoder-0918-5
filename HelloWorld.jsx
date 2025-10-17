import React from 'react';

const HelloWorld = ({ name = 'World' }) => {
  return (
    <div>
      <h1>Hello, {name}!</h1>
    </div>
  );
};

export default HelloWorld;