// Copyright (c) 2024, the Dart project authors.  Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

/// @assertion An augmenting declaration can have metadata attached to it.
///
/// @description Check that augmenting metadata does not replace the metadata of
/// the introductory declaration. Test that it is a compile-time error if an
/// annotation of the introductory declaration is a constant expression whose
/// evaluation throws, even if the augmenting declaration has metadata too. Test
/// variables.
/// @author sgrekhov22@gmail.com

// SharedOptions=--enable-experiment=augmentations,enhanced-parts

part of 'metadata_A01_t02.dart';

@Meta(true)
augment abstract String topLevelVariable;

augment class C {
  @Meta(true)
  augment static abstract String staticVariable;
  @Meta(true)
  augment abstract String instanceVariable;
}

augment mixin M {
  @Meta(true)
  augment static abstract String staticVariable;
  @Meta(true)
  augment abstract String instanceVariable;
}

augment enum E {
  ;
  @Meta(true)
  augment static abstract String staticVariable;
  @Meta(true)
  augment abstract final String instanceVariable;
}

augment extension Ext {
  @Meta(true)
  augment static abstract String staticVariable;
}

augment extension type ET {
  @Meta(true)
  augment static abstract String staticVariable;
  @Meta(true)
  augment abstract final String instanceVariable;
}
