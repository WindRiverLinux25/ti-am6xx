require ${@bb.utils.contains('MACHINE', 'ti-am62ax', 'linux-yocto-ti-am6xx.inc', '', d)}

KBRANCH:ti-am6xx = "v6.12/standard/preempt-rt/ti-soc"

