# CHANGELOG

## 1.7.0 (2026-??-??)

* Drop support of Rails 7.1
* Drop support of Rails 7.2
* Drop support of Rails 8.0
* Drop support of Ruby 3.1
* Freeze the version string so that a non-main Ractor can read it

## 1.6.0 (2026-12-10)

* Ship RBS signatures in `sig/`
* Fix `nulls_last` raising on the `oracle_enhanced` adapter (the name Rails actually reports for Oracle)
* Add `nulls_last` support for the `sqlserver` adapter
* Remove dead code
* Implementing `searchable: false` tests
* Improve objects shape
* Fix Rubocop offenses
* Make gem smaller
* Drop support of Rails 6.0
* Drop support of Rails 6.1
* Drop support of Rails 7.0
* Drop support of Ruby 2.7
* Drop support of Ruby 3.0
* Add support for Rails 7.2
* Add support for Rails 8.0
* Add support for Ruby 3.4

This is the last version to support Rails 7.1, 7.2, 8.0 and Ruby 3.1.

## 1.5.0 (2024-04-08)

* Add support for grouped results (merge: [#419](https://github.com/jbox-web/ajax-datatables-rails/pull/419))
* Fix server-side out of order ajax responses (merge: [#418](https://github.com/jbox-web/ajax-datatables-rails/pull/418))
* Add support for postgis adapter (merge: [#417](https://github.com/jbox-web/ajax-datatables-rails/pull/417))
* Add support for trilogy adapter (merge: [#423](https://github.com/jbox-web/ajax-datatables-rails/pull/423))
* Drop support of Rails 5.2
* Add support for Rails 7.1
* Add support for Ruby 3.2
* Add support for Ruby 3.3

This is the last version to support Rails 6.0.x and Ruby 2.7.x.

## 1.4.0 (2022-12-18)

* Improve tests
* Add tests on custom_field feature
* Drop support of Ruby 2.5
* Drop support of Ruby 2.6
* Add support of Ruby 3.1
* Add support of Rails 7.0
* Fix: prevent establishing ActiveRecord connection on startup

## 1.3.1 (2021-02-09)

* Fix rare case error `uninitialized constant AjaxDatatablesRails::ActiveRecord::Base` (merge: [#379](https://github.com/jbox-web/ajax-datatables-rails/pull/379))

## 1.3.0 (2021-01-04)

* Drop support of Rails 5.0.x and 5.1.x
* Drop support of Ruby 2.4
* Add support of Rails 6.1
* Add support of Ruby 3.0
* Switch from Travis to Github Actions
* Improve specs
* Fix lib loading with JRuby (fixes [#371](https://github.com/jbox-web/ajax-datatables-rails/issues/371))
* Raise an error when column's `cond:` setting is unknown
* Make global search and column search work together (merge: [#350](https://github.com/jbox-web/ajax-datatables-rails/pull/350), fixes: [#258](https://github.com/jbox-web/ajax-datatables-rails/issues/258))
* Fix: date_range doesn't support searching by a date greater than today (merge: [#351](https://github.com/jbox-web/ajax-datatables-rails/pull/351))
* Fix: undefined method `fetch' for nil:NilClass (fix: [#307](https://github.com/jbox-web/ajax-datatables-rails/issues/307))
* Add support for json params (merge: [#355](https://github.com/jbox-web/ajax-datatables-rails/pull/355))

* `AjaxDatatablesRails.config` is removed with no replacement. The gem is now configless :)
* `AjaxDatatablesRails.config.db_adapter=` is removed and is configured per datatable class now. It defaults to Rails DB adapter. (fixes [#364](https://github.com/jbox-web/ajax-datatables-rails/issues/364))
* `AjaxDatatablesRails.config.nulls_last=` is removed and is configured per datatable class now (or by column). It defaults to false.

To mitigate this 3 changes see the [migration doc](/doc/migrate.md).

## 1.2.0 (2020-04-19)

* Drop support of Rails 4.x
* Drop support of Ruby 2.3
* Use [zeitwerk](https://github.com/fxn/zeitwerk) to load gem files
* Add binstubs to ease development

This is the last version to support Rails 5.0.x, Rails 5.1.x and Ruby 2.4.x.

## 1.1.0 (2019-12-12)

* Add rudimentary support for Microsoft SQL Server
* Fixes errors when options[param] is nil [PR 315](https://github.com/jbox-web/ajax-datatables-rails/pull/315) (thanks @allard)
* Improve query performance when nulls_last option is enabled [PR 317](https://github.com/jbox-web/ajax-datatables-rails/pull/317) (thanks @natebird)
* Add :string_in cond [PR 323](https://github.com/jbox-web/ajax-datatables-rails/pull/323) (thanks @donnguyen)
* Rename `sanitize` private method [PR 326](https://github.com/jbox-web/ajax-datatables-rails/pull/326) (thanks @epipheus)
* Update documentation
* Test with latest Rails (6.x) and Ruby versions (2.6)

This is the last version to support Rails 4.x and Ruby 2.3.x.

## 1.0.0 (2018-08-28)

* Breaking change: Remove dependency on view_context [Issue #288](https://github.com/jbox-web/ajax-datatables-rails/issues/288)
* Breaking change: Replace `config.orm = :active_record` by a class : `AjaxDatatablesRails::ActiveRecord` [Fix #228](https://github.com/jbox-web/ajax-datatables-rails/issues/228)

To mitigate this 2 changes see the [migration doc](/doc/migrate.md).

## 0.4.3 (2018-06-05)

* Add: Add `:string_eq` condition on columns filter [Issue #291](https://github.com/jbox-web/ajax-datatables-rails/issues/291)

**Note :** This is the last version to support Rails 4.0.x and Rails 4.1.x

## 0.4.2 (2018-05-15)

* Fix: Integer out of range [PR #289](https://github.com/jbox-web/ajax-datatables-rails/pull/289) from [PR #284](https://github.com/jbox-web/ajax-datatables-rails/pull/284)

## 0.4.1 (2018-05-06)

* Fix: Restore behavior of #filter method [Comment](https://github.com/jbox-web/ajax-datatables-rails/commit/07795fd26849ff1b3b567f4ce967f722907a45be#comments)
* Fix: Fix erroneous offset/start behavior [PR #264](https://github.com/jbox-web/ajax-datatables-rails/pull/264)
* Fix: "orderable" option has no effect [Issue #245](https://github.com/jbox-web/ajax-datatables-rails/issues/245)
* Fix: Fix undefined method #and [PR #235](https://github.com/jbox-web/ajax-datatables-rails/pull/235)
* Add: Add "order nulls last" option [PR #79](https://github.com/jbox-web/ajax-datatables-rails/pull/279)
* Change: Rename `additional_datas` method as `additional_data` [PR #251](https://github.com/jbox-web/ajax-datatables-rails/pull/251)
* Change: Added timezone support for daterange [PR #261](https://github.com/jbox-web/ajax-datatables-rails/pull/261)
* Change: Add # frozen_string_literal: true pragma
* Various improvements in internal API

## 0.4.0 (2017-05-21)

**Warning:** this version is a **major break** from v0.3. The core has been rewriten to remove dependency on Kaminari (or WillPaginate).

It also brings a new (more natural) way of defining columns, based on hash definitions (and not arrays) and add some filtering options for column search. Take a look at the [README](https://github.com/jbox-web/ajax-datatables-rails#customize-the-generated-datatables-class) for more infos.

## 0.3.1 (2015-07-13)
* Adds `:oracle` as supported `db_adapter`. Thanks to [lutechspa](https://github.com/lutechspa) for this contribution.

## 0.3.0 (2015-01-30)
* Changes to the `sortable_columns` and `searchable_columns` syntax as it
  required us to do unnecessary guessing. New syntax is `ModelName.column_name`
  or `Namespace::ModelName.column_name`. Old syntax of `table_name.column_name`
  is still available to use, but prints a deprecation warning. Thanks to
  [M. Saiqul Haq](https://github.com/saiqulhaq) for pointing this.
* Adds support to discover from received params if a column should be really
  considered for sorting purposes. Thanks to [Zachariah Clay](https://github.com/mebezac)
  for this contribution.
* Moves paginator settings to configuration initializer.

## 0.2.1 (2014-11-26)
* Fix count method to work with select statements under Rails 4.1. Thanks to
[Jason Mitchell](https://github.com/mitchej123) for the contribution.
* Edits to `README` documentation about the `options` hash. Thanks to
[Jonathan E Hogue](https://github.com/hoguej) for pointing out that previous
documentation was confusing and didn't address its usage properly.
* Edits to `README` documentation on complex model queries inside the
`get_raw_records` method. A round of applause to [Zoltan Paulovics](https://github.com/zpaulovics)
for contributing this awesome piece of documentation. :smile:
* Adds typecast step to `search_condition` method, so now we support having
non-text columns inside the `searchable_columns` array.
* Adds support for multi-column sorting and multi-term search. Thanks to
[Zoltan Paulovics](https://github.com/zpaulovics) for contributing this feature.
* Adds optional config initializer, so we can have a base to typecast non
text-based columns and perform searches depending on the use of `:mysql2`,
`:sqlite3` or `:pg`. Thanks to [M. Saiqul Haq](https://github.com/saiqulhaq)
for contributing this feature.

## 0.2.0 (2014-06-19)
* This version works with jQuery dataTables ver. 1.10 and it's new API syntax.
* Added `legacy` branch to repo. If your project is working with jQuery
  dataTables ver. 1.9, this is the branch you need to pull, or use the last
  `0.1.x` version of this gem.

## 0.1.2 (2014-06-18)
* Fixes `where` clause being built even when search term is an empty string.
  Thanks to [e-fisher](https://github.com/e-fisher) for spotting and fixing this.

## 0.1.1 (2014-06-13)
* Fixes problem on `searchable_columns` where the corresponding model is
a composite model name, e.g. `UserData`, `BillingAddress`.
Thanks to [iruca3](https://github.com/iruca3) for the fix.

## 0.1.0 (2014-05-21)
* A fresh start. Sets base class name to: `AjaxDatatablesRails::Base`.
* Extracts pagination functions to mixable modules.
  * A user would have the option to stick to the base
    `AjaxDatatablesRails::Extensions::SimplePaginator` or replace it with
    `AjaxDatatablesRails::Extensions::Kaminari` or
    `AjaxDatatablesRails::Extensions::WillPaginate`, depending on what he/she
    is using to handle record pagination.
* Removes dependency to pass in a model name to the generator. This way,
  the developer has more flexibility to implement whatever datatable feature is
  required.
* Datatable constructor accepts an optional `options` hash to provide
  more flexibility.
  See [README](https://github.com/antillas21/ajax-datatables-rails/blob/master/README.mds#options)
  for examples.
* Sets generator inside the `Rails` namespace. To generate an
  `AjaxDatatablesRails` child class, just execute the
  generator like this: `$ rails generate datatable NAME`.

## 0.0.1 (2012-09-10)

First release!
