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

Because EXPRESS supports multiple inheritance and complex entity instantiation, each `ENTITY` is generated as a `final class` (`e<ENTITY_NAME>`) inheriting from `SDAI.EntityReference` and paired with a nested `PartialEntity`. Rather than using Swift class subclassing, generated types model EXPRESS hierarchies and references through:

* **Value-comparison & Part 21 storage:** Nested `PartialEntity` classes backing attribute storage and `SDAI.ExchangeStructure` decoding.
* **Supertype delegation (`super_e*`):** Explicit supertype accessors and forwarded inherited attributes.
* **Subtype downcasting (`sub_e*`):** Safe optional casting across complex entity subtype hierarchies.
* **Persistent & temporary references (`PRef` / `TRef`):** Strongly typed entity reference wrappers resolved via `.eval`.
* **Schema dictionary metadata:** Runtime reflection via `SDAIDictionarySchema.EntityDefinition`.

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

### Generated Swift Declarations (`SwiftSDAIap242ed4`)

```swift
extension AP242_MANAGED_MODEL_BASED_3D_ENGINEERING_MIM_LF {

  /// EXPRESS entity: `product`
  public final class ePRODUCT: SDAI.EntityReference, SDAI.DualModeReference,
    SDAI.SimpleEntityType, @unchecked Sendable {

    // Persistent & temporary reference aliases
    public typealias PRef = SDAI.PersistentEntityReference<ePRODUCT>
    public typealias TRef = SDAI.TemporaryEntityReference<ePRODUCT>

    // Schema dictionary metadata
    public override class var entityDefinition: SDAIDictionarySchema.EntityDefinition {
      return self.schemaDefinition.entityDefinitions["PRODUCT"]!
    }

    // EXPLICIT attributes
    public var ID: tIDENTIFIER { ... }
    public var NAME: tLABEL { ... }
    public var DESCRIPTION: tTEXT? { ... }
    public var FRAME_OF_REFERENCE: SDAI.SET<ePRODUCT_CONTEXT.PRef>/*[1:?]*/ { ... }

    // Nested partial entity holding attribute storage & Part 21 decoding
    public final class PartialEntity: SDAI.PartialEntity, @unchecked Sendable {
      internal var _id: tIDENTIFIER
      internal var _name: tLABEL
      internal var _description: tTEXT?
      internal var _frame_of_reference: SDAI.SET<ePRODUCT_CONTEXT.PRef>/*[1:?]*/
      // ...
    }
  }

  /// EXPRESS entity: `product_context`
  public final class ePRODUCT_CONTEXT: SDAI.EntityReference, SDAI.DualModeReference,
    @unchecked Sendable {

    public typealias PRef = SDAI.PersistentEntityReference<ePRODUCT_CONTEXT>

    // Supertype delegation & inherited attribute forwarding
    public var super_eAPPLICATION_CONTEXT_ELEMENT: eAPPLICATION_CONTEXT_ELEMENT { ... }
    public var NAME: tLABEL {
      get { return self.super_eAPPLICATION_CONTEXT_ELEMENT.NAME }
      set { self.super_eAPPLICATION_CONTEXT_ELEMENT.NAME = newValue }
    }

    // Direct EXPLICIT attribute
    public var DISCIPLINE_TYPE: tLABEL { ... }

    // Typed subtype downcasts
    public var sub_eMECHANICAL_CONTEXT: eMECHANICAL_CONTEXT? {
      return self.complexEntity.entityReference(eMECHANICAL_CONTEXT.self)
    }

    public final class PartialEntity: SDAI.PartialEntity, @unchecked Sendable {
      internal var _discipline_type: tLABEL
      // ...
    }
  }
}
```

### Usage in Swift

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


## AP242 Ed. 4 Schema Patches (`ap242ed4_mim_lf_TY.exp`)

`SwiftSDAIap242ed4` is compiled from `ap242ed4_mim_lf_TY.exp`, a patched version of the official ISO 10303-242:2025 EXPRESS MIM Long Form schema (`ap242ed4_mim_lf.exp`). The modifications fix EXPRESS standard defects, resolve ambiguous generic/subtype references for strict static compilation (`exp2swift`), optimize recursive validation performance, and supply missing Integrated Resource functions.

