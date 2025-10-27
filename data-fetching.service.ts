import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface ApiResponse {
  // Define a generic interface for API responses
  [key: string]: any;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchingService {
  private baseUrl = ''; // Base URL can be configured as needed

  constructor(private http: HttpClient) { }

  /**
   * Generic method to get data from an API endpoint
   * @param url The API endpoint URL
   * @returns Observable of the API response
   */
  getData<T = ApiResponse>(url: string): Observable<T> {
    const fullUrl = this.baseUrl ? `${this.baseUrl}${url}` : url;
    return this.http.get<T>(fullUrl);
  }

  /**
   * Generic method to post data to an API endpoint
   * @param url The API endpoint URL
   * @param data The data to send in the request body
   * @returns Observable of the API response
   */
  postData<T = ApiResponse>(url: string, data: any): Observable<T> {
    const fullUrl = this.baseUrl ? `${this.baseUrl}${url}` : url;
    return this.http.post<T>(fullUrl, data, {
      headers: new HttpHeaders({
        'Content-Type': 'application/json'
      })
    });
  }

  /**
   * Generic method to put data to an API endpoint
   * @param url The API endpoint URL
   * @param data The data to send in the request body
   * @returns Observable of the API response
   */
  putData<T = ApiResponse>(url: string, data: any): Observable<T> {
    const fullUrl = this.baseUrl ? `${this.baseUrl}${url}` : url;
    return this.http.put<T>(fullUrl, data, {
      headers: new HttpHeaders({
        'Content-Type': 'application/json'
      })
    });
  }

  /**
   * Generic method to delete data at an API endpoint
   * @param url The API endpoint URL
   * @returns Observable of the API response
   */
  deleteData<T = ApiResponse>(url: string): Observable<T> {
    const fullUrl = this.baseUrl ? `${this.baseUrl}${url}` : url;
    return this.http.delete<T>(fullUrl);
  }
}