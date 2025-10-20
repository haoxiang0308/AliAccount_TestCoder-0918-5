import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataServiceConfig {
  baseUrl?: string;
}

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private baseUrl = 'https://api.example.com'; // Default base URL

  constructor(private http: HttpClient) { }

  /**
   * GET request
   * @param endpoint API endpoint to call
   * @param options Optional HTTP options
   * @returns Observable of the response
   */
  getData<T>(endpoint: string, options?: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<T>(url, options);
  }

  /**
   * POST request
   * @param endpoint API endpoint to call
   * @param body Request body
   * @param options Optional HTTP options
   * @returns Observable of the response
   */
  postData<T>(endpoint: string, body: any, options?: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.post<T>(url, body, options);
  }

  /**
   * PUT request
   * @param endpoint API endpoint to call
   * @param body Request body
   * @param options Optional HTTP options
   * @returns Observable of the response
   */
  putData<T>(endpoint: string, body: any, options?: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.put<T>(url, body, options);
  }

  /**
   * DELETE request
   * @param endpoint API endpoint to call
   * @param options Optional HTTP options
   * @returns Observable of the response
   */
  deleteData<T>(endpoint: string, options?: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<T>(url, options);
  }

  /**
   * Method to update the base URL
   * @param newBaseUrl New base URL to use for API calls
   */
  setBaseUrl(newBaseUrl: string): void {
    this.baseUrl = newBaseUrl;
  }
}