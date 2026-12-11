# Copyright (c) 2020 The Regents of the University of Michigan.
# All Rights Reserved. Licensed according to the terms of the Revised
# BSD License. See LICENSE.txt for details.

class nebula::profile::kubernetes::destination_port::traefik_http {
  $cluster_name = lookup('nebula::profile::kubernetes::cluster')

  @@concat_fragment { "haproxy kubernetes traefik http ${::networking['hostname']}":
    target  => '/etc/haproxy/services.d/traefik_http.cfg',
    order   => '02',
    content => "  server ${::networking['hostname']} ${::networking['ip']}:30123 check send-proxy\n",
    tag     => "${cluster_name}_haproxy_kubernetes_traefik_http",
  }
}
