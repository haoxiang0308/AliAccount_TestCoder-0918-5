import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  company?: {
    name: string;
    catchPhrase: string;
    bs: string;
  };
  address?: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
    geo: {
      lat: string;
      lng: string;
    };
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <h2>{{ userProfile?.name || 'User Profile' }}</h2>
        <p class="username">@{{ userProfile?.username }}</p>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <strong>Name:</strong> {{ userProfile?.name }}
        </div>
        <div class="detail-item">
          <strong>Email:</strong> <a href="mailto:{{ userProfile?.email }}">{{ userProfile?.email }}</a>
        </div>
        <div class="detail-item">
          <strong>Phone:</strong> {{ userProfile?.phone }}
        </div>
        <div class="detail-item">
          <strong>Website:</strong> <a href="http://{{ userProfile?.website }}" target="_blank">{{ userProfile?.website }}</a>
        </div>
        
        <div *ngIf="userProfile?.address" class="address-section">
          <h3>Address</h3>
          <div class="detail-item">
            <strong>Street:</strong> {{ userProfile?.address.street }}, {{ userProfile?.address.suite }}
          </div>
          <div class="detail-item">
            <strong>City:</strong> {{ userProfile?.address.city }}
          </div>
          <div class="detail-item">
            <strong>Zipcode:</strong> {{ userProfile?.address.zipcode }}
          </div>
          <div class="detail-item">
            <strong>Coordinates:</strong> ({{ userProfile?.address.geo.lat }}, {{ userProfile?.address.geo.lng }})
          </div>
        </div>
        
        <div *ngIf="userProfile?.company" class="company-section">
          <h3>Company</h3>
          <div class="detail-item">
            <strong>Name:</strong> {{ userProfile?.company.name }}
          </div>
          <div class="detail-item">
            <strong>Catch Phrase:</strong> {{ userProfile?.company.catchPhrase }}
          </div>
          <div class="detail-item">
            <strong>Business:</strong> {{ userProfile?.company.bs }}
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
      background-color: #f9f9f9;
    }
    
    .profile-header {
      text-align: center;
      margin-bottom: 20px;
      padding-bottom: 15px;
      border-bottom: 1px solid #eee;
    }
    
    .profile-header h2 {
      margin: 0 0 10px 0;
      color: #333;
    }
    
    .username {
      color: #666;
      font-style: italic;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      margin-bottom: 10px;
      padding: 8px 0;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item strong {
      display: inline-block;
      width: 120px;
      color: #555;
    }
    
    .address-section, .company-section {
      margin-top: 20px;
      padding-top: 15px;
      border-top: 1px solid #eee;
    }
    
    .address-section h3, .company-section h3 {
      margin: 0 0 10px 0;
      color: #333;
    }
    
    a {
      color: #007bff;
      text-decoration: none;
    }
    
    a:hover {
      text-decoration: underline;
    }
  `]
})
export class UserProfileComponent {
  @Input() userProfile: UserProfile | undefined;
}