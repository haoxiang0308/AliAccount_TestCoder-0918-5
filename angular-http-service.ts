import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders, HttpErrorResponse } from '@angular/common/http';
import { Observable, throwError } from 'rxjs';
import { catchError, retry } from 'rxjs/operators';

export interface ApiResponse<T = any> {
  data: T;
  message?: string;
  status?: number;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private baseUrl = ''; // You can set your base URL here

  constructor(private http: HttpClient) { }

  // Generic GET request
  getData<T>(endpoint: string): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}${endpoint}`;
    return this.http.get<T>(url).pipe(
      retry(2),
      catchError(this.handleError)
    ) as Observable<ApiResponse<T>>;
  }

  // Generic POST request
  postData<T>(endpoint: string, body: any): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    
    return this.http.post<T>(url, body, { headers }).pipe(
      retry(2),
      catchError(this.handleError)
    ) as Observable<ApiResponse<T>>;
  }

  // Generic PUT request
  putData<T>(endpoint: string, body: any): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}${endpoint}`;
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });
    
    return this.http.put<T>(url, body, { headers }).pipe(
      retry(2),
      catchError(this.handleError)
    ) as Observable<ApiResponse<T>>;
  }

  // Generic DELETE request
  deleteData<T>(endpoint: string): Observable<ApiResponse<T>> {
    const url = `${this.baseUrl}${endpoint}`;
    return this.http.delete<T>(url).pipe(
      retry(2),
      catchError(this.handleError)
    ) as Observable<ApiResponse<T>>;
  }

  // Error handling
  private handleError(error: HttpErrorResponse) {
    let errorMessage = 'An unknown error occurred!';
    
    if (error.error instanceof ErrorEvent) {
      // Client-side error
      errorMessage = `Error: ${error.error.message}`;
    } else {
      // Server-side error
      errorMessage = `Error Code: ${error.status}\nMessage: ${error.message}`;
    }
    
    console.error(errorMessage);
    return throwError(() => errorMessage);
  }
}