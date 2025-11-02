import { Component, OnInit } from '@angular/core';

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
    <div class="profile-container">
      <div class="profile-card">
        <h2>User Profile</h2>
        <div *ngIf="user" class="user-details">
          <div class="profile-header">
            <h3>{{ user.name }}</h3>
            <p class="username">@{{ user.username }}</p>
          </div>
          <div class="profile-body">
            <div class="info-row">
              <label>Name:</label>
              <span>{{ user.name }}</span>
            </div>
            <div class="info-row">
              <label>Email:</label>
              <span>{{ user.email }}</span>
            </div>
            <div class="info-row">
              <label>Username:</label>
              <span>{{ user.username }}</span>
            </div>
            <div class="info-row">
              <label>Phone:</label>
              <span>{{ user.phone }}</span>
            </div>
            <div class="info-row">
              <label>Website:</label>
              <span>{{ user.website }}</span>
            </div>
            <div *ngIf="user.address" class="address-section">
              <h4>Address</h4>
              <div class="info-row">
                <label>Street:</label>
                <span>{{ user.address.street }}</span>
              </div>
              <div class="info-row">
                <label>Suite:</label>
                <span>{{ user.address.suite }}</span>
              </div>
              <div class="info-row">
                <label>City:</label>
                <span>{{ user.address.city }}</span>
              </div>
              <div class="info-row">
                <label>Zipcode:</label>
                <span>{{ user.address.zipcode }}</span>
              </div>
            </div>
            <div *ngIf="user.company" class="company-section">
              <h4>Company</h4>
              <div class="info-row">
                <label>Name:</label>
                <span>{{ user.company.name }}</span>
              </div>
              <div class="info-row">
                <label>Catch Phrase:</label>
                <span>{{ user.company.catchPhrase }}</span>
              </div>
              <div class="info-row">
                <label>BS:</label>
                <span>{{ user.company.bs }}</span>
              </div>
            </div>
          </div>
        </div>
        <div *ngIf="!user" class="loading">
          Loading user profile...
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      display: flex;
      justify-content: center;
      padding: 20px;
    }
    
    .profile-card {
      background: white;
      border-radius: 8px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
      padding: 20px;
      max-width: 500px;
      width: 100%;
    }
    
    .profile-card h2 {
      margin-top: 0;
      color: #333;
      border-bottom: 1px solid #eee;
      padding-bottom: 10px;
    }
    
    .profile-header h3 {
      margin: 0 0 5px 0;
      color: #2c3e50;
    }
    
    .username {
      color: #7f8c8d;
      margin: 0 0 15px 0;
    }
    
    .info-row {
      display: flex;
      margin-bottom: 10px;
      padding-bottom: 10px;
      border-bottom: 1px solid #f5f5f5;
    }
    
    .info-row label {
      font-weight: bold;
      color: #34495e;
      width: 120px;
      flex-shrink: 0;
    }
    
    .info-row span {
      color: #7f8c8d;
      flex-grow: 1;
    }
    
    .address-section, .company-section {
      margin-top: 15px;
      padding-top: 15px;
      border-top: 1px solid #eee;
    }
    
    .address-section h4, .company-section h4 {
      margin-top: 0;
      color: #34495e;
    }
    
    .loading {
      text-align: center;
      padding: 20px;
      color: #7f8c8d;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  user: User | null = null;

  ngOnInit() {
    // In a real app, this would come from a service
    this.user = {
      id: 1,
      name: 'John Doe',
      email: 'john.doe@example.com',
      username: 'johndoe',
      phone: '1-770-736-8031 x56442',
      website: 'hildegard.org',
      address: {
        street: 'Kulas Light',
        suite: 'Apt. 556',
        city: 'Gwenborough',
        zipcode: '92998-3874'
      },
      company: {
        name: 'Romaguera-Crona',
        catchPhrase: 'Multi-layered client-server neural-net',
        bs: 'harness real-time e-markets'
      }
    };
  }
}