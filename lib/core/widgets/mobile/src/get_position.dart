/*
 * Copyright (c) 2021 Simform Solutions
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be
 * included in all copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
 * SOFTWARE.
 */

import 'package:flutter/material.dart';

class GetPosition {
  final GlobalKey? key;
  final EdgeInsets padding;
  final double? screenWidth;
  final double? screenHeight;

  GetPosition({
    this.key,
    this.padding = EdgeInsets.zero,
    this.screenWidth,
    this.screenHeight,
  });

  Rect getRect() {
    final renderObject = key?.currentContext?.findRenderObject();
    if (renderObject == null || renderObject is! RenderBox) {
      return const Rect.fromLTRB(0, 0, 0, 0);
    }
    final box = renderObject;

    final topLeft = box.localToGlobal(const Offset(0.0, 0.0));
    final bottomRight = box.localToGlobal(box.size.bottomRight(Offset.zero));

    return Rect.fromPoints(
      topLeft - Offset(padding.left, padding.top),
      bottomRight + Offset(padding.right, padding.bottom),
    );
  }

  ///Get the bottom position of the widget
  double getBottom() {
    final renderObject = key?.currentContext?.findRenderObject();
    if (renderObject == null || renderObject is! RenderBox) return 0;
    final box = renderObject;

    final boxOffset = box.localToGlobal(const Offset(0.0, 0.0));
    if (boxOffset.dy.isNaN) return padding.bottom;
    final bottomRight = box.size.bottomRight(boxOffset);
    return bottomRight.dy + padding.bottom;
  }

  ///Get the top position of the widget
  double getTop() {
    final renderObject = key?.currentContext?.findRenderObject();
    if (renderObject == null || renderObject is! RenderBox) return 0;
    final box = renderObject;

    final boxOffset = box.localToGlobal(const Offset(0.0, 0.0));
    if (boxOffset.dy.isNaN) return 0 - padding.top;
    final topLeft = box.size.topLeft(boxOffset);
    return topLeft.dy - padding.top;
  }

  ///Get the left position of the widget
  double getLeft() {
    final renderObject = key?.currentContext?.findRenderObject();
    if (renderObject == null || renderObject is! RenderBox) return 0;
    final box = renderObject;

    final boxOffset = box.localToGlobal(const Offset(0.0, 0.0));
    if (boxOffset.dx.isNaN) return 0 - padding.left;
    final topLeft = box.size.topLeft(boxOffset);
    return topLeft.dx - padding.left;
  }

  ///Get the right position of the widget
  double getRight() {
    final renderObject = key?.currentContext?.findRenderObject();
    if (renderObject == null || renderObject is! RenderBox) return 0;
    final box = renderObject;

    final boxOffset = box.localToGlobal(const Offset(0.0, 0.0));
    if (boxOffset.dx.isNaN) return padding.right;
    final bottomRight =
        box.size.bottomRight(box.localToGlobal(const Offset(0.0, 0.0)));
    return bottomRight.dx + padding.right;
  }

  double getHeight() => getBottom() - getTop();

  double getWidth() => getRight() - getLeft();

  double getCenter() => (getLeft() + getRight()) / 2;
}
