#[
  
  AllBinary Open License Version 1 
  Copyright (c) 2003 AllBinary 
   
  By agreeing to this license you and any business entity you represent are 
  legally bound to the AllBinary Open License Version 1 legal agreement. 
   
  You may obtain the AllBinary Open License Version 1 legal agreement from 
  AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
   
  Created By: Travis Berthelot 
    
]#
# Generated Code Do Not Modify
# package org.allbinary.game.layer

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/game/layer/special/CollidableDestroyableDamageableBehavior as CollidableDestroyableDamageableBehaviorModule
export CollidableDestroyableDamageableBehaviorModule
import org/allbinary/game/layer/CollidableCompositeLayer as CollidableCompositeLayerModule
export CollidableCompositeLayerModule

type
    CollidableRTSBehavior* = ref object of CollidableDestroyableDamageableBehavior

proc newCollidableRTSBehavior*(collidable: bool): CollidableRTSBehavior
proc initCollidableRTSBehavior*(this: CollidableRTSBehavior, collidable: bool)
method isCollision*(this: CollidableRTSBehavior, ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableCompositeLayer): bool {.discardable.}
method collide*(this: CollidableRTSBehavior, ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableCompositeLayer)
method collideNone*(this: CollidableRTSBehavior, ownerLayer: CollidableCompositeLayer, collidableInterface: CollidableCompositeLayer) {.base.}

import org/allbinary/game/collision/CollisionType as CollisionTypeModule
export CollisionTypeModule
import org/allbinary/game/collision/CollisionTypeFactory as CollisionTypeFactoryModule
export CollisionTypeFactoryModule


proc initCollidableRTSBehavior*(this: CollidableRTSBehavior, collidable: bool) =
        initCollidableDestroyableDamageableBehavior(this, collidable)

proc newCollidableRTSBehavior*(collidable: bool): CollidableRTSBehavior =
    result = jnewNamed(CollidableRTSBehavior(), "org.allbinary.game.layer.CollidableRTSBehavior")
    initCollidableRTSBehavior(result, collidable)

method isCollision*(this: CollidableRTSBehavior, ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableCompositeLayer): bool {.discardable.} =
        let collisionTypeFactory: CollisionTypeFactory = CollisionTypeFactory.getInstance()
        let collisionType: CollisionType = collidableInterfaceCompositeInterface.getCollidableInferface().getCollisionTypeWith(ownerLayer)
        if (jSame(collisionType, collisionTypeFactory.PICKUP)):
            discard
        elif (jSame(collisionType, collisionTypeFactory.COLLISION)):
            return procCall(CollidableDestroyableDamageableBehavior(this).isCollision(ownerLayer, collidableInterfaceCompositeInterface))
        else:
            if collidableInterfaceCompositeInterface.getX2() <= ownerLayer.getXP() or collidableInterfaceCompositeInterface.getY2() <= ownerLayer.getYP() or collidableInterfaceCompositeInterface.getYP() >= ownerLayer.getY2() or collidableInterfaceCompositeInterface.getXP() >= ownerLayer.getX2():
                return false
            else:
                return true
        return false

method collide*(this: CollidableRTSBehavior, ownerLayer: CollidableCompositeLayer, collidableInterfaceCompositeInterface: CollidableCompositeLayer) =
        let collisionTypeFactory: CollisionTypeFactory = CollisionTypeFactory.getInstance()
        let collisionType: CollisionType = collidableInterfaceCompositeInterface.getCollidableInferface().getCollisionTypeWith(ownerLayer)
        if (jSame(collisionType, collisionTypeFactory.PICKUP)):
            discard
        elif (jSame(collisionType, collisionTypeFactory.COLLISION)):
            jSuperStatement(procCall(CollidableDestroyableDamageableBehavior(this).collide(ownerLayer, collidableInterfaceCompositeInterface)))
            discard
        else:
            this.collideNone(ownerLayer, collidableInterfaceCompositeInterface)

method collideNone*(this: CollidableRTSBehavior, ownerLayer: CollidableCompositeLayer, collidableInterface: CollidableCompositeLayer) {.base.} =
        discard

when declared(newCollidableRTSBehaviorHook1):
    newCollidableRTSBehaviorHook1 = proc (collidable: bool): CollidableDestroyableDamageableBehavior = newCollidableRTSBehavior(collidable)

