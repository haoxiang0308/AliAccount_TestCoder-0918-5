# Angular HTTP Service

This workspace contains an Angular service for fetching data via HTTP requests.

## Service: DataFetchService

The `data-fetch.service.ts` file contains an Angular service called `DataFetchService` that provides methods for making HTTP requests (GET, POST, PUT, DELETE) to APIs.

### Features:
- GET requests with or without custom headers
- POST, PUT, and DELETE requests
- Generic URL requests
- TypeScript generics for type safety
- Uses Angular's HttpClient module

### Usage:
The service is providedIn: 'root', making it a singleton available throughout the application.

To use it in a component:
```typescript
constructor(private dataFetchService: DataFetchService) { }

// Example usage
this.dataFetchService.getData('posts').subscribe(data => {
  console.log(data);
});
```