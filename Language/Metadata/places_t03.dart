// Copyright (c) 2026, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion
///  Metadata can appear before a library, part header, class, typedef, type
///  parameter, constructor, factory, function, parameter, or variable
///  declaration, and before an import, export, or part directive.
///
/// @description Check that metadata can appear before a typedef and a
/// parameter declared using the old function type syntax.
/// @author sgrekhov22@gmail.com

// @dart=3.15

class A {
  const A();
}

class B<T> {
  const B(T t);
}

void foo() {}

// typedef
@A()
typedef void Foo1();

@B<int>(42)
typedef void Foo2();

// function-typed parameter
void test1(@A() void f()) => f();
void test2(@B<int>(42) void f()) => f();

// type parameter of a typedef
typedef void Foo3<@A() T>(T t);
typedef void Foo4<@B<int>(42) T>(T t);

// parameter of a typedef
typedef void Foo5(@A() int x);
typedef void Foo6(@B<int>(42) int x);

main() {
  Foo1 f1 = foo;
  Foo2 f2 = foo;
  test1(foo);
  test2(foo);
  Foo3<int> f3 = (int x) {};
  Foo4<int> f4 = (int x) {};
  Foo5 f5 = (int x) {};
  Foo6 f6 = (int x) {};
}
