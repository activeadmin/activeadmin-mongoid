# Changelog

## 2.0.0

Supports Ruby 3.1+, Rails 6.1 and 7.0, Mongoid 7 and 8, and ActiveAdmin 2.x. Use 1.0.0 for older
versions.

### Breaking changes

* Requires Ruby 3.1 or later, Mongoid 7.0 or later, and ActiveAdmin 2.x.
* `build_new_resource` no longer passes `resource_params` to the build method. ActiveAdmin assigns
  them right after building, so they were being assigned twice.

### Fixes

* Rails 7.0: the resource controller patch is applied in `to_prepare`, since Rails 7 doesn't autoload
  during initialization.
* ActiveAdmin 2.14: CSV export no longer goes through `in_paginated_batches`, which needs
  ActiveRecord. Like it, the export skips the query cache.
* Ruby 3: CSV options are passed as keyword arguments.
* Select filters search the key the document stores, so filters on `belongs_to` and
  `has_and_belongs_to_many` associations work.
* `has_many` and `has_one` associations are no longer default filters, since their keys are in the
  related documents. Declaring one explicitly raises an error that says so.
* The index page's "Displaying X - Y" counts the current page in the database instead of loading
  documents (and no longer counts the whole collection).
* `primary_key` works for subclasses of a document.
* Declares the `csv` dependency, which Ruby 3.4 no longer installs by default.
