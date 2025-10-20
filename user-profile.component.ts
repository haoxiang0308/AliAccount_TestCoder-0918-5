import { Component, Input } from '@angular/core';

interface User {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  address?: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
  };
  company?: {
    name: string;
    catchPhrase: string;
    bs: string;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <h2>{{ user.name }}'s Profile</h2>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <label>Username:</label>
          <span>{{ user.username }}</span>
        </div>
        
        <div class="detail-item">
          <label>Email:</label>
          <span>{{ user.email }}</span>
        </div>
        
        <div class="detail-item">
          <label>Phone:</label>
          <span>{{ user.phone }}</span>
        </div>
        
        <div class="detail-item">
          <label>Website:</label>
          <span>{{ user.website }}</span>
        </div>
        
        <div class="detail-item" *ngIf="user.address">
          <label>Address:</label>
          <div class="address">
            <p>{{ user.address.street }}, {{ user.address.suite }}</p>
            <p>{{ user.address.city }}, {{ user.address.zipcode }}</p>
          </div>
        </div>
        
        <div class="detail-item" *ngIf="user.company">
          <label>Company:</label>
          <div class="company">
            <p>{{ user.company.name }}</p>
            <p>{{ user.company.catchPhrase }}</p>
            <p>{{ user.company.bs }}</p>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
    }
    
    .profile-header h2 {
      color: #333;
      margin-bottom: 20px;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      display: flex;
      margin-bottom: 15px;
      padding-bottom: 10px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item label {
      font-weight: bold;
      width: 120px;
      color: #555;
    }
    
    .detail-item span {
      flex: 1;
    }
    
    .address p, .company p {
      margin: 3px 0;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: User;
  
  constructor() { }
}