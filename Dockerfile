# Step 1: Use a lightweight official Python image
FROM python:3.10-slim

# Step 2: Set working directory inside the container
WORKDIR /app

# Step 3: Copy requirements and install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -i https://pypi.tuna.tsinghua.edu.cn/simple -r requirements.txt

# Step 4: Copy the rest of the application code
COPY . .

# Step 5: Expose the port your app runs on (FastAPI or Flask default 8000)
EXPOSE 8000

# Step 6: Command to run your backend app
# FastAPI version (most likely):
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]

# If you find later it's Flask, replace the CMD line with:
# CMD ["python", "app.py"]
