import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';

export interface User {
  id: number;
  username: string;
  email: string;
}

@Injectable({
  providedIn: 'root'
})
export class AuthService {
  private currentUserSubject = new BehaviorSubject<User | null>(null);
  public currentUser$ = this.currentUserSubject.asObservable();

  private isAuthenticatedSubject = new BehaviorSubject<boolean>(false);
  public isAuthenticated$ = this.isAuthenticatedSubject.asObservable();

  constructor() { }

  login(username: string, password: string): Observable<boolean> {
    // Simulación de autenticación
    return new Observable(observer => {
      // Aquí normalmente harías una llamada HTTP a tu backend
      setTimeout(() => {
        if (username === 'admin' && password === 'password') {
          const user: User = {
            id: 1,
            username: 'admin',
            email: 'admin@example.com'
          };
          this.currentUserSubject.next(user);
          this.isAuthenticatedSubject.next(true);
          observer.next(true);
        } else {
          observer.next(false);
        }
        observer.complete();
      }, 1000);
    });
  }

  logout(): void {
    this.currentUserSubject.next(null);
    this.isAuthenticatedSubject.next(false);
  }

  register(userData: { username: string; email: string; password: string }): Observable<boolean> {
    // Simulación de registro
    return new Observable(observer => {
      setTimeout(() => {
        // Lógica de registro simulada
        console.log('Registro simulado:', userData);
        observer.next(true);
        observer.complete();
      }, 1000);
    });
  }

  getCurrentUser(): User | null {
    return this.currentUserSubject.value;
  }

  isAuthenticated(): boolean {
    return this.isAuthenticatedSubject.value;
  }
}