# SwiftSDAIap242ed4

[![](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Ftsun7170%2FSwiftSDAIap242ed4%2Fbadge%3Ftype%3Dswift-versions)](https://swiftpackageindex.com/tsun7170/SwiftSDAIap242ed4)
[![](https://img.shields.io/endpoint?url=https%3A%2F%2Fswiftpackageindex.com%2Fapi%2Fpackages%2Ftsun7170%2FSwiftSDAIap242ed4%2Fbadge%3Ftype%3Dplatforms)](https://swiftpackageindex.com/tsun7170/SwiftSDAIap242ed4)

exp2swift translated STEP AP242ed4 schema.

by Tsutomu Yoshida, Minokamo Japan.

This is a full translation of ISO 10303-242:2025 schema (AP242 4th edition) into the Swift programing language.
To use this package, SwiftSDAIcore runtime environment package is required.

Some sample programs are provided in separate repositories (see below).

AP242 translation is performed using the updated EXPRESS AP242 schema definition provided in this package (ap242ed4_mim_lf_TY.exp) which is a modified schema from the official schema definition. The modification includes various apparent EXPRESS error corrections and a performance improvement proposal (using_items).

The modification also includes added missing function definitions from:
* ISO 10303-41
* ISO 10303-42
* ISO 10303-45
* ISO 10303-50


**Reference**  
- [original schema definition file](https://www.mbx-if.org/home/mbx/resources/express-schemas/ "MBx Interoperability Forum")
- [ISO 10303-242:2025](https://www.iso.org/standard/84300.html)

## swift STEP code suite
* [SwiftSDAIcore](https://github.com/tsun7170/SwiftSDAIcore) Swift SDAI runtime environment

* **[SwiftSDAIap242ed4](https://github.com/tsun7170/SwiftSDAIap242ed4) Swift translated AP242 schema definition (ed4)**

* *[SwiftSDAIap242](https://github.com/tsun7170/SwiftSDAIap242 "HISTORICAL ISO 10303-242:2020") Swift translated AP242 schema definition (ed2) **HISTORICAL** *

* [SwiftAP242PDMkit](https://github.com/tsun7170/SwiftAP242PDMkit) Swift implementation of PDM schema usage guide

* [simpleP21ReadSample](https://github.com/tsun7170/simpleP21ReadSample) Single P21 file reading and validation sample code

* [multipleP21ReadsSample](https://github.com/tsun7170/multipleP21ReadsSample) Tree of P21 files reading and validation sample code

* [STEPswiftcode/exp2swift](https://github.com/tsun7170/STEPswiftcode) EXPRESS to Swift translator


## Development environment
* Xcode version 26.4
* macOS Tahoe 26.3.1(a)


## EXPRESS-to-Swift Mapping Example

`exp2swift` translates ISO 10303-242:2025 EXPRESS definitions into strongly typed Swift declarations scoped under `AP242_MANAGED_MODEL_BASED_3D_ENGINEERING_MIM_LF` and backed by `SwiftSDAIcore`.

Because EXPRESS supports multiple inheritance and complex entity instantiation, each `ENTITY` is generated as a `final class` (`e<ENTITY_NAME>`) paired with a `PartialEntity` for value-comparison semantics, explicit supertype delegation (`super_e*`), typed subtype casting (`sub_e*`), persistent references (`PRef`), and `SDAIDictionarySchema` metadata.

### EXPRESS Source (`ap242ed4_mim_lf_TY.exp`)

```express
ENTITY product;
    id                  : identifier;
    name                : label;
    description         : OPTIONAL text;
    frame_of_reference  : SET [1 : ?] OF product_context;
END_ENTITY;

ENTITY product_context
  SUBTYPE OF ( application_context_element );
    discipline_type  : label;
END_ENTITY;
```

### Generated Swift Usage

```swift
import SwiftSDAIcore
import SwiftSDAIap242ed4

typealias AP242 = AP242_MANAGED_MODEL_BASED_3D_ENGINEERING_MIM_LF

func inspectProduct(_ product: AP242.ePRODUCT) {
    // Access strongly typed EXPLICIT attributes (tIDENTIFIER, tLABEL, tTEXT?)
    print("Product [\(product.ID)] \(product.NAME)")
    if let description = product.DESCRIPTION {
        print("Description:", description)
    }

    // Traverse SET [1:?] OF product_context via persistent references (PRef)
    for contextRef in product.FRAME_OF_REFERENCE {
        if let context = contextRef.eval {
            // Access both direct attributes (DISCIPLINE_TYPE) and inherited
            // supertype attributes (NAME via super_eAPPLICATION_CONTEXT_ELEMENT)
            print("Context:", context.NAME, "Discipline:", context.DISCIPLINE_TYPE)

            // Safely downcast along the EXPRESS subtype hierarchy
            if let mechanical = context.sub_eMECHANICAL_CONTEXT {
                print("Mechanical context:", mechanical)
            }
        }
    }
}
```
