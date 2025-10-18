from fastapi import FastAPI
import uvicorn

app = FastAPI()

@app.post('/data')
async def create_data(item: dict):
    # Process the incoming data
    print(f'Received data: {item}')
    # Here you could save to database, process, etc.
    return {'message': 'Data received successfully', 'received_data': item}

if __name__ == '__main__':
    uvicorn.run(app, host='0.0.0.0', port=8000)
