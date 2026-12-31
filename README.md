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

Installation
------------

From git, without contacting Ansible Galaxy. Add this to your `requirements.yml` and run `ansible-galaxy role install -r requirements.yml`:

```yml
- name: andrewrothstein.couchdb
  src: https://github.com/andrewrothstein/ansible-couchdb.git
  scm: git
  version: <commit sha>
```

Use the commit of the [release](https://github.com/andrewrothstein/ansible-couchdb/tags) you want. A tag name also works, but a tag can be moved and a commit cannot.

From Ansible Galaxy:

```sh
ansible-galaxy role install andrewrothstein.couchdb
```

Either way, the roles this one depends on are installed from git at the commits pinned in [meta/requirements.yml](meta/requirements.yml).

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
