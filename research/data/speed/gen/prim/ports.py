"""ports.py -- the PS7_PS7 port lists (gen_sim.py's PS_OUT / PS_IN, the same order): stimulus channel k = PS_OUT[k]."""
PS_OUT = ['FCLKCLK0', 'FCLKCLK1', 'FCLKCLK2', 'FCLKCLK3'] + ['MAXIGP0ARADDR%d' % i for i in range(32)] + \
    ['MAXIGP0ARESETN'] + ['MAXIGP0ARID%d' % i for i in range(12)] + ['MAXIGP0ARVALID'] + \
    ['MAXIGP0AWADDR%d' % i for i in range(32)] + ['MAXIGP0AWID%d' % i for i in range(12)] + \
    ['MAXIGP0AWVALID', 'MAXIGP0BREADY', 'MAXIGP0RREADY'] + ['MAXIGP0WDATA%d' % i for i in range(32)] + \
    ['MAXIGP0WSTRB%d' % i for i in range(4)] + ['MAXIGP0WVALID']
PS_IN = ['MAXIGP0ACLK', 'MAXIGP0ARREADY', 'MAXIGP0AWREADY'] + ['MAXIGP0BID%d' % i for i in range(12)] + \
    ['MAXIGP0BVALID'] + ['MAXIGP0RDATA%d' % i for i in range(32)] + ['MAXIGP0RID%d' % i for i in range(12)] + \
    ['MAXIGP0RVALID', 'MAXIGP0WREADY']