### Summary of Modifications

| Category | Scope / Target | Description of Patch |
| :--- | :--- | :--- |
| **Subtype Qualification in `WHERE` Rules** | 11 machining & gear feature `WHERE` rules | Qualified `impl_rep.used_representation\SHAPE_REPRESENTATION_WITH_PARAMETERS.items` where the original schema accessed `.items` directly on the generic `representation` supertype. |
| **Loop Variable & Indexing Bug Fixes** | `acyclic_mapped_representation`, `wr1` (geometric item usage), `parse_express_expression`, `parallel_composed_function` | Fixed copy-paste loop index bugs in the ISO schema where inner loops indexed with an outer loop variable (`rms[i]`/`mis[i]` instead of `j`/`k`; `tpl[j]` instead of `l`; `gisu_set[i]` instead of `j`). |
| **Loop Control Variable Collisions** | `parse_express_expression`, `global_rule` (datum system) | Renamed inner `REPEAT` loop variables (`i` → `i_`, `iii` → `iii_`) to avoid shadowing/colliding with enclosing loop variables. |
| **Unused Local Variable Cleanup** | 18 `FUNCTION` and `RULE` declarations | Commented out unused `LOCAL` variable declarations (`i`, `j`, `k`, `kp`, `dim`, `cum2`, `ras`, `lgcl`) to eliminate compiler warnings. |
| **Generic / `SELECT` Type Disambiguation** | `convert_to_maths_value`, `list_of_topology_reversed`, `member_of`, `parse_express_expression`, `substitute_value` | Introduced strongly typed intermediate local variables (`val_list`, `aggr_or_elem`, `v_maths_tuple`, `n`, `u`, `nmb`) before indexing or applying arithmetic operators (`DIV`, `MOD`, `-`, `/`, `**`) to `GENERIC` or `SELECT` (`maths_value`) variables. |
| **Explicit Function Return Paths** | `get_coordinate_values`, `md_valid_content_in_geometric_set_for_external_image`, `member_of` | Added fallback `RETURN(?)` / `RETURN(FALSE)` statements after `END_CASE` blocks and initialized `cum := UNKNOWN` to prevent indeterminate returns. |
| **Recursive Traversal Optimization** | `using_items` | Cached recursive `using_items()` results into `new_check_items` across iterations (`using_next_items`) to prevent exponential re-traversal of shared representation graphs (preserving the original as `using_items_ORIGINAL`). |
| **Missing Integrated Resource Functions** | Appended before `END_SCHEMA` | Added standard EXPRESS functions omitted from the ISO long-form distribution across **ISO 10303-41** (`action`, `approval`, `contract`, `date_time`, `document`, `effectivity`, `experience`, `external_reference`, `group`, `location`, `management_resources`, `person_organization`, `product_definition`, `product_property_definition`, `product_property_representation`, `qualifications`), **ISO 10303-42** (`geometric_model`, `geometry`, `topology`), **ISO 10303-45** (`material_property_definition`), **ISO 10303-46** (`presentation_definition`, `presentation_organization`, `presentation_appearance`), **ISO 10303-50** (`mathematical_functions`), **ISO 10303-52** (`mesh_topology`), **ISO 10303-53** (`product_analysis`, `analysis`), and **ISO 10303-56** (`state_observed`), commenting out any functions referencing entities excluded from AP242 MIM or already declared. |

### Detailed Patch Breakdown
1. **Subtype Group Qualification (`*TY2021/01/24*`)**
   * Qualified `impl_rep.used_representation\SHAPE_REPRESENTATION_WITH_PARAMETERS.items` in `QUERY` expressions for `'removal direction'`, `'module or diametral pitch'` (×2), `'internal or external gear'` (×2), `'gear tooth'`, `'shape profile floor orientation'`, `'hand'`, `'thread side'`, `'pitch or dimension'`, and `'included or extra'`.

