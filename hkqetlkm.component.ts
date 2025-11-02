import { Component, Input, OnInit } from '@angular/core';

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
    catchPhrase: string;
    bs: string;
  };
}

@Component({
  selector: 'app-hkqetlkm',
  template: `
    <div class="profile-container">
      <div class="profile-card">
        <div class="profile-header">
          <h2>User Profile</h2>
        </div>
        
        <div class="profile-content" *ngIf="userProfile; else noUser">
          <div class="user-info">
            <div class="info-group">
              <label>Name:</label>
              <span>{{ userProfile.name }}</span>
            </div>
            
            <div class="info-group">
              <label>Email:</label>
              <span>{{ userProfile.email }}</span>
            </div>
            
            <div class="info-group">
              <label>Username:</label>
              <span>{{ userProfile.username }}</span>
            </div>
            
            <div class="info-group">
              <label>Phone:</label>
              <span>{{ userProfile.phone }}</span>
            </div>
            
            <div class="info-group">
              <label>Website:</label>
              <span>{{ userProfile.website }}</span>
            </div>
            
            <div class="address-section" *ngIf="userProfile.address">
              <h3>Address</h3>
              <div class="info-group">
                <label>Street:</label>
                <span>{{ userProfile.address.street }}</span>
              </div>
              
              <div class="info-group">
                <label>Suite:</label>
                <span>{{ userProfile.address.suite }}</span>
              </div>
              
              <div class="info-group">
                <label>City:</label>
                <span>{{ userProfile.address.city }}</span>
              </div>
              
              <div class="info-group">
                <label>Zipcode:</label>
                <span>{{ userProfile.address.zipcode }}</span>
              </div>
            </div>
            
            <div class="company-section" *ngIf="userProfile.company">
              <h3>Company</h3>
              <div class="info-group">
                <label>Name:</label>
                <span>{{ userProfile.company.name }}</span>
              </div>
              
              <div class="info-group">
                <label>Catch Phrase:</label>
                <span>{{ userProfile.company.catchPhrase }}</span>
              </div>
              
              <div class="info-group">
                <label>BS:</label>
                <span>{{ userProfile.company.bs }}</span>
              </div>
            </div>
          </div>
        </div>
        
        <ng-template #noUser>
          <div class="no-user">
            <p>No user profile data available.</p>
          </div>
        </ng-template>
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
      background: #ffffff;
      border-radius: 10px;
      box-shadow: 0 4px 8px rgba(0,0,0,0.1);
      padding: 25px;
      width: 100%;
      max-width: 600px;
    }
    
    .profile-header h2 {
      margin: 0 0 20px;
      color: #333;
      text-align: center;
    }
    
    .user-info {
      display: flex;
      flex-direction: column;
    }
    
    .info-group {
      display: flex;
      margin-bottom: 15px;
      padding-bottom: 10px;
      border-bottom: 1px solid #eee;
    }
    
    .info-group label {
      font-weight: bold;
      color: #555;
      width: 120px;
      flex-shrink: 0;
    }
    
    .info-group span {
      color: #666;
      flex-grow: 1;
    }
    
    .address-section, .company-section {
      margin-top: 20px;
      padding-top: 15px;
      border-top: 1px solid #eee;
    }
    
    .address-section h3, .company-section h3 {
      margin: 0 0 15px;
      color: #444;
    }
    
    .no-user {
      text-align: center;
      padding: 30px;
      color: #888;
    }
  `]
})
export class HkqetlkmComponent implements OnInit {
  @Input() userProfile: UserProfile | null = null;

  ngOnInit() {
    // Initialize with sample data if none provided
    if (!this.userProfile) {
      this.userProfile = {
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
}