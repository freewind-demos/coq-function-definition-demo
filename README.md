# Coq 函数定义 Demo

## 简介

展示 Coq 中各种函数定义方式，包括基本函数、递归函数、高阶函数、Curry 化等。

## 基本原理

Coq 是一门纯函数式语言，函数定义是核心概念：

- **纯函数**：没有副作用，给定相同输入总是返回相同输出
- **静态类型**：每个函数都有类型签名
- **Curry 化**：多参数函数自动转换为单参数函数
- **模式匹配**：通过 match 进行分支处理

## 启动和使用

### 环境要求
- Coq 9.0+

### 运行
```bash
coqc demo.v
```

## 教程

### 1. 基本函数定义

```coq
Definition add (a b : nat) : nat := a + b.
```

语法结构：
- `Definition` - 关键字
- `add` - 函数名
- `(a b : nat)` - 参数列表，类型为 nat
- `: nat` - 返回类型
- `:= a + b` - 函数体

### 2. 模式匹配

使用 `match ... with` 进行模式匹配：

```coq
Definition is_zero (n : nat) : bool :=
  match n with
  | O => true
  | S _ => false
  end.
```

- `O` 匹配零
- `S _` 匹配任何非零数（后继）

### 3. 递归函数

使用 `Fixpoint` 定义递归函数：

```coq
Fixpoint factorial (n : nat) : nat :=
  match n with
  | O => 1
  | S n' => n * factorial n'
  end.
```

**注意**：递归函数必须使用 `Fixpoint` 而非 `Definition`。

### 4. let 表达式

用于局部绑定：

```coq
Definition complex_calc (x y : nat) : nat :=
  let a := x + y in
  let b := x * y in
  a + b.
```

### 5. 高阶函数

函数可以接收或返回函数：

```coq
Definition apply_twice (f : nat -> nat) (n : nat) : nat :=
  f (f n).
```

`nat -> nat` 表示"接收 nat 返回 nat 的函数"。

### 6. Curry 化

Coq 自动将多参数函数转换为单参数函数：

```coq
Definition add (a b : nat) := a + b.
(* 等价于 *)
Definition add := fun a : nat => fun b : nat => a + b.
```

所以 `add 3 4` 等价于 `(add 3) 4`。

### 7. 函数组合

```coq
Definition compose (A B C : Type) (f : B -> C) (g : A -> B) (x : A) : C :=
  f (g x).
```

## 关键代码详解

### factorial 递归函数

```coq
Fixpoint factorial (n : nat) : nat :=
  match n with
  | O => 1
  | S n' => n * factorial n'
  end.
```

- 基准情况：`O -> 1`
- 递归情况：`S n' -> n * factorial n'`
- Coq 要求递归函数必须终止，Fixpoint 通过结构递归保证这一点

### apply_twice 高阶函数

```coq
Definition apply_twice (f : nat -> nat) (n : nat) : nat :=
  f (f n).
```

- 参数 `f` 是一个函数：`nat -> nat`
- 对 `n` 两次应用 `f`
- 展示函数作为"一等公民"的特性
