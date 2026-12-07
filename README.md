andrewrothstein.couchdb
===========================
![Build Status](https://github.com/andrewrothstein/ansible-couchdb/actions/workflows/build.yml/badge.svg)

Builds from source and installs [Apache CouchDB](https://couchdb.apache.org/).

The release is installed to `/usr/local/apache-couchdb-<version>` and linked at
`/usr/local/couchdb`. The role does not create a service or an admin account;
CouchDB 3 will not start until an `[admins]` entry exists in `etc/local.d/`.

CouchDB 3.5 needs Erlang/OTP 27 or newer, which the role takes from the
distribution's own packages. That limits it to Alpine, Arch Linux, Debian
trixie, Kali and Ubuntu resolute. The default `couchdb_configure_opts` build
with the bundled QuickJS engine, which exists from CouchDB 3.4 onwards; to
build an older `couchdb_ver` you must supply your own options, SpiderMonkey
and a matching Erlang.

Requirements
------------

See [meta/main.yml](meta/main.yml)

Role Variables
--------------

See [defaults/main.yml](defaults/main.yml)

Dependencies
------------

See [meta/main.yml](meta/main.yml)

Example Playbook
----------------

```yml
- hosts: servers
  roles:
    - andrewrothstein.couchdb
```

License
-------

MIT

Author Information
------------------

Andrew Rothstein <andrew.rothstein@gmail.com>
