#[
 
  AllBinary Open License Version 1
  Copyright (c) 2011 AllBinary
  
  By agreeing to this license you and any business entity you represent are
  legally bound to the AllBinary Open License Version 1 legal agreement.
  
  You may obtain the AllBinary Open License Version 1 legal agreement from
  AllBinary or the root directory of AllBinary's AllBinary Platform repository.
  
  Created By: Travis Berthelot
    
]#
# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles

{.warning[UnusedImport]: off.}
import allbinary_java
import javax/microedition/khronos/opengles/GL10 as GL10Module
export GL10Module
import javax/microedition/lcdui/Graphics as GraphicsModule
export GraphicsModule

type
    OpenGLESStrings* = ref object of JObject

proc newOpenGLESStrings*(): OpenGLESStrings
method set*(this: OpenGLESStrings, gl: GL10) {.base.}
method initFont*(this: OpenGLESStrings, gl: GL10, width: int32, height: int32) {.base.}
method update*(this: OpenGLESStrings, gl: GL10, width: int32, height: int32) {.base.}
method drawChar*(this: OpenGLESStrings, gl: GL10, graphics: Graphics, character: uint16, x: int32, y: int32, anchor: int32) {.base.}
method drawChars*(this: OpenGLESStrings, gl: GL10, graphics: Graphics, data: JArray[uint16], offset: int32, length: int32, x: int32, y: int32, anchor: int32) {.base.}
method drawString*(this: OpenGLESStrings, gl: GL10, graphics: Graphics, string: string, x: int32, y: int32, anchor: int32) {.base.}
method drawSubstring*(this: OpenGLESStrings, gl: GL10, graphics: Graphics, string: string, offset: int32, len: int32, x: int32, y: int32, anchor: int32) {.base.}
method charWidth*(this: OpenGLESStrings, ch: uint16): int32 {.base, discardable.}
method charsWidth*(this: OpenGLESStrings, ch: JArray[uint16], offset: int32, length: int32): int32 {.base, discardable.}
method stringWidth*(this: OpenGLESStrings, string: string): int32 {.base, discardable.}
method stringWidth*(this: OpenGLESStrings, string: string, offset: int32, len: int32): int32 {.base, discardable.}



proc initOpenGLESStrings*(this: OpenGLESStrings) =
    discard

proc newOpenGLESStrings*(): OpenGLESStrings =
    result = jnewNamed(OpenGLESStrings(), "org.allbinary.graphics.opengles.OpenGLESStrings")
    initOpenGLESStrings(result)

method set*(this: OpenGLESStrings, gl: GL10) {.base.} =
        raise newJException("RuntimeException", "")

method initFont*(this: OpenGLESStrings, gl: GL10, width: int32, height: int32) {.base.} =
        raise newJException("RuntimeException", "")

method update*(this: OpenGLESStrings, gl: GL10, width: int32, height: int32) {.base.} =
        raise newJException("RuntimeException", "")

method drawChar*(this: OpenGLESStrings, gl: GL10, graphics: Graphics, character: uint16, x: int32, y: int32, anchor: int32) {.base.} =
        raise newJException("RuntimeException", "")

method drawChars*(this: OpenGLESStrings, gl: GL10, graphics: Graphics, data: JArray[uint16], offset: int32, length: int32, x: int32, y: int32, anchor: int32) {.base.} =
        raise newJException("RuntimeException", "")

method drawString*(this: OpenGLESStrings, gl: GL10, graphics: Graphics, string: string, x: int32, y: int32, anchor: int32) {.base.} =
        raise newJException("RuntimeException", "")

method drawSubstring*(this: OpenGLESStrings, gl: GL10, graphics: Graphics, string: string, offset: int32, len: int32, x: int32, y: int32, anchor: int32) {.base.} =
        raise newJException("RuntimeException", "")

method charWidth*(this: OpenGLESStrings, ch: uint16): int32 {.base, discardable.} =
        raise newJException("RuntimeException", "")

method charsWidth*(this: OpenGLESStrings, ch: JArray[uint16], offset: int32, length: int32): int32 {.base, discardable.} =
        raise newJException("RuntimeException", "")

method stringWidth*(this: OpenGLESStrings, string: string): int32 {.base, discardable.} =
        raise newJException("RuntimeException", "")

method stringWidth*(this: OpenGLESStrings, string: string, offset: int32, len: int32): int32 {.base, discardable.} =
        raise newJException("RuntimeException", "")

