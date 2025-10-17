import React from 'react';
import { render, screen } from '@testing-library/react';
import HelloWorld from './HelloWorld';

describe('HelloWorld Component', () => {
  test('renders default greeting', () => {
    render(<HelloWorld />);
    expect(screen.getByText(/Hello, World!/i)).toBeInTheDocument();
  });

  test('renders custom greeting when name prop is provided', () => {
    render(<HelloWorld name="Jest" />);
    expect(screen.getByText(/Hello, Jest!/i)).toBeInTheDocument();
  });

  test('renders correctly with empty name prop', () => {
    render(<HelloWorld name="" />);
    expect(screen.getByText(/Hello, !/i)).toBeInTheDocument();
  });
});