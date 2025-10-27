import { Injectable } from '@angular/core';
import { HttpClient, HttpParams, HttpHeaders } from '@angular/common/http';
import { Observable, throwError } from 'rxjs';
import { catchError, retry } from 'rxjs/operators';

export interface ApiResponse<T = any> {
  data: T;
  status: number;
  message?: string;
}

@Injectable({
  providedIn: 'root'
})
export class RandomHttpService4829 {
  private apiUrl = 'https://api.example.com'; // Replace with your API URL

  constructor(private http: HttpClient) { }

  /**
   * GET request with error handling
   */
  get<T>(endpoint: string, params?: any): Observable<ApiResponse<T>> {
    let httpParams = new HttpParams();
    
    if (params) {
      Object.keys(params).forEach(key => {
        httpParams = httpParams.set(key, params[key]);
      });
    }

    return this.http.get<T>(`${this.apiUrl}/${endpoint}`, { params: httpParams }).pipe(
      retry(2), // Retry failed request up to 2 times
      catchError(this.handleError),
      // Wrap response in ApiResponse interface
      // Note: In a real implementation, you might want to map the response properly
    ) as Observable<ApiResponse<T>>;
  }

  /**
   * POST request with error handling
   */
  post<T>(endpoint: string, body: any): Observable<ApiResponse<T>> {
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });

    return this.http.post<T>(`${this.apiUrl}/${endpoint}`, body, { headers }).pipe(
      catchError(this.handleError)
    ) as Observable<ApiResponse<T>>;
  }

  /**
   * PUT request with error handling
   */
  put<T>(endpoint: string, body: any): Observable<ApiResponse<T>> {
    const headers = new HttpHeaders({
      'Content-Type': 'application/json'
    });

    return this.http.put<T>(`${this.apiUrl}/${endpoint}`, body, { headers }).pipe(
      catchError(this.handleError)
    ) as Observable<ApiResponse<T>>;
  }

  /**
   * DELETE request with error handling
   */
  delete<T>(endpoint: string): Observable<ApiResponse<T>> {
    return this.http.delete<T>(`${this.apiUrl}/${endpoint}`).pipe(
      catchError(this.handleError)
    ) as Observable<ApiResponse<T>>;
  }

  /**
   * Error handling method
   */
  private handleError(error: any) {
    console.error('An error occurred:', error);
    return throwError(() => error);
  }
}