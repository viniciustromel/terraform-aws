module "network" {
  source             = "./modules/network"
  project_name       = var.project_name
  environment        = var.environment
  vpc_cidr           = var.vpc_cidr
  public_subnet_cidr = var.public_subnet_cidr
  availability_zone  = var.availability_zone
}

module "security" {
  source           = "./modules/security"
  project_name     = var.project_name
  environment      = var.environment
  vpc_id           = module.network.vpc_id
  allowed_ssh_cidr = var.allowed_ssh_cidr
}

data "aws_ami" "amazon_linux" {
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "web" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = var.instance_type
  subnet_id                   = module.network.public_subnet_id
  vpc_security_group_ids      = [module.security.security_group_id]
  associate_public_ip_address = true

  key_name = "terraform-key"

  user_data = <<-EOF
              #!/bin/bash
              dnf update -y
              dnf install -y nginx
              systemctl enable nginx
              systemctl start nginx

              cat <<HTML > /usr/share/nginx/html/index.html
  <!DOCTYPE html>
<html lang="pt-BR">
<head>
  <meta charset="UTF-8">
  <title>Responda SIM ou NÃO</title>

  <style>
    body {
      font-family: Arial, sans-serif;
      text-align: center;
      margin-top: 100px;
      background-color: #f5f5f5;
    }

    h1 {
      margin-bottom: 40px;
    }

    .btn {
      padding: 15px 30px;
      font-size: 18px;
      margin: 10px;
      cursor: pointer;
      border: none;
      border-radius: 8px;
    }

    #sim {
      background-color: #4CAF50;
      color: white;
    }

    #nao {
      background-color: #f44336;
      color: white;
      position: absolute;
    }

    #mensagem {
      margin-top: 40px;
      font-size: 24px;
      color: #333;
      display: none;
    }
  </style>
</head>

<body>

  <h1>Sim ou não?</h1>

  <button id="sim" class="btn">Sim</button>
  <button id="nao" class="btn">Não</button>

  <div id="mensagem">Sabia que você ia dizer sim</div>

  <script>
    const btnSim = document.getElementById("sim");
    const btnNao = document.getElementById("nao");
    const mensagem = document.getElementById("mensagem");

    // Quando clicar em "Sim"
    btnSim.addEventListener("click", () => {
      mensagem.style.display = "block";
    });

    // Quando passar o mouse no "Não"
    btnNao.addEventListener("mouseover", () => {
      const larguraJanela = window.innerWidth;
      const alturaJanela = window.innerHeight;

      const novaPosX = Math.random() * (larguraJanela - 100);
      const novaPosY = Math.random() * (alturaJanela - 50);

      btnNao.style.left = novaPosX + "px";
      btnNao.style.top = novaPosY + "px";
    });
  </script>

</body>
</html>
              HTML
              EOF

  tags = {
    Name = "${local.name_prefix}-ec2"
  }
}
