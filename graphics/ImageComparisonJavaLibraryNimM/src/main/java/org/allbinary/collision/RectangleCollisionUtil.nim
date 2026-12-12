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
# package org.allbinary.collision

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/graphics/GPoint as GPointModule
export GPointModule
import org/allbinary/collision/Rectangle as RectangleModule
export RectangleModule

type
    RectangleCollisionUtil* = ref object of JObject

proc newRectangleCollisionUtil*(): RectangleCollisionUtil
proc initRectangleCollisionUtil*(this: RectangleCollisionUtil)
proc isCollision*(t: typedesc[RectangleCollisionUtil], rectangle: Rectangle, point: GPoint): bool {.discardable.}
proc isCollision*(t: typedesc[RectangleCollisionUtil], rectangle1: Rectangle, rectangle2: Rectangle): bool {.discardable.}
proc isCollision*(t: typedesc[RectangleCollisionUtil], rectX1: int32, rectY1: int32, rectX2: int32, rectY2: int32, rect2X1: int32, rect2Y1: int32, rect2X2: int32, rect2Y2: int32): bool {.discardable.}



proc initRectangleCollisionUtil*(this: RectangleCollisionUtil) =
        discard
        discard

proc newRectangleCollisionUtil*(): RectangleCollisionUtil =
    result = jnewNamed(RectangleCollisionUtil(), "org.allbinary.collision.RectangleCollisionUtil")
    initRectangleCollisionUtil(result)

proc isCollision*(t: typedesc[RectangleCollisionUtil], rectangle: Rectangle, point: GPoint): bool {.discardable.} =
        if point.getX() > (rectangle.x +% rectangle.getWidth()) or point.getY() > (rectangle.y +% rectangle.getHeight()) or point.getX() < rectangle.x or point.getY() < rectangle.y:
            return false
        else:
            return true

proc isCollision*(t: typedesc[RectangleCollisionUtil], rectangle1: Rectangle, rectangle2: Rectangle): bool {.discardable.} =
        return RectangleCollisionUtil.isCollision(rectangle1.x, rectangle1.y, rectangle1.x +% rectangle1.width, rectangle1.y +% rectangle1.height, rectangle2.x, rectangle2.y, rectangle2.x +% rectangle2.width, rectangle2.y +% rectangle2.height)

proc isCollision*(t: typedesc[RectangleCollisionUtil], rectX1: int32, rectY1: int32, rectX2: int32, rectY2: int32, rect2X1: int32, rect2Y1: int32, rect2X2: int32, rect2Y2: int32): bool {.discardable.} =
        if rect2X1 >= rectX2 or rect2Y1 >= rectY2 or rect2X2 <= rectX1 or rect2Y2 <= rectY1:
            return false
        else:
            return true

when defined(jStaticCheck):
    proc jStaticCheckRectangleCollisionUtil() {.used.} =
        discard RectangleCollisionUtil.isCollision(default(Rectangle), default(GPoint))
        discard RectangleCollisionUtil.isCollision(default(Rectangle), default(Rectangle))
        discard RectangleCollisionUtil.isCollision(default(int32), default(int32), default(int32), default(int32), default(int32), default(int32), default(int32), default(int32))


