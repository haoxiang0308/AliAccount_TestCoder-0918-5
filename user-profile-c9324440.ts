import { Component, OnInit } from '@angular/core';

interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone?: string;
  avatarUrl?: string;
  bio?: string;
  location?: string;
  joinDate: Date;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container" *ngIf="userProfile; else loading">
      <div class="profile-header">
        <img 
          *ngIf="userProfile.avatarUrl; else avatarPlaceholder" 
          [src]="userProfile.avatarUrl" 
          [alt]="userProfile.firstName + ' ' + userProfile.lastName"
          class="avatar"
        />
        <ng-template #avatarPlaceholder>
          <div class="avatar-placeholder">
            {{ getInitials() }}
          </div>
        </ng-template>
        <h1>{{ userProfile.firstName }} {{ userProfile.lastName }}</h1>
        <p class="email">{{ userProfile.email }}</p>
      </div>

      <div class="profile-details">
        <div class="detail-item" *ngIf="userProfile.phone">
          <span class="label">Phone:</span>
          <span class="value">{{ userProfile.phone }}</span>
        </div>
        <div class="detail-item" *ngIf="userProfile.location">
          <span class="label">Location:</span>
          <span class="value">{{ userProfile.location }}</span>
        </div>
        <div class="detail-item" *ngIf="userProfile.bio">
          <span class="label">Bio:</span>
          <span class="value">{{ userProfile.bio }}</span>
        </div>
        <div class="detail-item">
          <span class="label">Member Since:</span>
          <span class="value">{{ userProfile.joinDate | date:'mediumDate' }}</span>
        </div>
      </div>
    </div>
    <ng-template #loading>
      <div class="loading">Loading profile...</div>
    </ng-template>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 0 auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      background-color: #f9f9f9;
    }
    .profile-header {
      text-align: center;
      margin-bottom: 20px;
    }
    .avatar {
      width: 120px;
      height: 120px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 10px;
    }
    .avatar-placeholder {
      width: 120px;
      height: 120px;
      border-radius: 50%;
      background-color: #007bff;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 40px;
      font-weight: bold;
      margin-bottom: 10px;
    }
    h1 {
      margin: 0;
      font-size: 24px;
      color: #333;
    }
    .email {
      color: #666;
      margin: 5px 0 0;
    }
    .profile-details {
      background: white;
      padding: 15px;
      border-radius: 6px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    .detail-item {
      display: flex;
      justify-content: space-between;
      padding: 10px 0;
      border-bottom: 1px solid #eee;
    }
    .detail-item:last-child {
      border-bottom: none;
    }
    .label {
      font-weight: 600;
      color: #555;
    }
    .value {
      color: #333;
    }
    .loading {
      text-align: center;
      padding: 40px;
      color: #666;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  userProfile: UserProfile | null = null;
  isLoading = true;

  ngOnInit(): void {
    this.loadUserProfile();
  }

  private loadUserProfile(): void {
    // Simulated API call - in a real app, this would be an HTTP request
    setTimeout(() => {
      this.userProfile = {
        id: 1,
        firstName: 'John',
        lastName: 'Doe',
        email: 'john.doe@example.com',
        phone: '+1 (555) 123-4567',
        avatarUrl: 'https://via.placeholder.com/150',
        bio: 'Software developer and technology enthusiast based in San Francisco.',
        location: 'San Francisco, CA',
        joinDate: new Date('2023-01-15')
      };
      this.isLoading = false;
    }, 1000);
  }

  getInitials(): string {
    if (!this.userProfile) return '';
    return (this.userProfile.firstName[0] + this.userProfile.lastName[0]).toUpperCase();
  }
}
