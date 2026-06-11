# CKD Test - Spring Boot CI/CD Project

这是一个适配 CI/CD 流水线的 Spring Boot 示例项目。

## 项目结构

```
ckd.test/
├── .github/workflows/
│   └── ci-cd.yml          # CI/CD 流水线配置
├── ci-cd/
│   ├── Dockerfile         # Docker 镜像构建文件
│   └── ci-cd.yml          # CI/CD 配置文件（备份）
├── src/
│   ├── main/
│   │   ├── java/com/example/ckdtest/
│   │   │   ├── CkdTestApplication.java      # 启动类
│   │   │   ├── controller/
│   │   │   │   ├── HealthController.java    # 健康检查接口
│   │   │   │   └── ProductController.java   # 产品管理接口
│   │   │   ├── entity/
│   │   │   │   └── Product.java             # 产品实体类
│   │   │   ├── repository/
│   │   │   │   └── ProductRepository.java   # 数据访问层
│   │   │   └── service/
│   │   │       └── ProductService.java      # 业务逻辑层
│   │   └── resources/
│   │       └── application.yml              # 应用配置文件
│   └── test/java/com/example/ckdtest/
│       ├── ProductRepositoryTest.java       # Repository 单元测试
│       └── ProductServiceIntegrationTest.java # 集成测试
├── .mvn/wrapper/
│   └── maven-wrapper.properties
├── pom.xml                  # Maven 配置文件
├── mvnw                     # Maven Wrapper (Linux/Mac)
├── mvnw.cmd                 # Maven Wrapper (Windows)
├── store.sql                # 数据库初始化脚本
├── .gitignore
└── server.log
```

## 技术栈

- **JDK**: 21
- **Spring Boot**: 3.2.5
- **Maven**: 3.9.6
- **MySQL**: 8.0
- **Spring Data JPA**: Hibernate ORM
- **Testing**: JUnit 5, Spring Boot Test

## API 接口

### 健康检查
- `GET /api/health` - 返回应用状态

### 产品管理
- `GET /api/products` - 获取所有产品
- `GET /api/products/{id}` - 根据 ID 获取产品
- `POST /api/products` - 创建新产品
- `PUT /api/products/{id}` - 更新产品
- `DELETE /api/products/{id}` - 删除产品

## 本地运行

### 前置条件
- JDK 21
- Maven 3.9+
- MySQL 8.0

### 步骤

1. 创建数据库
```sql
CREATE DATABASE store;
```

2. 执行初始化脚本
```bash
mysql -u root -p store < store.sql
```

3. 修改 `src/main/resources/application.yml` 中的数据库配置

4. 运行应用
```bash
./mvnw spring-boot:run
```

## 测试

运行所有测试：
```bash
./mvnw test
```

## CI/CD 流水线

项目配置了自动化 CI/CD 流水线，包含以下阶段：

1. **单元测试阶段**
   - 检出代码
   - 设置 JDK 21 环境
   - 启动 MySQL 8.0 服务容器
   - 初始化数据库
   - 执行单元测试和集成测试

2. **构建镜像阶段**
   - 打包 JAR 文件
   - 构建 Docker 镜像
   - 模拟推送到 Docker Hub

触发条件：推送到 `main` 分支时自动执行。

## 数据库配置

CI/CD 环境中的 MySQL 配置：
- Host: `localhost`
- Port: `3306`
- Database: `store`
- Username: `root`
- Password: `@Passw0rd`

## 注意事项

1. 确保 `store.sql` 文件在仓库根目录
2. CI/CD 使用 Maven Wrapper (`./mvnw`) 以确保环境一致性
3. 集成测试需要 MySQL 服务正常运行
4. Docker 构建时需要先生成 JAR 包
