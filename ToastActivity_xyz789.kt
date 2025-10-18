package com.example.toastapp

import android.os.Bundle
import android.widget.Button
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity

class ToastActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        // Set a simple layout with a button
        setContentView(R.layout.activity_toast)
        
        val toastButton = findViewById<Button>(R.id.toast_button)
        toastButton.setOnClickListener {
            showCustomToast()
        }
    }
    
    private fun showCustomToast() {
        val toastMessage = "Hello! This is a toast message."
        Toast.makeText(this, toastMessage, Toast.LENGTH_SHORT).show()
    }
}