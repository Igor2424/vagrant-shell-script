# -*- mode: ruby -*-
# vi: set ft=ruby :

Vagrant.configure("2") do |config|

  # Box oficial Ubuntu 20.04 LTS
  config.vm.box = "ubuntu/focal64"

  # Nome da máquina virtual
  config.vm.define "vagrant-igor"

  # Configurações do provider VirtualBox
  config.vm.provider "virtualbox" do |vb|
    vb.name   = "vagrant-igor"
    vb.memory = "1024"
    vb.cpus   = 1
  end

  # Provisionamento via shell script externo
  config.vm.provision "shell", path: "provision.sh"

end
