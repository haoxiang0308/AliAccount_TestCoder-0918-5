import React from 'react';

const MyComponent = ({ title, description }) => {
  return (
    <div>
      <h1 data-testid="title">{title}</h1>
      <p data-testid="description">{description}</p>
    </div>
  );
};

export default MyComponent;