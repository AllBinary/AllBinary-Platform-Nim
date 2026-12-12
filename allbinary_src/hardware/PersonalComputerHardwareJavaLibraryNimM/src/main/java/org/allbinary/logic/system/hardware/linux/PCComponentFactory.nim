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
# package org.allbinary.logic.system.hardware.linux

{.warning[UnusedImport]: off.}
import allbinary_java
import org/allbinary/logic/communication/log/LogUtil as LogUtilModule
export LogUtilModule
import org/allbinary/logic/system/hardware/components/ComponentFactory as ComponentFactoryModule
export ComponentFactoryModule
import org/allbinary/logic/system/hardware/components/interfaces/HardwareComponentInterface as HardwareComponentInterfaceModule
export HardwareComponentInterfaceModule

type
    PCComponentFactory* = ref object of JObject
        logUtil*: LogUtil
        componentFactory*: ComponentFactory

proc newPCComponentFactory*(): PCComponentFactory
proc initPCComponentFactory*(this: PCComponentFactory)
proc getInstance*(t: typedesc[PCComponentFactory]): PCComponentFactory {.discardable.}
method getInstance*(this: PCComponentFactory, component: string, componentData: string): HardwareComponentInterface {.base, discardable.}
method getComponentType*(this: PCComponentFactory, component: string): string {.base, discardable.}

import org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory as LogConfigTypeFactoryModule
export LogConfigTypeFactoryModule
import org/allbinary/logic/communication/log/config/type/LogConfigTypes as LogConfigTypesModule
export LogConfigTypesModule
import org/allbinary/logic/system/hardware/components/linux/Bridge as BridgeModule
export BridgeModule
import org/allbinary/logic/system/hardware/components/linux/Ethernet as EthernetModule
export EthernetModule
import org/allbinary/logic/system/hardware/components/linux/HardDriveController as HardDriveControllerModule
export HardDriveControllerModule
import org/allbinary/logic/system/hardware/components/linux/Media as MediaModule
export MediaModule
import org/allbinary/logic/system/hardware/components/linux/PCI as PCIModule
export PCIModule
import org/allbinary/logic/system/hardware/components/linux/Unknown as UnknownModule
export UnknownModule
import org/allbinary/logic/system/hardware/components/linux/Usb as UsbModule
export UsbModule
import org/allbinary/logic/system/hardware/components/linux/Video as VideoModule
export VideoModule
import org/allbinary/string/CommonStrings as CommonStringsModule
export CommonStringsModule

var PCComponentFactory_instanceValue: PCComponentFactory
var PCComponentFactory_instanceSet = false
var PCComponentFactory_instanceFailed = false
proc instance*(t: typedesc[PCComponentFactory]): PCComponentFactory =
    if not PCComponentFactory_instanceSet:
        PCComponentFactory_instanceSet = true
        try:
            PCComponentFactory_instanceValue = newPCComponentFactory()
        except JException:
            PCComponentFactory_instanceFailed = true
            raise
    elif PCComponentFactory_instanceFailed:
        raise newJException("NoClassDefFoundError", "Could not initialize class PCComponentFactory")
    PCComponentFactory_instanceValue


# Java field initializers run after the base initializer
proc initFieldsPCComponentFactory(this: PCComponentFactory) =
    this.logUtil = LogUtil.getInstance()
    this.componentFactory = ComponentFactory.getInstance()
    discard

proc getInstance*(t: typedesc[PCComponentFactory]): PCComponentFactory {.discardable.} =
        return PCComponentFactory.instance

proc initPCComponentFactory*(this: PCComponentFactory) =
        this.initFieldsPCComponentFactory()
        discard

proc newPCComponentFactory*(): PCComponentFactory =
    result = jnewNamed(PCComponentFactory(), "org.allbinary.logic.system.hardware.linux.PCComponentFactory")
    initPCComponentFactory(result)

method getInstance*(this: PCComponentFactory, component: string, componentData: string): HardwareComponentInterface {.base, discardable.} =
        try:
            if (not jIsNil(component)):
                if jCompareTo(component, this.componentFactory.ETHERNET.toString()) == 0:
                    return HardwareComponentInterface(JObject(newEthernet(componentData)))
                elif jCompareTo(component, this.componentFactory.BRIDGE.toString()) == 0:
                    return HardwareComponentInterface(JObject(newBridge(componentData)))
                elif jCompareTo(component, this.componentFactory.IDE.toString()) == 0:
                    return HardwareComponentInterface(JObject(newHardDriveController(componentData)))
                elif jCompareTo(component, this.componentFactory.MULTIMEDIA.toString()) == 0:
                    return HardwareComponentInterface(JObject(newMedia(componentData)))
                elif jCompareTo(component, this.componentFactory.SCSI.toString()) == 0:
                    return HardwareComponentInterface(JObject(newHardDriveController(componentData)))
                elif jCompareTo(component, this.componentFactory.USB.toString()) == 0:
                    return HardwareComponentInterface(JObject(newUsb(componentData)))
                elif jCompareTo(component, this.componentFactory.VGA.toString()) == 0:
                    return HardwareComponentInterface(JObject(newVideo(componentData)))
                elif jCompareTo(component, this.componentFactory.PCI.toString()) == 0:
                    return HardwareComponentInterface(JObject(newPCI(componentData)))
            return HardwareComponentInterface(JObject(newUnknown(componentData)))
        except CatchableError as jcaught:
            let e = jToException(jcaught)
            let commonStrings: CommonStrings = CommonStrings.getInstance()
            if LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().FACTORYERROR):
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e)
            return newUnknown(commonStrings.EXCEPTION)

method getComponentType*(this: PCComponentFactory, component: string): string {.base, discardable.} =
        if jIndexOf(component, this.componentFactory.ETHERNET.toString()) >= 0:
            return this.componentFactory.ETHERNET.toString()
        elif jIndexOf(component, this.componentFactory.BRIDGE.toString()) >= 0:
            return this.componentFactory.BRIDGE.toString()
        elif jIndexOf(component, this.componentFactory.IDE.toString()) >= 0:
            return this.componentFactory.IDE.toString()
        elif jIndexOf(component, this.componentFactory.MULTIMEDIA.toString()) >= 0:
            return this.componentFactory.MULTIMEDIA.toString()
        elif jIndexOf(component, this.componentFactory.SCSI.toString()) >= 0:
            return this.componentFactory.SCSI.toString()
        elif jIndexOf(component, this.componentFactory.USB.toString()) >= 0:
            return this.componentFactory.USB.toString()
        elif jIndexOf(component, this.componentFactory.VGA.toString()) >= 0:
            return this.componentFactory.VGA.toString()
        elif jCompareTo(component, this.componentFactory.PCI.toString()) == 0:
            return this.componentFactory.PCI.toString()
        return this.componentFactory.UNKNOWN.toString()

when defined(jStaticCheck):
    proc jStaticCheckPCComponentFactory() {.used.} =
        discard PCComponentFactory.getInstance()
        discard PCComponentFactory.instance


when defined(jClinits):
    proc jclinitPCComponentFactory*() =
        discard PCComponentFactory.instance


