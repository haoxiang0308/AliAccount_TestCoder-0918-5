import React from 'react';

const HelloComponent = ({ name = 'World' }) => {
  return (
    <div>
      <h1>Hello, {name}!</h1>
    </div>
  );
};

export default HelloComponent;