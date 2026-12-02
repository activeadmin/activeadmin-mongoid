# Changelog

## 3.1.0

* Supports Mongoid 9 and Rails 8.1 (Rails 8.1 needs Mongoid 9). The `mongoid` dependency is now
  >= 7.5, < 10.
* Requires ransack-mongoid 1.1, which adds Mongoid 9 support.

## 3.0.0

Supports ActiveAdmin 3 with Ransack 4, on Ruby 3.1+, Rails 7.0 to 8.0, and Mongoid 8 (or Mongoid 7.5
on Rails 7.0). Use 2.x with ActiveAdmin 2.

### Breaking changes

* Requires ActiveAdmin 3.x, and Ransack 4 through
  [ransack-mongoid](https://github.com/riverock/ransack-mongoid) 1.x, which is now a dependency.
  Remove any `ransack-mongoid` line from your Gemfile.
* Requires Mongoid 7.5 or later.
* ActiveAdmin 3 itself drops the old MetaSearch filter names (`_equals`, `_greater_than`,
  `_less_than`, `_contains`, ...; use `_eq`, `_gt`, `_lt`, `_cont`), and its date range filters
  use `_gteq` / `_lteq`, so a date-time "to" date ends at the start of that day.

### Fixes

* `update_resource` saves the way ActiveAdmin 2 did. ActiveAdmin 3 wraps the save in an
  ActiveRecord transaction and raises `ActiveRecord::Rollback`, which don't exist without
  ActiveRecord.
* Index columns no longer ask associations for counter caches, which Mongoid doesn't have.
* The gem lists its files without git, so it also loads when vendored without a `.git` directory.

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
