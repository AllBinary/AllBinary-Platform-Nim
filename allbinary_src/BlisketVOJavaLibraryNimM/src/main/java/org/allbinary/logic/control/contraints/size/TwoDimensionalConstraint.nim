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
# package org.allbinary.logic.control.contraints.size

{.warning[UnusedImport]: off.}
import allbinary_java
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/logic/control/contraints/size/TwoDimensionalConstraintInterface as TwoDimensionalConstraintInterfaceModule
export TwoDimensionalConstraintInterfaceModule
import org/allbinary/logic/control/contraints/size/SizeConstraintInterface as SizeConstraintInterfaceModule
export SizeConstraintInterfaceModule

type
    TwoDimensionalConstraint* = ref object of TwoDimensionalConstraintInterface
        widthSizeConstraintInterface*: SizeConstraintInterface
        heightSizeConstraintInterface*: SizeConstraintInterface

proc newTwoDimensionalConstraint*(node: Node): TwoDimensionalConstraint
proc initTwoDimensionalConstraint*(this: TwoDimensionalConstraint, node: Node)
method getHeight*(this: TwoDimensionalConstraint): SizeConstraintInterface {.discardable.}
method getWidth*(this: TwoDimensionalConstraint): SizeConstraintInterface {.discardable.}
method setHeight*(this: TwoDimensionalConstraint, heightSizeConstraintInterface: SizeConstraintInterface)
method setWidth*(this: TwoDimensionalConstraint, widthSizeConstraintInterface: SizeConstraintInterface)



# Java field initializers run after the base initializer
proc initFieldsTwoDimensionalConstraint(this: TwoDimensionalConstraint) =
    
    
    discard

proc initTwoDimensionalConstraint*(this: TwoDimensionalConstraint, node: Node) =
        this.initFieldsTwoDimensionalConstraint()
        discard

proc newTwoDimensionalConstraint*(node: Node): TwoDimensionalConstraint =
    result = jnewNamed(TwoDimensionalConstraint(), "org.allbinary.logic.control.contraints.size.TwoDimensionalConstraint")
    initTwoDimensionalConstraint(result, node)

method getHeight*(this: TwoDimensionalConstraint): SizeConstraintInterface {.discardable.} =
        return this.heightSizeConstraintInterface

method getWidth*(this: TwoDimensionalConstraint): SizeConstraintInterface {.discardable.} =
        return this.widthSizeConstraintInterface

method setHeight*(this: TwoDimensionalConstraint, heightSizeConstraintInterface: SizeConstraintInterface) =
        this.heightSizeConstraintInterface = heightSizeConstraintInterface

method setWidth*(this: TwoDimensionalConstraint, widthSizeConstraintInterface: SizeConstraintInterface) =
        this.widthSizeConstraintInterface = widthSizeConstraintInterface

