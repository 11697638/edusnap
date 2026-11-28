# EduSnap

Session 1 的产出：一个跑得起来的 Flutter 骨架，目录按 `Models / Component / Pages / Utils` 分层，
并用一份最小可运行的示例把 **Model / View / Controller** 的职责边界钉死。

## 1. 目录结构

```
edusnap/
├─ lib/
│  ├─ main.dart                     # 组装入口：创建 Controller，注入页面
│  ├─ Models/                       # M —— 数据与数据自身的规则
│  │  └─ student.dart
│  ├─ Controllers/                  # C —— 唯一持有可变状态、唯一改数据的地方
│  │  └─ student_controller.dart
│  ├─ Pages/                        # V（页面）
│  │  └─ home_page.dart
│  ├─ Component/                    # V（可复用组件）
│  │  └─ student_card.dart
│  └─ Utils/                        # 常量与纯函数
│     └─ app_theme.dart
├─ test/
│  └─ student_test.dart             # 不碰 UI 的单测，验证 M 与 C
└─ pubspec.yaml
```

> 说明：清单要求 `lib` 里有 `Models / Component / Pages / Utils` 四个目录，这四个都在。
> 我额外加了 `Controllers/`，因为把 Controller 硬塞进 `Pages/` 会让「页面」目录既放视图又放逻辑，
> 分层就白做了。如果老师要求严格只有四个目录，把 `student_controller.dart` 移到 `Pages/` 下即可，
> 代码本身不用改。

## 2. 三层的职责与铁律

| 层 | 放在哪 | 可以做什么 | 绝对不可以做什么 |
| --- | --- | --- | --- |
| **Model** | `Models/` | 定义字段、`fromJson`/`toJson`、`copyWith`、由字段推导的纯计算（`grade`、`isPassed`） | `import material.dart`、发请求、读 `BuildContext`、持有可变全局状态 |
| **View** | `Pages/`、`Component/` | 布局、样式、动画、导航、弹窗；把用户点击翻译成对 Controller 的方法调用 | 直接改 Model 字段、写业务规则、自己再存一份数据副本 |
| **Controller** | `Controllers/` | 加载数据、校验、改 Model、`notifyListeners()`、暴露只读状态 | 认识 Widget、`import material.dart`、直接操作 UI |

三条最容易踩的规则，示例代码里都刻意做了对照：

1. **页面不复制数据**：`HomePage` 用 `AnimatedBuilder` 监听 Controller，不把 `students` 抄进 `State`。
   抄一份就会出现「列表显示 92 分、点加号后还是 92」的经典不一致。
2. **改数据只有一条路**：`controller.addScore(id, delta)`。分数钳制在 0~100 写在 Controller 里，
   而不是在每个按钮的 `onPressed` 里各写一遍。
3. **Model 不依赖 UI**：`test/student_test.dart` 能直接 `import` Model 和 Controller 跑单测，不需要 `pumpWidget`。
   这就是分层好坏的试金石——业务逻辑能不能脱离界面被验证。

## 3. 怎么跑

```cmd
:: 方式一：用环境里的启动器（Flutter 在本机是便携安装的）
cd C:\Users\Lenovo\Documents\deepseek-harness\default-workspace\edusnap-env
flutter.cmd run -d chrome        :: 浏览器里跑，最快看到界面
flutter.cmd devices              :: 看有哪些可用设备

:: 方式二：如果已经把 flutter\bin 加进 PATH
cd edusnap
flutter run -d chrome
```

校验命令：

```cmd
flutter.cmd analyze     :: 静态检查，要求 0 issue
flutter.cmd test        :: 跑单测
flutter.cmd build web   :: 产出 build/web，可直接部署
```

## 4. 分支约定

- `main`：只接受能跑通 `analyze` + `test` 的合并，不直接提交。
- `dev/<你的名字>`：个人开发分支，日常提交都推到这里。
- 提交粒度：一个可描述的行为一次提交，不要「改了一堆」一次提交。

## 5. Session 1 验收对照

| 项 | 状态 |
| --- | --- |
| Environment：Cursor + Flutter + SourceTree + 可运行 target | Cursor 3.27.22 ✅ / Flutter 3.47.9 ✅（已在 PATH）/ SourceTree 3.4.33 ✅ / 运行 target = Chrome ✅ |
| Project：edusnap 创建并跑起来 | `flutter create` ✅，`build web` ✅，`build apk --debug` ✅（143 MB） |
| Structure：lib 有四个目录 | `Models / Component / Pages / Utils` ✅（另有 `Controllers`） |
| Architecture：说得清 MVC 职责与规则 | 见第 2 节 |
| Code Management：私有仓库 + 个人分支 | 本地 `main` + `dev/session1` 已提交；远端待你给仓库地址 |

![界面](docs/screenshot-home.png)

环境细节（为什么 flutter 走包装器、NDK/签名怎么改的）见 `../edusnap-env/README-环境.md`。
