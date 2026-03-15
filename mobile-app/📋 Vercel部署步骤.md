# 🚀 Vercel 部署图文教程 - 5分钟完成

## 📋 准备工作

文件夹位置：`C:\Users\R\real-estate-project-tracker\mobile-app`

已包含文件：
- ✅ index.html（主程序）
- ✅ vercel.json（配置文件）

---

## 🌐 部署步骤（网页版，最简单）

### 第1步：访问 Vercel

打开浏览器，访问：**https://vercel.com**

### 第2步：注册/登录

点击右上角 **"Sign Up"** 或 **"Login"**

可以选择以下方式登录（推荐按顺序）：
1. **GitHub**（如果有GitHub账号）
2. **Google**
3. **Email**（使用邮箱注册，国内推荐）

![登录方式]

### 第3步：创建新项目

登录后，点击：
- **"Add New"** → **"Project"**

### 第4步：上传项目

看到 "Import Git Repository" 页面后：

**方式A：拖拽上传（最简单）**
1. 找到页面上的 **"Upload"** 选项（可能需要滚动到页面下方）
2. 或者直接拖拽 `mobile-app` 文件夹到页面上

**方式B：从GitHub导入**
1. 先把项目上传到 GitHub
2. 然后在 Vercel 选择导入

### 第5步：配置项目

填写项目信息：
- **Project Name**: real-estate-tracker（可自定义）
- **Framework Preset**: Other
- **Root Directory**: .（保持默认）

点击 **"Deploy"** 按钮

### 第6步：等待部署

- 部署过程约 1-2 分钟
- 看到绿色 "Congratulations" 表示成功！

### 第7步：获取链接

成功后，你会看到链接：
```
https://real-estate-tracker.vercel.app
```
或
```
https://real-estate-tracker-你的用户名.vercel.app
```

**点击 "Visit" 按钮即可访问！**

---

## 🎉 部署成功！

现在你可以：

1. **测试访问**
   - 用手机浏览器打开链接
   - 测试登录功能

2. **发送给员工**
   ```
   📱 手机使用方式：
   方式1: 直接发送链接
   方式2: 生成二维码让员工扫码
   ```

3. **修改默认密码**
   ```
   打开 index.html
   找到 CONFIG.users 部分
   修改用户名和密码
   重新部署
   ```

---

## 🔧 常见问题

### Q1: 部署后打开显示404
A: 确保上传了整个 mobile-app 文件夹，包含 vercel.json

### Q2: 国内访问慢
A: Vercel 在国内有CDN，速度应该可以接受。如需更快，考虑使用 Gitee Pages

### Q3: 想要自定义域名
A:
1. 在 Vercel 项目设置中
2. 选择 "Domains"
3. 添加你的域名

### Q4: 如何更新系统？
A: 修改 index.html 后，在 Vercel 点击 "Redeploy" 即可

---

## 📱 员工使用指南

发送给员工的消息模板：

```
【房地产项目流程系统】手机版上线啦！

🔗 访问链接：https://你的链接.vercel.app

📱 使用方式：
1. 点击链接或扫描二维码
2. 输入账号密码登录
3. 开始使用

🔑 默认账号：
管理员: admin / admin888
员工: user1 / 123456

💡 建议：添加到主屏幕，使用更方便！
```

---

## 🔄 更新系统

当你修改了 index.html 后：

1. 打开 Vercel 控制台
2. 找到你的项目
3. 点击 "Redeploy"
4. 等待1-2分钟即可更新

---

*祝您部署顺利！如有问题，欢迎咨询*
