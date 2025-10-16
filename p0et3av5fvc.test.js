import React from 'react';
import { render, screen } from '@testing-library/react';
import '@testing-library/jest-dom';
import ExampleComponent from './ExampleComponent';

describe('ExampleComponent', () => {
  test('renders title and description correctly', () => {
    const title = 'Test Title';
    const description = 'Test Description';
    
    render(<ExampleComponent title={title} description={description} />);
    
    // Check if the title is rendered
    expect(screen.getByText(title)).toBeInTheDocument();
    
    // Check if the description is rendered
    expect(screen.getByText(description)).toBeInTheDocument();
  });

  test('renders different content with different props', () => {
    const { rerender } = render(<ExampleComponent title="First Title" description="First Description" />);
    
    expect(screen.getByText('First Title')).toBeInTheDocument();
    expect(screen.getByText('First Description')).toBeInTheDocument();
    
    rerender(<ExampleComponent title="Second Title" description="Second Description" />);
    
    expect(screen.getByText('Second Title')).toBeInTheDocument();
    expect(screen.getByText('Second Description')).toBeInTheDocument();
  });
});