# vagrant-shell-script

## Descrição

Este projeto utiliza o **Vagrant** para provisionar uma máquina virtual Ubuntu 20.04 LTS de forma automatizada e padronizada através de um shell script (`provision.sh`).

O objetivo é praticar a criação e configuração de ambientes virtuais reproduzíveis, automatizando a instalação de pacotes essenciais e a criação de um usuário padrão, garantindo consistência entre diferentes ambientes de desenvolvimento.

---

## Pré-requisitos

Antes de iniciar, certifique-se de ter instalado:

- [Vagrant](https://www.vagrantup.com/downloads) (v2.x ou superior)
- [VirtualBox](https://www.virtualbox.org/wiki/Downloads) (v6.x ou superior)

---

## Passos para Subir a VM

1. **Clone o repositório:**
   ```bash
   git clone https://github.com/seu-usuario/vagrant-shell-script.git
   cd vagrant-shell-script
   ```

2. **Inicie a máquina virtual:**
   ```bash
   vagrant up
   ```
   > O Vagrant irá baixar a box `ubuntu/focal64` (caso ainda não esteja em cache), criar a VM e executar o `provision.sh` automaticamente.

3. **Acesse a VM via SSH:**
   ```bash
   vagrant ssh
   ```

4. **Para desligar a VM:**
   ```bash
   vagrant halt
   ```

5. **Para destruir a VM:**
   ```bash
   vagrant destroy
   ```

---

## Provisionamento

O arquivo `provision.sh` é executado automaticamente pelo Vagrant na primeira vez que a VM sobe (`vagrant up`). Ele realiza as seguintes etapas:

### Pacotes Instalados

| Pacote      | Descrição                                              |
|-------------|--------------------------------------------------------|
| `vim`       | Editor de texto avançado no terminal                   |
| `curl`      | Transferência de dados via URL (HTTP, FTP, etc.)       |
| `telnet`    | Verificação de conectividade em portas específicas     |
| `unzip`     | Descompactação de arquivos `.zip`                      |
| `wget`      | Download de arquivos via linha de comando              |
| `net-tools` | Ferramentas de rede (ifconfig, netstat, etc.)          |
| `htop`      | Monitor interativo de processos do sistema             |
| `nmap`      | Scanner de rede e portas                               |

### Criação de Usuário

O script também cria o usuário `igor` (sem senha definida) com um diretório home padrão e shell bash:

```bash
useradd -m -s /bin/bash igor
```

---

## Verificação

Após subir a VM com `vagrant up` e acessá-la com `vagrant ssh`, você pode verificar:

### Verificar se o usuário foi criado
```bash
id igor
# Saída esperada: uid=1001(igor) gid=1001(igor) groups=1001(igor)
```

```bash
cat /etc/passwd | grep igor
# Saída esperada: igor:x:1001:1001::/home/igor:/bin/bash
```

### Verificar se os pacotes foram instalados
```bash
which vim curl wget unzip htop nmap
```

```bash
dpkg -l | grep -E "vim|curl|telnet|unzip|wget|net-tools|htop|nmap"
```

---

## Estrutura do Projeto

```
vagrant-shell-script/
├── Vagrantfile       # Configuração da máquina virtual
├── provision.sh      # Script de provisionamento
└── README.md         # Documentação do projeto
```

---

## Links

- 🔗 [Repositório no GitHub](https://github.com/seu-usuario/vagrant-shell-script)
- 📦 [Vagrant Boxes — Ubuntu 20.04](https://app.vagrantup.com/ubuntu/boxes/focal64)
- 📖 [Documentação do Vagrant](https://developer.hashicorp.com/vagrant/docs)
