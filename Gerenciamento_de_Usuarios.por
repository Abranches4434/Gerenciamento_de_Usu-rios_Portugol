programa {

   inclua biblioteca Util --> u


    const inteiro QUANTIDADE_MAXIMA = 10


  funcao vazio AguardarOk(){                     //Função que espera o Ok do usuário para prosseguir o código
      cadeia ok
      faca{
        escreva("\nDigite ok para prosseguir: ")
        leia(ok)
        se(ok != "ok" e ok != "OK" e ok != "Ok")
          escreva("Texto inválido!\n")
      }enquanto(ok != "ok" e ok != "OK" e ok != "Ok")
  }


  funcao vazio ler(cadeia &nome[],cadeia &email[], cadeia &senha[], inteiro &pessoa){   //Leitura dos usuários passando por parâmetro o index para leitura
    escreva("Insira o seu nome: ")                                                      //Aloca os dados nos 3 vetores com base n index
        leia(nome[pessoa])

        escreva("Insira o seu email: ")
        leia(email[pessoa])

        escreva("Insira o seu senha: ")
        leia(senha[pessoa])
  }

  funcao vazio Cadastrar(cadeia &nome[],cadeia &email[], cadeia &senha[], inteiro &qtd_cadastrados){   //Incrementa um novo usuário ao sistema
        ler(nome,email,senha,qtd_cadastrados)
        escreva("\nCadastro feito com sucesso!!")
        qtd_cadastrados++
        AguardarOk()
  }

  funcao vazio Editar(cadeia &nome[],cadeia &email[], cadeia &senha[], inteiro &qtd_cadastrados){  //Edita usuários no sistema com base na senha registrada
    cadeia senha_aux
    logico achou = falso
    inteiro i

    escreva("Insira a senha para editar: ")
    leia(senha_aux)

    para(inteiro i = 0; i < qtd_cadastrados; i++)
        se(senha_aux == senha[i]){
          achou = verdadeiro
          pare
        }
    
    se(achou){
      ler(nome,email,senha,i)
      escreva("Usuário alterado com sucesso!\n")
      AguardarOk()
    }
    senao{
       escreva("Senha não encontrada!!\n")
       AguardarOk()
    }
  }

  funcao vazio Excluir(cadeia &nome[],cadeia &email[], cadeia &senha[], inteiro &qtd_cadastrados){    //Exclui o usuário com base na senha cadastrada
    cadeia senha_aux
    logico achou = falso
    inteiro i

    escreva("Insira a senha para remover: ")
    leia(senha_aux)

    para(inteiro i = 0; i < qtd_cadastrados; i++)
        se(senha_aux == senha[i]){
          achou = verdadeiro
          pare
        }
    
    se(qtd_cadastrados == 1 e achou){
      qtd_cadastrados = 0
      escreva("Usuário removido com sucesso!!\n")
      AguardarOk()
    }

    senao se(achou){
      para(inteiro j = i; j < qtd_cadastrados-1; j++){
        nome[i] = nome[i+1]
        email[i] = email[i+1]
        senha[i] = senha[i+1]

        qtd_cadastrados--
        escreva("Usuário removido com sucesso!!\n")
        AguardarOk()
      }
        
    }
    
    senao
       escreva("Senha não encontrada!!\n")
       AguardarOk()

  }

  funcao vazio Mostrar(cadeia &nome[],cadeia &email[], cadeia &senha[], inteiro &qtd_cadastrados){  //Mostra todos os usuários


    se(qtd_cadastrados == 0)
     escreva("Histórico vazio.\n")
    senao{

      escreva("========================================================\n")

    para(inteiro i = 0; i < qtd_cadastrados; i++){
      escreva("Nome do ", i+1, "º usuário: ", nome[i],"\n")
      escreva("E-mail do ", i+1, "º usuário: ", email[i],"\n")
      escreva("========================================================\n")
    }
  }

  AguardarOk()

  }

  funcao inicio() {
      cadeia nome[10], email[10], senha[10]
      inteiro opc, qtd_cadastrados = 0

     faca{

          escreva("======= Menu Cliente =======\n")
          escreva("1- Cadastrar\n2- Editar\n3- Excluir\n4- Mostrar Todos\n5- Sair do programa\nEscolha uma opção: ")
          leia(opc)

          escolha(opc){
            caso 1:
            se(qtd_cadastrados >= QUANTIDADE_MAXIMA){
              escreva("Limite de 10 usuários atingido!\n")
              u.aguarde(2000)
            }
            senao
              Cadastrar(nome,email,senha,qtd_cadastrados)
            pare
            caso 2:
              Editar(nome,email,senha,qtd_cadastrados)
            pare
            caso 3:
              Excluir(nome,email,senha,qtd_cadastrados)
            pare
            caso 4:
              Mostrar(nome,email,senha,qtd_cadastrados)
            pare
            caso 5:
              escreva("Obrigado, volte sempre!\n")
              u.aguarde(2000)
            pare
          }

          limpa()
     }
     enquanto(opc != 5 ou opc < 1 ou opc > 5)



  }
}
