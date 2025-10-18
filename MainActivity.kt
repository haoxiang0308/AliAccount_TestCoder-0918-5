package com.example.toastapp

import android.os.Bundle
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity

class MainActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        // Display a toast message when the activity is created
        val toastMessage = "Hello! This is a toast message."
        Toast.makeText(this, toastMessage, Toast.LENGTH_LONG).show()
        
        // Set an empty content view since we're just showing a toast
        setContentView(android.R.layout.simple_list_item_1)
    }
}