package com.example.toastapp

import android.os.Bundle
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity

class ToastActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main) // You would need to create this layout
        
        // Display a toast message
        val toastMessage = "Hello! This is a toast message."
        Toast.makeText(this, toastMessage, Toast.LENGTH_LONG).show()
    }
}