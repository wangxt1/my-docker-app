from flask import Flask
import datetime
import os

app = Flask(__name__)

@app.route('/')
def hello():
    # 显示容器内部的主机名，方便我们观察
    return f"Hello DevOps! 当前时间: {datetime.datetime.now()}，容器ID: {os.uname().nodename}"

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)