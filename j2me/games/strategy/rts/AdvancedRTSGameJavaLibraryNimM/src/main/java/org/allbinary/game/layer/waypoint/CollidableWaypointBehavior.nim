#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2006 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/CollidableCompositeLayer as CollidableCompositeLayerModule
export CollidableCompositeLayerModule
import org/allbinary/game/layer/CollidableRTSBehavior as CollidableRTSBehaviorModule
export CollidableRTSBehaviorModule
import org/allbinary/game/collision/CollidableInterfaceCompositeInterface as CollidableInterfaceCompositeInterfaceModule
export CollidableInterfaceCompositeInterfaceModule

type
    CollidableWaypointBehavior* = ref object of CollidableRTSBehavior

proc newCollidableWaypointBehavior*(collidable: bool): CollidableWaypointBehavior
proc initCollidableWaypointBehavior*(this: CollidableWaypointBehavior, collidable: bool)
method isCollision*(this: CollidableWaypointBehavior, ownerLayer: CollidableCompositeLayer, collisionLayer: CollidableCompositeLayer): bool {.discardable.}
method collide*(this: CollidableWaypointBehavior, ownerLayer: CollidableCompositeLayer, collisionLayer: CollidableCompositeLayer)
method isCollisionInterface*(this: CollidableWaypointBehavior, ownerLayer: CollidableCompositeLayer, collidableInterface: CollidableInterfaceCompositeInterface): bool {.discardable.}
method collideInterface*(this: CollidableWaypointBehavior, ownerLayer: CollidableCompositeLayer, collidableInterface: CollidableInterfaceCompositeInterface)



proc initCollidableWaypointBehavior*(this: CollidableWaypointBehavior, collidable: bool) =
        initCollidableRTSBehavior(this, collidable)

proc newCollidableWaypointBehavior*(collidable: bool): CollidableWaypointBehavior =
    result = jnewNamed(CollidableWaypointBehavior(), "org.allbinary.game.layer.waypoint.CollidableWaypointBehavior")
    initCollidableWaypointBehavior(result, collidable)

method isCollision*(this: CollidableWaypointBehavior, ownerLayer: CollidableCompositeLayer, collisionLayer: CollidableCompositeLayer): bool {.discardable.} =
        return false

method collide*(this: CollidableWaypointBehavior, ownerLayer: CollidableCompositeLayer, collisionLayer: CollidableCompositeLayer) =
        discard

method isCollisionInterface*(this: CollidableWaypointBehavior, ownerLayer: CollidableCompositeLayer, collidableInterface: CollidableInterfaceCompositeInterface): bool {.discardable.} =
        return false

method collideInterface*(this: CollidableWaypointBehavior, ownerLayer: CollidableCompositeLayer, collidableInterface: CollidableInterfaceCompositeInterface) =
        discard

when declared(newCollidableWaypointBehaviorHook1):
    newCollidableWaypointBehaviorHook1 = proc (collidable: bool): CollidableRTSBehavior = newCollidableWaypointBehavior(collidable)

