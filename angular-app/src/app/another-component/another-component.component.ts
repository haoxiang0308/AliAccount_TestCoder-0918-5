import { Component } from '@angular/core';

@Component({
  selector: 'app-another-component',
  template: `
    <div>
      <h2>Another Component</h2>
      <p>This is another component content</p>
    </div>
  `,
  styles: [
    `
    div {
      background-color: #f0f0f0;
      padding: 15px;
      margin: 10px;
      border-radius: 5px;
    }
    h2 {
      color: #007acc;
    }
    `
  ]
})
export class AnotherComponent {
  constructor() { }
}