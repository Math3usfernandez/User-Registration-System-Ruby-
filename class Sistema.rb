class Sistema
  def initialize
    @usuarios = []
  end

  def menu
    loop do
      exibir_menu
      opcao = gets.chomp.to_i

      case opcao
      when 1 then cadastrar_usuario
      when 2 then listar_usuarios
      when 3
        puts "\nEncerrando sistema..."
        break
      else
        puts "\nOpção inválida."
      end
    end
  end

  private

  def exibir_menu
    puts "\n=== MENU ==="
    puts "1 - Cadastrar usuário"
    puts "2 - Listar usuários"
    puts "3 - Sair"
    print "Escolha: "
  end

  def cadastrar_usuario
    print "Nome: "
    nome = gets.chomp.strip

    idade = capturar_idade

    @usuarios << {
      nome: nome,
      idade: idade
    }

    puts "\nUsuário cadastrado com sucesso!"
  end

  def capturar_idade
    loop do
      print "Idade: "
      idade = gets.chomp.to_i

      return idade if idade > 0

      puts "Digite uma idade válida."
    end
  end

  def listar_usuarios
    puts "\n=== USUÁRIOS ==="

    if @usuarios.empty?
      puts "Nenhum usuário cadastrado."
      return
    end

    @usuarios.each_with_index do |usuario, indice|
      puts "#{indice + 1}. #{usuario[:nome]} - #{usuario[:idade]} anos"
    end
  end
end

Sistema.new.menu