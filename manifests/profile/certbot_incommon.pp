# @param certs domains/certificates with haproxy services
#        example: "quod": { "somejournal.org": ["san-for-journal.org", "*.somejournal.org"] }
# @param simple_certs domains/certificates for standalone hosts
#        example: "somedomain.org": ["san-for-domain.org","*.somedomain.org"]
class nebula::profile::certbot_incommon (
  String $server,
  String $letsencrypt_email,
  Hash[String, Hash[String, Array[String]]] $certs = {},
  Hash[String, Array[String]] $simple_certs = {},
  String $cert_dir = '/var/local/cert_dir',
  String $haproxy_cert_dir = '/var/local/haproxy_cert_dir',
) {
  stdlib::ensure_packages([
    'certbot',
  ])

  file { '/tmp/all_cert_commands_incommon':
    content => template('nebula/profile/certbot_incommon/commands.erb')
  }

  $certs.each |$service, $domains| {
    $domains.each |$main_domain, $alt_domains| {
      concat { "${cert_dir}/${main_domain}.crt":
        group => 'puppet',
      }

      concat { "${cert_dir}/${main_domain}-chain.crt":
        group => 'puppet',
      }

      concat { "${cert_dir}/${main_domain}.key":
        group => 'puppet',
      }

      concat { "${haproxy_cert_dir}/${service}/${main_domain}.pem":
        group => 'puppet',
      }

      concat_fragment { "${main_domain}-chain.crt cert":
        target => "${cert_dir}/${main_domain}-chain.crt",
        source => "/etc/letsencrypt/live/${main_domain}/chain.pem"
      }

      concat_fragment { "${main_domain}.crt cert":
        target => "${cert_dir}/${main_domain}.crt",
        source => "/etc/letsencrypt/live/${main_domain}/fullchain.pem"
      }

      concat_fragment { "${main_domain}.key key":
        target => "${cert_dir}/${main_domain}.key",
        source => "/etc/letsencrypt/live/${main_domain}/privkey.pem"
      }

      concat_fragment { "${main_domain}.pem cert":
        order  => '01',
        target => "${haproxy_cert_dir}/${service}/${main_domain}.pem",
        source => "/etc/letsencrypt/live/${main_domain}/fullchain.pem"
      }

      concat_fragment { "${main_domain}.pem key":
        order  => '02',
        target => "${haproxy_cert_dir}/${service}/${main_domain}.pem",
        source => "/etc/letsencrypt/live/${main_domain}/privkey.pem"
      }
    }
  }

  $simple_certs.each |$domain, $sans| {
    concat { "${cert_dir}/${domain}.crt":
      group => 'puppet',
    }

    concat { "${cert_dir}/${domain}-chain.crt":
      group => 'puppet',
    }

    concat { "${cert_dir}/${domain}.key":
      group => 'puppet',
    }

    concat_fragment { "${cert_dir}/${domain}.crt cert":
      target => "${cert_dir}/${domain}.crt",
      source => "/etc/letsencrypt/live/${domain}/fullchain.pem",
    }

    concat_fragment { "${cert_dir}/${domain}-chain.crt cert":
      target => "${cert_dir}/${domain}-chain.crt",
      source => "/etc/letsencrypt/live/${domain}/chain.pem",
    }

    concat_fragment { "${cert_dir}/${domain}.key key":
      target => "${cert_dir}/${domain}.key",
      source => "/etc/letsencrypt/live/${domain}/privkey.pem",
    }
  }
}