2. **ISO Schema Logic & Loop Index Fixes (`*TY2021/02/28*`, `*TY2026/02/27*`)**
   * `acyclic_mapped_representation`: Fixed `rms[i]` → `rms[j]` and changed inner `REPEAT j` / `mis[i]` → `REPEAT k` / `mis[k]`.
   * `geometric_item_specific_usage` rule: Fixed `gisu_set[i]` → `gisu_set[j]` inside `REPEAT j`.
   * `parse_express_expression`: Fixed `tpl[j]` / `tp2[j]` → `tpl[l]` / `tp2[l]` inside `REPEAT l`.
   * Renamed shadowing `REPEAT` counters `i` → `i_` (in `parse_express_expression`) and `iii` → `iii_` (in datum system validation).

3. **Static Typing & Determinacy Guards (`*TY2021/02/18*` – `*TY2026/02/26*`)**
   * `convert_to_maths_value`: Assigned `val` to `val_list : LIST OF GENERIC` prior to indexing `val_list[i]`.
   * `list_of_topology_reversed`: Assigned `topology_reversed(a_list[i])` to `aggr_or_elem : GENERIC` before list concatenation.
   * `member_of`: Assigned `v` (`maths_value`) to `v_maths_tuple : LIST OF maths_value` before indexing `v_maths_tuple[i]`, and initialized `cum : LOGICAL := UNKNOWN`.
   * `parse_express_expression` & `substitute_value`: Extracted tuple elements into typed locals (`n`, `u`) and `maths_value` operands into `nmb` before numeric operations (`DIV`, `MOD`, `-`, `/`, `**`).
   * Added explicit fallback `RETURN(?)` in `get_coordinate_values` and `RETURN(FALSE)` in `md_valid_content_in_geometric_set_for_external_image`.

4. **Performance Optimization (`*TY2025/06/27*`, `*TY2025/11/25*`)**
   * `using_items`: Accumulated visited items from recursive calls (`new_check_items := new_check_items + using_next_items`) so shared representation/founded items are visited once rather than repeatedly.

