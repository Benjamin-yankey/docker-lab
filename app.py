# app.py
import os
import socket
import datetime
from flask import Flask, jsonify
from dotenv import load_dotenv

load_dotenv()

app = Flask(__name__)
app.config['SECRET_KEY'] = os.getenv('FLASK_SECRET_KEY', os.urandom(24))

# Security headers
@app.after_request
def set_security_headers(response):
    response.headers['X-Content-Type-Options'] = 'nosniff'
    response.headers['X-Frame-Options'] = 'DENY'
    response.headers['X-XSS-Protection'] = '1; mode=block'
    response.headers['Strict-Transport-Security'] = 'max-age=31536000; includeSubDomains'
    response.headers['Content-Security-Policy'] = "default-src 'self'"
    return response

@app.route('/')
def home():
    return '''<!DOCTYPE html>
<html>
<head>
    <title>Docker Flask App</title>
    <style>
        body { font-family: Arial; text-align: center; padding: 50px; background: #f0f0f0; }
        h1 { color: #0066cc; }
        a { color: #0066cc; text-decoration: none; }
    </style>
</head>
<body>
    <h1>🐳 Hello from Docker!</h1>
    <p>Your Flask app is running successfully in a container.</p>
    <p><a href="/info">/info</a> | <a href="/health">/health</a> | <a href="/api/data">/api/data</a></p>
</body>
</html>'''

@app.route('/info')
def info():
    return jsonify({
        'hostname': socket.gethostname(),
        'environment': os.environ.get('ENV', 'development'),
        'timestamp': datetime.datetime.now().isoformat(),
        'version': '1.0.0'
    })

@app.route('/health')
def health():
    return jsonify({'status': 'healthy'}), 200

@app.route('/api/data')
def get_data():
    return jsonify({
        'message': 'Sample API endpoint',
        'data': [1, 2, 3, 4, 5]
    })

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=False)
