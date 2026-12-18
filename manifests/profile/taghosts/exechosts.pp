# nebula::profile::taghosts::index, w/ additional administrative commands

class nebula::profile::taghosts::exechosts (
  String $puppetserver = 'puppet',
  String $domain = lookup('umich::default_domain'),
) {
  include nebula::profile::taghosts::index

  file {
    default:
      owner => 'root',
      mode  => '0755',
    ;
    '/usr/local/bin/clean-host':
      content => template('nebula/profile/taghosts/clean-host.sh.erb');
    '/usr/local/bin/exechosts':
      content => template('nebula/profile/taghosts/exechosts.sh.erb');
  }
}
