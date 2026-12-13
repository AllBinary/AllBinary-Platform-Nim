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
# package org.allbinary.data.tree.dom

{.warning[UnusedImport]: off.}
import allbinary_java
import java/util/concurrent/Callable as CallableModule
export CallableModule
import org/allbinary/data/tree/dom/Processor as ProcessorModule
export ProcessorModule

# Caches a single stylesheet and recompiles it when the selected processor changes. 
type
    TemplatesCache* = ref object of JObject
        resolver*: URIResolver
        processor*: Processor
        templates*: Templates

proc newTemplatesCache*(resolver: URIResolver): TemplatesCache
proc initTemplatesCache*(this: TemplatesCache, resolver: URIResolver)
method get*(this: TemplatesCache, stylesheet: Callable): Templates {.base, discardable.}

import org/allbinary/data/tree/dom/XslHelper as XslHelperOuterModule
import org/allbinary/data/tree/dom/XslHelper as XslHelperModule
export XslHelperModule


# Java field initializers run after the base initializer
proc initFieldsTemplatesCache(this: TemplatesCache) =
    
    
    
    discard

proc initTemplatesCache*(this: TemplatesCache, resolver: URIResolver) =
        this.initFieldsTemplatesCache()
        this.resolver = resolver

proc newTemplatesCache*(resolver: URIResolver): TemplatesCache =
    result = jnewNamed(TemplatesCache(), "org.allbinary.data.tree.dom.TemplatesCache")
    initTemplatesCache(result, resolver)

method get*(this: TemplatesCache, stylesheet: Callable): Templates {.base, discardable.} =
        let selected: Processor = XslHelper.getInstance().getProcessor()
        if (jIsNil(this.templates)) or this.processor != selected:
            let factory: TransformerFactory = selected.newTransformerFactory()
            factory.setURIResolver(this.resolver)
            this.templates = factory.newTemplates(stylesheet.call())
            this.processor = selected
        return this.templates

