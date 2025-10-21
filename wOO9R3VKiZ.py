import os
import json
import random
import string
from datetime import datetime
from http.server import HTTPServer, BaseHTTPRequestHandler

class FormHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        """Serve the HTML form"""
        if self.path == '/':
            self.send_response(200)
            self.send_header('Content-type', 'text/html')
            self.end_headers()
            
            form_html = '''
            <!DOCTYPE html>
            <html>
            <head>
                <title>Form Processing Example</title>
                <style>
                    body { font-family: Arial, sans-serif; margin: 40px; }
                    .form-group { margin-bottom: 15px; }
                    label { display: block; margin-bottom: 5px; }
                    input, textarea, select { width: 300px; padding: 8px; }
                    button { padding: 10px 20px; background: #007cba; color: white; border: none; cursor: pointer; }
                    button:hover { background: #005a87; }
                </style>
            </head>
            <body>
                <h1>Form Processing Example</h1>
                <form method="post" action="/">
                    <div class="form-group">
                        <label for="name">Name:</label>
                        <input type="text" id="name" name="name" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="email">Email:</label>
                        <input type="email" id="email" name="email" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="message">Message:</label>
                        <textarea id="message" name="message" rows="5"></textarea>
                    </div>
                    
                    <div class="form-group">
                        <label for="subject">Subject:</label>
                        <select id="subject" name="subject">
                            <option value="general">General Inquiry</option>
                            <option value="support">Support</option>
                            <option value="feedback">Feedback</option>
                        </select>
                    </div>
                    
                    <button type="submit">Submit Form</button>
                </form>
            </body>
            </html>
            '''
            self.wfile.write(form_html.encode())
        else:
            self.send_response(404)
            self.end_headers()

    def do_POST(self):
        """Process form data and save with random filename"""
        content_length = int(self.headers['Content-Length'])
        post_data = self.rfile.read(content_length).decode('utf-8')
        
        # Parse form data
        form_data = {}
        for pair in post_data.split('&'):
            if '=' in pair:
                key, value = pair.split('=', 1)
                # URL decode
                key = key.replace('+', ' ').replace('%20', ' ')
                value = value.replace('+', ' ').replace('%20', ' ')
                form_data[key] = value
        
        # Log the submission
        timestamp = datetime.now().strftime('%Y-%m-%d %H:%M:%S')
        log_entry = f"[{timestamp}] Form submission: {json.dumps(form_data)}\n"
        
        with open('form_submissions.log', 'a') as log_file:
            log_file.write(log_entry)
        
        # Generate random filename
        random_filename = self.generate_random_filename()
        
        # Copy this script to the random filename
        with open(__file__, 'r') as source_file:
            script_content = source_file.read()
        
        with open(random_filename, 'w') as dest_file:
            dest_file.write(script_content)
        
        # Send response
        self.send_response(200)
        self.send_header('Content-type', 'text/html')
        self.end_headers()
        
        response_html = f'''
        <h2>Form processed successfully!</h2>
        <p>Your form data has been received and processed.</p>
        <p>This script has been saved with a random name: <strong>{random_filename}</strong></p>
        <p>Submitted data: <pre>{json.dumps(form_data, indent=2)}</pre></p>
        '''
        self.wfile.write(response_html.encode())

    def generate_random_filename(self, extension='py'):
        """Generate a random filename"""
        characters = string.ascii_letters + string.digits
        random_string = ''.join(random.choice(characters) for _ in range(10))
        return f"{random_string}.{extension}"

def run_server(port=8000):
    server_address = ('', port)
    httpd = HTTPServer(server_address, FormHandler)
    print(f"Starting server on port {port}...")
    print("Visit http://localhost:8000 to access the form")
    httpd.serve_forever()

if __name__ == '__main__':
    # If run directly, just generate a random filename copy of the script
    import string
    import random
    
    characters = string.ascii_letters + string.digits
    random_string = ''.join(random.choice(characters) for _ in range(10))
    random_filename = f"{random_string}.py"
    
    with open(__file__, 'r') as source_file:
        script_content = source_file.read()
    
    with open(random_filename, 'w') as dest_file:
        dest_file.write(script_content)
    
    print(f"Form processing script created and saved with random filename: {random_filename}")
    print("To run the web server, execute: python3", random_filename)