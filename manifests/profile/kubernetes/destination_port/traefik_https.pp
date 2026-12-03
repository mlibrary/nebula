# Copyright (c) 2020 The Regents of the University of Michigan.
# All Rights Reserved. Licensed according to the terms of the Revised
# BSD License. See LICENSE.txt for details.

class nebula::profile::kubernetes::destination_port::traefik_https {
  $cluster_name = lookup('nebula::profile::kubernetes::cluster')

  @@concat_fragment { "haproxy kubernetes traefik https ${::networking['hostname']}":
    target  => '/etc/haproxy/services.d/traefik_https.cfg',
    order   => '02',
    content => "  server ${::networking['hostname']} ${::networking['ip']}:30124 check send-proxy\n",
    tag     => "${cluster_name}_haproxy_kubernetes_traefik_https",
  }
}