5. **Integrated Resource Function Backfills (`*TY2021/12/31*`)**
   * Appended **52 active EXPRESS functions** from ISO 10303 Integrated Resources (Parts 41, 42, 45, 50, and 52) that were omitted from the official AP242 MIM Long Form distribution:
     * **ISO 10303-41 — `action_schema` (4 functions)**
       * `acyclic_action_method_relationship`
       * `acyclic_action_relationship`
       * `acyclic_action_resource_relationship`
       * `acyclic_versioned_action_request_relationship`
     * **ISO 10303-41 — `approval_schema` (1 function)**
       * `acyclic_approval_relationship`
     * **ISO 10303-41 — `contract_schema` (1 function)**
       * `acyclic_contract_relationship`
     * **ISO 10303-41 — `date_time_schema` (2 functions)**
       * `acyclic_event_occurrence_relationship`
       * `acyclic_time_interval_relationship`
     * **ISO 10303-41 — `document_schema` (1 function)**
       * `acyclic_document_relationship`
     * **ISO 10303-41 — `effectivity_schema` (1 function)**
       * `acyclic_effectivity_relationship`
     * **ISO 10303-41 — `experience_schema` (1 function)**
       * `acyclic_experience_type_relationship` *(commented out: `acyclic_experience_relationship` — undefined `experience_relationship`)*
     * **ISO 10303-41 — `external_reference_schema` (2 functions)**
       * `acyclic_external_source_relationship`
       * `acyclic_externally_defined_item_relationship`
     * **ISO 10303-41 — `group_schema` (1 function)**
       * `acyclic_group_relationship`
     * **ISO 10303-41 — `location_schema` (1 function)**
       * `acyclic_location_relationship`
     * **ISO 10303-41 — `management_resources_schema` (1 function)**
       * `acyclic_identification_assignment_relationship`
     * **ISO 10303-41 — `person_organization_schema` (4 functions)**
       * `acyclic_organization_relationship`
       * `acyclic_organizational_project_relationship`
       * `acyclic_person_type_definition_relationship`
       * `acyclic_position_in_organization_relationship` *(commented out: `acyclic_organization_type_relationship` — undefined `organization_type_relationship`)*
     * **ISO 10303-41 — `product_definition_schema` (3 functions)**
       * `acyclic_product_definition_formation_relationship`
       * `acyclic_product_relationship`
       * `get_product_definitions`
     * **ISO 10303-41 — `product_property_definition_schema` (2 functions)**
       * `acyclic_characterized_object_relationship`
       * `acyclic_general_property_relationship`
     * **ISO 10303-41 — `product_property_representation_schema` (2 functions)**
       * `relatives_of_product_definitions`
       * `relatives_of_shape_representations`
     * **ISO 10303-41 — `qualifications_schema` (1 function)**
       * `acyclic_qualification_type_relationship` *(commented out: `acyclic_qualification_relationship` — undefined `qualification`)*
     * **ISO 10303-42 — `geometric_model_schema` (1 function)**
       * `build_transformed_set` *(commented out: `acyclic_set_replica` — undefined `geometric_set_replica`)*
     * **ISO 10303-42 — `geometry_schema` (5 functions)**
       * `default_b_spline_curve_weights`
       * `default_b_spline_knot_mult`
       * `default_b_spline_knots`
       * `default_b_spline_surface_weights`
       * `vector_sum`
     * **ISO 10303-42 — `topology_schema` (6 functions)**
       * `edge_curve_pcurves`
       * `list_loop_edges`
       * `list_shell_edges`
       * `list_shell_faces`
       * `list_shell_loops`
       * `vertex_point_pcurves` *(commented out: `get_tri_in_representations`, `valid_tri_ids` — duplicate declarations already in MIM LF)*
     * **ISO 10303-45 — `material_property_definition_schema` (1 function)**
       * `acyclic_property_definition_relationship`
     * **ISO 10303-50 — `mathematical_functions_schema` (23 functions)**
       * `compare_list_and_value`
       * `compare_values`
       * `make_abstracted_expression_function`
       * `make_b_spline_basis`
       * `make_b_spline_function`
       * `make_banded_matrix`
       * `make_basic_sparse_matrix`
       * `make_constant_function`
       * `make_definite_integral_expression`
       * `make_definite_integral_function`
       * `make_environment`
       * `make_expression_denoted_function`
       * `make_finite_function`
       * `make_general_linear_function`
       * `make_integer_interval_from_min`
       * `make_listed_complex_number_data`
       * `make_listed_data`
       * `make_listed_integer_data`
       * `make_listed_real_data`
       * `make_maths_real_variable`
       * `make_mult_expression`
       * `make_partial_derivative_expression`
       * `make_partial_derivative_function`
       * `make_rationalize_function`
       * `make_regular_table_function`
       * `make_reindexed_array_function`
       * `make_repackaging_function`
       * `make_selector_function`
       * `make_series_composed_function`
       * `make_standard_table_function`
       * `make_strict_triangular_matrix` *(commented out: `make_cos_expression`, `make_sin_expression`, `make_unary_minus_expression` — undefined types)*
     * **ISO 10303-52 — `mesh_topology_schema` (1 function)**
       * `shorten_array` *(commented out: `all_mesh_vertices`, `cell_counts` — undefined `vertex_defined_cell`)*
     * **ISO 10303-46, 53, 56 — Reference Headers Only (0 active functions; all commented out due to pruned AP242 MIM types)**
       * `presentation_definition_schema` (`acyclic_symbol_representation_relationship`, `field_in_table`)
       * `presentation_organization_schema` (`acyclic_presentation_representation_relationship`)
       * `presentation_appearance_schema` (`acyclic_occlusion_precedence`)
       * `product_analysis_schema` (`definition_for_temporal_spatial_domain`)
       * `analysis_schema` (`temporal_spatial_domain_for_model`)
       * `state_observed_schema` (`acyclic_hypothesis_state_to_confirmation_state_relationship`)
