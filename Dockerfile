# 1. 选择基础镜像（相当于选一个轻量级的Python操作系统）
FROM python:3.9-slim

# 2. 在容器内创建工作目录
WORKDIR /app

# 3. 将本地的依赖文件复制进容器（先只复制依赖，是为了利用Docker的缓存加速）
COPY requirements.txt .

# 4. 安装依赖
RUN pip install -i https://pypi.tuna.tsinghua.edu.cn/simple flask

# 5. 把当前目录下所有代码复制进容器
COPY . .

# 6. 告诉Docker，容器启动后监听哪个端口（仅仅是声明，实际映射还是靠 -p）
EXPOSE 5000

# 7. 容器启动时执行的命令
CMD ["python", "app.py"]