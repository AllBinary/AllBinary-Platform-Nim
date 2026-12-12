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
# package org.allbinary.business.advertisement.area

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/control/contraints/display/browser/DisplayInBrowserContraintsInterface as DisplayInBrowserContraintsInterfaceModule
export DisplayInBrowserContraintsInterfaceModule
import org/allbinary/logic/control/contraints/size/TwoDimensionalConstraintInterface as TwoDimensionalConstraintInterfaceModule
export TwoDimensionalConstraintInterfaceModule
import org/w3c/dom/Document as DocumentModule
export DocumentModule
import org/allbinary/business/advertisement/area/AdvertisementAreaConstraintsInterface as AdvertisementAreaConstraintsInterfaceModule
export AdvertisementAreaConstraintsInterfaceModule

type
    AdvertisementAreaConstraints* = ref object of AdvertisementAreaConstraintsInterface
        displayInBrowserContraintsInterface*: DisplayInBrowserContraintsInterface
        twoDimensionConstraintsInterface*: TwoDimensionalConstraintInterface

proc newAdvertisementAreaConstraints*(document: Document): AdvertisementAreaConstraints
proc initAdvertisementAreaConstraints*(this: AdvertisementAreaConstraints, document: Document)
method setDisplayInBrowserContraints*(this: AdvertisementAreaConstraints, displayInBrowserContraintsInterface: DisplayInBrowserContraintsInterface) {.base.}
method getTwoDimensionContraints*(this: AdvertisementAreaConstraints, twoDimensionConstraintsInterface: TwoDimensionalConstraintInterface) {.base.}
method getDisplayInBrowserContraints*(this: AdvertisementAreaConstraints): DisplayInBrowserContraintsInterface {.discardable.}
method getTwoDimensionContraints*(this: AdvertisementAreaConstraints): TwoDimensionalConstraintInterface {.discardable.}

import org/allbinary/data/tree/dom/DomSearchHelper as DomSearchHelperModule
export DomSearchHelperModule
import org/allbinary/logic/control/contraints/display/browser/DisplayInBrowserContraints as DisplayInBrowserContraintsModule
export DisplayInBrowserContraintsModule
import org/allbinary/logic/control/contraints/size/TwoDimensionalConstraint as TwoDimensionalConstraintModule
export TwoDimensionalConstraintModule
import org/w3c/dom/Node as NodeModule
export NodeModule
import org/allbinary/business/advertisement/area/AdvertisementAreaData as AdvertisementAreaDataModule
export AdvertisementAreaDataModule


# Java field initializers run after the base initializer
proc initFieldsAdvertisementAreaConstraints(this: AdvertisementAreaConstraints) =
    
    
    discard

proc initAdvertisementAreaConstraints*(this: AdvertisementAreaConstraints, document: Document) =
        this.initFieldsAdvertisementAreaConstraints()
        var node: Node = DomSearchHelper.getNode(AdvertisementAreaData.getInstance().NAME, document.getChildNodes())
        this.displayInBrowserContraintsInterface = newDisplayInBrowserContraints(node)
        this.twoDimensionConstraintsInterface = newTwoDimensionalConstraint(node)

proc newAdvertisementAreaConstraints*(document: Document): AdvertisementAreaConstraints =
    result = jnewNamed(AdvertisementAreaConstraints(), "org.allbinary.business.advertisement.area.AdvertisementAreaConstraints")
    initAdvertisementAreaConstraints(result, document)

method setDisplayInBrowserContraints*(this: AdvertisementAreaConstraints, displayInBrowserContraintsInterface: DisplayInBrowserContraintsInterface) {.base.} =
        this.displayInBrowserContraintsInterface = displayInBrowserContraintsInterface

method getTwoDimensionContraints*(this: AdvertisementAreaConstraints, twoDimensionConstraintsInterface: TwoDimensionalConstraintInterface) {.base.} =
        this.twoDimensionConstraintsInterface = twoDimensionConstraintsInterface

method getDisplayInBrowserContraints*(this: AdvertisementAreaConstraints): DisplayInBrowserContraintsInterface {.discardable.} =
        return this.displayInBrowserContraintsInterface

method getTwoDimensionContraints*(this: AdvertisementAreaConstraints): TwoDimensionalConstraintInterface {.discardable.} =
        return this.twoDimensionConstraintsInterface

