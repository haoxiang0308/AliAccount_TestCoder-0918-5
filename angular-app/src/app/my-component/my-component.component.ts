import { Component } from '@angular/core';

@Component({
  selector: 'app-my-component',
  template: `
    <div>
      <h2>My Component</h2>
      <p>This is my component content</p>
    </div>
  `,
  styles: [
    `
    div {
      border: 1px solid #ccc;
      padding: 10px;
      margin: 10px;
    }
    h2 {
      color: #333;
    }
    `
  ]
})
export class MyComponent {
  constructor() { }
}