# Copyright (c) 2020 The Regents of the University of Michigan.
# All Rights Reserved. Licensed according to the terms of the Revised
# BSD License. See LICENSE.txt for details.

class nebula::profile::kubernetes::destination_port::traefik_https_alt {
  $cluster_name = lookup('nebula::profile::kubernetes::cluster')

  @@concat_fragment { "haproxy kubernetes traefik https alt ${::networking['hostname']}":
    target  => '/etc/haproxy/services.d/traefik_https_alt.cfg',
    order   => '02',
    content => "  server ${::networking['hostname']} ${::networking['ip']}:30125 check\n",
    tag     => "${cluster_name}_haproxy_kubernetes_traefik_https_alt",
  }
}
