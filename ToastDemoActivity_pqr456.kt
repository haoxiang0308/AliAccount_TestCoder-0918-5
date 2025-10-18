package com.example.toastdemo

import android.os.Bundle
import android.widget.Button
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity

class ToastDemoActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        // Create a simple layout programmatically
        val layout = android.widget.LinearLayout(this).apply {
            orientation = android.widget.LinearLayout.VERTICAL
        }
        
        val button = Button(this).apply {
            text = "Show Toast"
            setOnClickListener {
                val toastMessage = "Hello! This is a toast message."
                Toast.makeText(this@ToastDemoActivity, toastMessage, Toast.LENGTH_SHORT).show()
            }
        }
        
        layout.addView(button)
        setContentView(layout)
        
        // Show an initial toast when the activity starts
        Toast.makeText(this, "Activity created!", Toast.LENGTH_SHORT).show()
    }
}