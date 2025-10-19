import { render, screen } from '@testing-library/react';
import RandomComponent from './RandomComponent';

describe('RandomComponent', () => {
  test('renders without crashing', () => {
    render(<RandomComponent />);
    expect(screen.getByText('Hello World')).toBeInTheDocument();
  });
});