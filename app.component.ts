import { Component } from '@angular/core';
import { UserProfile } from './xyz987.component';

@Component({
  selector: 'app-root',
  template: `
    <div class="container">
      <h1>User Profile Example</h1>
      <app-user-profile [user]="sampleUser"></app-user-profile>
    </div>
  `,
  styles: [`
    .container {
      padding: 20px;
    }
    
    h1 {
      text-align: center;
      color: #333;
    }
  `]
})
export class AppComponent {
  sampleUser: UserProfile = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    address: '123 Main St, New York, NY',
    avatar: 'https://via.placeholder.com/100',
    bio: 'Software developer with 5 years of experience in web technologies.'
  };
}