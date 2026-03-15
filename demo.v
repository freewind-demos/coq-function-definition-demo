(* Coq 函数定义 Demo *)

(* 1. 基本函数定义 *)
Definition add (a b : nat) : nat := a + b.

Compute add 3 4.  (* 结果: 7 *)

(* 2. 使用 match 进行模式匹配 *)
(* 定义一个判断自然数是否为零的函数 *)
Definition is_zero (n : nat) : bool :=
  match n with
  | O => true
  | S _ => false
  end.

Compute is_zero 0.   (* true *)
Compute is_zero 5.   (* false *)

(* 3. 多参数函数 *)
Definition add3 (a b c : nat) : nat := a + b + c.

Compute add3 1 2 3.  (* 6 *)

(* 4. 递归函数 - 使用 Fixpoint *)
Fixpoint factorial (n : nat) : nat :=
  match n with
  | O => 1
  | S n' => n * factorial n'
  end.

Compute factorial 5.  (* 120 *)

(* 5. 嵌套函数定义 - 使用 let ... in *)
Definition complex_calc (x y : nat) : nat :=
  let a := x + y in
  let b := x * y in
  a + b.

Compute complex_calc 3 4.  (* 3+4 + 3*4 = 7 + 12 = 19 *)

(* 6. 高阶函数 - 接收或返回函数 *)
Definition apply_twice (f : nat -> nat) (n : nat) : nat :=
  f (f n).

Definition inc (n : nat) := n + 1.

Compute apply_twice inc 5.  (* 7 *)

(* 7.  Curry 化 - Coq 默认支持 *)
(* add 实际上是一个 curried 函数 *)
(* add 3 4 等价于 (add 3) 4 *)

Definition curried_add (n : nat) : nat -> nat := fun m : nat => n + m.

Compute (curried_add 3) 4.  (* 7 *)

(* 8. 使用参数名 *)
Definition add' (a : nat) (b : nat) : nat := a + b.

Compute add' 10 20.  (* 30 *)

(* 9. 指定参数顺序 *)
Arguments add a b : rename.

(* 10. 使用已有的函数组合 *)
Definition compose (A B C : Type) (f : B -> C) (g : A -> B) (x : A) : C :=
  f (g x).

Definition plus_one (n : nat) := n + 1.
Definition times_two (n : nat) := n * 2.

Definition plus_one_then_double := compose _ _ _ times_two plus_one.

Compute plus_one_then_double 3.  (* (3+1)*2 = 8 *)
