import { NgModule } from '@angular/core';
import { CommonModule } from '@angular/common';
import { MyComponent } from './my-component/my-component.component';
import { MyService } from './my-service/my-service.service';
import { AnotherComponent } from './another-component/another-component.component';

@NgModule({
  declarations: [
    MyComponent,
    AnotherComponent
  ],
  imports: [
    CommonModule
  ],
  providers: [
    MyService
  ],
  exports: [
    MyComponent,
    AnotherComponent
  ]
})
export class MyRandomModule { }