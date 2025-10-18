import { Component, Input } from '@angular/core';

export interface UserProfile {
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
  };
}

@Component({
  selector: 'app-profile-display',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <h2>{{ userProfile?.name || 'User Profile' }}</h2>
        <p class="username">@{{ userProfile?.username }}</p>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <strong>Email:</strong>
          <a [href]="'mailto:' + userProfile?.email">{{ userProfile?.email }}</a>
        </div>
        
        <div class="detail-item">
          <strong>Phone:</strong>
          <a [href]="'tel:' + userProfile?.phone">{{ userProfile?.phone }}</a>
        </div>
        
        <div class="detail-item">
          <strong>Website:</strong>
          <a [href]="'https://' + userProfile?.website" target="_blank">{{ userProfile?.website }}</a>
        </div>
        
        <div class="detail-item" *ngIf="userProfile?.address">
          <strong>Address:</strong>
          <div>{{ userProfile?.address?.street }}, {{ userProfile?.address?.suite }}</div>
          <div>{{ userProfile?.address?.city }}, {{ userProfile?.address?.zipcode }}</div>
        </div>
        
        <div class="detail-item" *ngIf="userProfile?.company">
          <strong>Company:</strong>
          <div>{{ userProfile?.company?.name }}</div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 500px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
      background-color: #f9f9f9;
    }
    
    .profile-header h2 {
      margin: 0 0 10px 0;
      color: #333;
    }
    
    .username {
      color: #666;
      font-style: italic;
      margin: 0 0 20px 0;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      margin-bottom: 15px;
      padding-bottom: 10px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item:last-child {
      border-bottom: none;
      margin-bottom: 0;
    }
    
    .detail-item a {
      color: #007bff;
      text-decoration: none;
    }
    
    .detail-item a:hover {
      text-decoration: underline;
    }
  `]
})
export class ProfileDisplayComponent {
  @Input() userProfile?: UserProfile;
}