from mininet.topo import Topo

class LegacySdnTopo(Topo):
    def build(self):
        leg_sw = self.addSwitch('s1')
        sdn_sw = self.addSwitch('s2')
        h1 = self.addHost('h1', ip='10.0.0.1/24')
        h2 = self.addHost('h2', ip='10.0.0.2/24')
        h3 = self.addHost('h3', ip='10.0.0.3/24')
        self.addLink(h1, leg_sw)
        self.addLink(leg_sw, sdn_sw)
        self.addLink(sdn_sw, h2)
        self.addLink(sdn_sw, h3)

topos = {'legacy_sdn': LegacySdnTopo}
