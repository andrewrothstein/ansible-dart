andrewrothstein.dart
====================

Installs the [Dart SDK](https://dart.dev/).

Installation
------------

From git, without contacting Ansible Galaxy. Add this to your `requirements.yml` and run `ansible-galaxy role install -r requirements.yml`:

```yml
- name: andrewrothstein.dart
  src: https://github.com/andrewrothstein/ansible-dart.git
  scm: git
  version: <commit sha>
```

Use the commit of the [release](https://github.com/andrewrothstein/ansible-dart/tags) you want. A tag name also works, but a tag can be moved and a commit cannot.

From Ansible Galaxy:

```sh
ansible-galaxy role install andrewrothstein.dart
```

Either way, the roles this one depends on are installed from git at the commits pinned in [meta/requirements.yml](meta/requirements.yml).

Requirements
------------

See [meta/main.yml]

Role Variables
--------------

See [defaults/main.yml]

License
-------

MIT

Author Information
------------------

Andrew Rothstein andrew.rothstein@gmail.com
