import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { Xyz987Component } from './xyz987.component';
import { AppComponent } from './app.component';

@NgModule({
  declarations: [
    AppComponent,
    Xyz987Component
  ],
  imports: [
    BrowserModule
  ],
  providers: [],
  bootstrap: [AppComponent]
})
export class AppModule { }