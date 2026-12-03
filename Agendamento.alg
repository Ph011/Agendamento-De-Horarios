Algoritmo "AGENDA DO CAPS (cópia 4)"

var
   doutores: vetor[0..2] de caractere
   cargos: vetor[0..2] de caractere
   horario: vetor[0..11] de caractere
   dia: vetor[0..4] de caractere

   escala_nathane: vetor[0..3,0..4] de caractere
   escala_levi: vetor[4..7,0..4] de caractere
   escala_monica: vetor[8..11,0..4] de caractere

   d,h,i,j,k,a,botao,setor,indice_encontrado,ii,agendamento_encontrado,ultimo_agendamento: inteiro

   paciente: vetor[0..999,0..3] de caractere
   // Cadastro: Nome, Data de nascimento, CPF, Acompanhante

   agendamento: vetor[0..2999,0..3] de caractere
   // Agendamento: CPF, Setor, Dia, Horário

   acompanhante: vetor[0..999,0..3] de caractere

   cpf_digitado: caractere
   encontrado: logico
   vaga_encontrada, vaga_agendamento: logico
   tentar_novamente: logico

   entrada, aniversario, setor_carac, setor_paciente, cpf_acompanhante: caractere
   dado_aprovado: logico

   voltar, cadastrando, reagendando: logico
   nome_tmp, val_escala: caractere
   h_ini, h_fim, d_ant, h_ant, x, total: inteiro

// Devolve o nome do setor a partir do código ("1", "2" ou "3")
funcao nome_setor(s: caractere): caractere
inicio
   se s = "1" entao
      retorne "Psicologia"
   senao
      se s = "2" entao
         retorne "Psiquiatria"
      senao
         retorne "Terapia"
      fimse
   fimse
fimfuncao

// Devolve o profissional responsável pelo setor ("1", "2" ou "3")
funcao doutor_do_setor(s: caractere): caractere
inicio
   se s = "1" entao
      retorne "Dra. " + doutores[0] + " (" + cargos[0] + ")"
   senao
      se s = "2" entao
         retorne "Dr. " + doutores[1] + " (" + cargos[1] + ")"
      senao
         retorne "Dra. " + doutores[2] + " (" + cargos[2] + ")"
      fimse
   fimse
fimfuncao

// Lista todos os agendamentos de um mesmo CPF
procedimento lista_agendamentos_cpf(cpf: caractere)
inicio
   total <- 0
   para a de 0 ate ultimo_agendamento faca
      se agendamento[a,0] = cpf entao
         total <- total + 1
         escreval("Consulta ", total)
         escreval("Setor: ", nome_setor(agendamento[a,1]))
         escreval("Profissional: ", doutor_do_setor(agendamento[a,1]))
         escreval("Dia: ", agendamento[a,2])
         escreval("Horário: ", agendamento[a,3])
         escreval()
      fimse
   fimpara
   se total = 0 entao
      escreval("Nenhum agendamento encontrado para este CPF.")
   senao
      escreval("Total de consultas agendadas: ", total)
   fimse
fimprocedimento

procedimento le_escala(hh: inteiro; dd: inteiro)
inicio
   se setor = 1 entao
      val_escala <- escala_nathane[hh,dd]
   senao
      se setor = 2 entao
         val_escala <- escala_levi[hh,dd]
      senao
         val_escala <- escala_monica[hh,dd]
      fimse
   fimse
fimprocedimento

procedimento grava_escala(hh: inteiro; dd: inteiro; valor: caractere)
inicio
   se setor = 1 entao
      escala_nathane[hh,dd] <- valor
   senao
      se setor = 2 entao
         escala_levi[hh,dd] <- valor
      senao
         escala_monica[hh,dd] <- valor
      fimse
   fimse
fimprocedimento

// Devolve o agendamento antigo se a pessoa desistir do reagendamento
procedimento restaura_antigo()
inicio
   se d_ant >= 0 e h_ant >= 0 entao
      grava_escala(h_ant,d_ant,paciente[i,2])
      agendamento[agendamento_encontrado,0] <- paciente[i,2]
      agendamento[agendamento_encontrado,1] <- setor_paciente
      agendamento[agendamento_encontrado,2] <- dia[d_ant]
      agendamento[agendamento_encontrado,3] <- horario[h_ant]
   fimse
fimprocedimento

// Apaga o que estava em andamento e volta ao menu
procedimento voltar_menu()
inicio
   se cadastrando entao
      paciente[i,0] <- ""
      paciente[i,1] <- ""
      paciente[i,2] <- ""
      paciente[i,3] <- ""
   fimse
   se reagendando entao
      restaura_antigo()
   fimse
   limpatela
   escreval("Operação cancelada. Nenhum dado foi salvo.")
   escreval()
   menu_principal()
fimprocedimento

procedimento escolhe_dia()
inicio
   repita
      escreval()
      escreval("[0] Segunda")
      escreval("[1] Terça")
      escreval("[2] Quarta")
      escreval("[3] Quinta")
      escreval("[4] Sexta")
      escreval("[5] Voltar")
      escreval("Selecione um dia:")
      leia(d)
      enquanto d < 0 ou d > 5 faca
         escreval("Dia inválido. Digite um número de 0 a 5:")
         leia(d)
      fimenquanto
      ii <- 0
      se d = 5 entao
         voltar <- verdadeiro
      senao
         para x de h_ini ate h_fim faca
            le_escala(x,d)
            se val_escala = "Disponivel" entao
               ii <- ii + 1
            fimse
         fimpara
         se ii = 0 entao
            escreval("O dia escolhido não possui horários livres.")
         fimse
      fimse
   ate voltar ou ii <> 0
fimprocedimento

procedimento escolhe_horario()
inicio
   escreval()
   escreval("Horários disponíveis:")
   para x de h_ini ate h_fim faca
      le_escala(x,d)
      se val_escala = "Disponivel" entao
         escreval("[",x,"] ",horario[x])
      fimse
   fimpara
   escreval("[12] Voltar")
   escreval()
   escreval("Digite o número do horário desejado:")
   leia(h)
   enquanto (h < h_ini ou h > h_fim) e h <> 12 faca
      escreval("Horário inválido. Digite de ",h_ini," a ",h_fim," ou 12 para voltar:")
      leia(h)
   fimenquanto
   se h = 12 entao
      voltar <- verdadeiro
   fimse
fimprocedimento

// Opção [4] do menu: mostra todos os agendamentos do CPF informado
procedimento consulta_agendamentos()
inicio
   valida_cpf()
   se voltar entao
      voltar_menu()
   senao
      limpatela
      se encontrado = falso entao
         escreval("CPF não encontrado no cadastro.")
      senao
         i <- indice_encontrado
         escreval("=== Agendamentos de ", paciente[i,0], " ===")
         escreval("CPF: ", paciente[i,2])
         escreval()
         lista_agendamentos_cpf(paciente[i,2])
      fimse
      escreval()
      escreval("Digite qualquer tecla e pressione ENTER para voltar ao menu:")
      leia(entrada)
      limpatela
      menu_principal()
   fimse
fimprocedimento

procedimento menu_principal()
inicio
   voltar <- falso
   cadastrando <- falso
   reagendando <- falso
   cpf_digitado <- ""
   nome_tmp <- ""
   aniversario <- ""
   encontrado <- falso
   indice_encontrado <- -1
   agendamento_encontrado <- -1
   i <- -1
   escreval("=== === === CAPS === === ===")
   escreval()
   escreval("Bom dia! Deseja acessar qual setor clínico?")
   escreval("[1] Psicologia")
   escreval("[2] Psiquiatria")
   escreval("[3] Terapia")
   escreval("[4] Consultar meus agendamentos")
   botao <- 0
   enquanto botao < 1 ou botao > 4 faca
      escreval("Digite um número:")
      leia(botao)
      se botao < 1 ou botao > 4 entao
         escreval("Opção inválida!")
      fimse
   fimenquanto
   se botao = 4 entao
      consulta_agendamentos()
   senao
      setor <- botao
      escolha botao
         caso 1
            setor_carac <- "1"
         caso 2
            setor_carac <- "2"
         caso 3
            setor_carac <- "3"
      fimescolha
      limpatela
      escolha setor
         caso 1
            escreval("=== Bem-vindo ao setor de Psicologia ===")
            escreval("Dra. ", doutores[0]," | Segunda a sexta | 08h00 até 11h00")
         caso 2
            escreval("=== Bem-vindo ao setor de Psiquiatria ===")
            escreval("Dr. ", doutores[1]," | Segunda a sexta | 12h00 até 15h00")
         caso 3
            escreval("=== Bem-vindo ao setor de Terapia ===")
            escreval("Dra. ", doutores[2]," | Segunda a sexta | 16h00 até 19h00")
      fimescolha
      escreval()
      confirmacao()
   fimse
fimprocedimento


// Validação do CPF
procedimento valida_cpf()
inicio
   escreval("Digite seu CPF (ou V para voltar):")
   leia(cpf_digitado)
   dado_aprovado <- falso
   enquanto dado_aprovado = falso e voltar = falso faca
      se cpf_digitado = "V" ou cpf_digitado = "v" entao
         voltar <- verdadeiro
      senao
         se compr(cpf_digitado) = 11 entao
            dado_aprovado <- verdadeiro
            para j de 1 ate 11 faca
               se asc(copia(cpf_digitado,j,1)) < 48 ou asc(copia(cpf_digitado,j,1)) > 57 entao
                  dado_aprovado <- falso
               fimse
            fimpara
         senao
            dado_aprovado <- falso
         fimse
         se dado_aprovado = falso entao
            escreval("CPF inválido. Digite os 11 números, sem pontos ou traço (ou V para voltar):")
            leia(cpf_digitado)
         fimse
      fimse
   fimenquanto
   encontrado <- falso
   indice_encontrado <- -1
   se voltar = falso entao
      para k de 0 ate 15 faca
         se paciente[k,2] = cpf_digitado entao
            encontrado <- verdadeiro
            indice_encontrado <- k
            interrompa
         fimse
      fimpara
   fimse
fimprocedimento

// Identifica o paciente pelo CPF
procedimento identificacao()
inicio
   valida_cpf()
   se voltar = falso entao
      se encontrado = verdadeiro entao
         i <- indice_encontrado
         escreval()
         escreval("Paciente encontrado: ", paciente[i,0])
         escreval("Data de nascimento: ", paciente[i,1])
         escreval("CPF: ", paciente[i,2])
         escreval()
      senao
         escreval("CPF não encontrado no cadastro.")
      fimse
   fimse
fimprocedimento

// Cadastro do paciente
procedimento cadastro()
inicio
   vaga_encontrada <- falso
   i <- -1
   para k de 0 ate 15 faca
      se paciente[k,2] = "" entao
         i <- k
         vaga_encontrada <- verdadeiro
         interrompa
      fimse
   fimpara
   se vaga_encontrada = falso entao
      escreval("Limite de cadastros atingido.")
      menu_principal()
   senao
      limpatela
      escreval("Seu CPF é:", cpf_digitado)
      escreval("Escreva seu nome (ou V para voltar):")
      leia(nome_tmp)
      se nome_tmp = "V" ou nome_tmp = "v" entao
         voltar <- verdadeiro
      fimse
      se voltar = falso entao
         escreval("Digite sua data de nascimento no formato DD/MM/AAAA (ou V para voltar):")
         dado_aprovado <- falso
         enquanto dado_aprovado = falso e voltar = falso faca
            leia(aniversario)
            se aniversario = "V" ou aniversario = "v" entao
               voltar <- verdadeiro
            senao
               se compr(aniversario) = 10 e copia(aniversario,3,1) = "/" e copia(aniversario,6,1) = "/" entao
                  dado_aprovado <- verdadeiro
                  para j de 1 ate 10 faca
                     se j <> 3 e j <> 6 entao
                        se asc(copia(aniversario,j,1)) < 48 ou asc(copia(aniversario,j,1)) > 57 entao
                           dado_aprovado <- falso
                        fimse
                     fimse
                  fimpara
               senao
                  dado_aprovado <- falso
               fimse
               se dado_aprovado = falso entao
                  escreval("Data inválida. Digite no formato DD/MM/AAAA (ou V para voltar):")
               fimse
            fimse
         fimenquanto
      fimse
      se voltar = falso entao
         repita
            se voltar = falso e encontrado = verdadeiro entao
               escreval("Esse CPF já consta no sistema. Digite outro.")
               valida_cpf()
            fimse
         ate voltar ou encontrado = falso
      fimse
      se voltar entao
         voltar_menu()
      senao
         paciente[i,0] <- nome_tmp
         paciente[i,1] <- aniversario
         paciente[i,2] <- cpf_digitado
         paciente[i,3] <- ""
         cadastrando <- verdadeiro
         limpatela
         agenda()
      fimse
   fimse
fimprocedimento

// Verifica se o paciente já possui agendamento no setor escolhido
procedimento confirmacao()
inicio
   identificacao()
   se voltar entao
      voltar_menu()
   senao
      se encontrado = falso entao
         escreval("Deseja realizar um novo cadastro?")
         escreval("O cadastro será solicitado a seguir.")
         cadastro()
      senao
         i <- indice_encontrado
         agendamento_encontrado <- -1
         para a de 0 ate ultimo_agendamento faca
            se agendamento[a,0] = paciente[i,2] e agendamento[a,1] = setor_carac entao
               agendamento_encontrado <- a
               interrompa
            fimse
         fimpara
         se agendamento_encontrado >= 0 entao
            escreval("Você já possui agendamento neste setor.")
            escreval("Dia: ", agendamento[agendamento_encontrado,2])
            escreval("Horário: ", agendamento[agendamento_encontrado,3])
            escreval()
            botao <- 0
            enquanto botao <> 1 e botao <> 2 e botao <> 3 faca
               escreval("Deseja:")
               escreval("[1] Cancelar agendamento")
               escreval("[2] Reagendar consulta")
               escreval("[3] Voltar")
               leia(botao)
               se botao <> 1 e botao <> 2 e botao <> 3 entao
                  escreval("Opção inválida.")
               fimse
            fimenquanto
            se botao = 1 entao
               cancelar()
               escreval("Agendamento cancelado com sucesso!")
               menu_principal()
            senao
               se botao = 2 entao
                  reagendar()
               senao
                  voltar_menu()
               fimse
            fimse
         senao
            escreval("Você ainda não possui agendamento neste setor.")
            agenda()
         fimse
      fimse
   fimse
fimprocedimento

procedimento agenda()
inicio
   h_ini <- (setor - 1) * 4
   h_fim <- h_ini + 3
   se setor = 1 entao
      escreval("Agenda da Dra. Nathane")
   senao
      se setor = 2 entao
         escreval("Agenda do Dr. Levi")
      senao
         escreval("Agenda da Dra. Monica")
      fimse
   fimse

   tentar_novamente <- verdadeiro
   enquanto tentar_novamente e voltar = falso faca
      escolhe_dia()
      se voltar = falso entao
         escolhe_horario()
      fimse
      se voltar = falso entao
         limpatela
         escreval("Você selecionou: ",dia[d]," às ",horario[h])
         escreval()
         le_escala(h,d)
         se val_escala = "Disponivel" entao
            grava_escala(h,d,paciente[i,2])
            escreval("Agendamento concluído!")
            tentar_novamente <- falso
         senao
            escreval("Horário indisponível. Escolha outro dia e horário.")
         fimse
      fimse
   fimenquanto
   se voltar entao
      voltar_menu()
   senao
      // Procura posição livre na matriz de agendamentos
      vaga_agendamento <- falso
      se ultimo_agendamento >= 0 entao
         para a de 0 ate ultimo_agendamento faca
            se agendamento[a,0] = "" entao
               vaga_agendamento <- verdadeiro
               interrompa
            fimse
         fimpara
      fimse
      se vaga_agendamento = falso entao
         se ultimo_agendamento < 2999 entao
            ultimo_agendamento <- ultimo_agendamento + 1
            a <- ultimo_agendamento
            vaga_agendamento <- verdadeiro
         fimse
      fimse
      se vaga_agendamento entao
         agendamento[a,0] <- paciente[i,2]
         agendamento[a,1] <- setor_carac
         agendamento[a,2] <- dia[d]
         agendamento[a,3] <- horario[h]
         escreval("Agendamento registrado no sistema.")
      senao
         escreval("Não há espaço para registrar novos agendamentos.")
      fimse
      menu_principal()
   fimse
fimprocedimento

// Cancela somente o agendamento selecionado
procedimento cancelar()
inicio
   setor_paciente <- agendamento[agendamento_encontrado,1]
   para d de 0 ate 4 faca
      se dia[d] = agendamento[agendamento_encontrado,2] entao
         interrompa
      fimse
   fimpara
   para h de 0 ate 11 faca
      se horario[h] = agendamento[agendamento_encontrado,3] entao
         interrompa
      fimse
   fimpara
   se setor_paciente = "1" entao
      se escala_nathane[h,d] = paciente[i,2] entao
         escala_nathane[h,d] <- "Disponivel"
      fimse
   senao
      se setor_paciente = "2" entao
         se escala_levi[h,d] = paciente[i,2] entao
            escala_levi[h,d] <- "Disponivel"
         fimse
      senao
         se setor_paciente = "3" entao
            se escala_monica[h,d] = paciente[i,2] entao
               escala_monica[h,d] <- "Disponivel"
            fimse
         fimse
      fimse
   fimse
   agendamento[agendamento_encontrado,0] <- ""
   agendamento[agendamento_encontrado,1] <- ""
   agendamento[agendamento_encontrado,2] <- ""
   agendamento[agendamento_encontrado,3] <- ""
fimprocedimento

// Reagenda somente a consulta selecionada
procedimento reagendar()
inicio
   setor_paciente <- agendamento[agendamento_encontrado,1]
   d_ant <- -1
   h_ant <- -1
   para x de 0 ate 4 faca
      se dia[x] = agendamento[agendamento_encontrado,2] entao
         d_ant <- x
      fimse
   fimpara
   para x de 0 ate 11 faca
      se horario[x] = agendamento[agendamento_encontrado,3] entao
         h_ant <- x
      fimse
   fimpara
   se setor_paciente = "1" entao
      setor <- 1
   senao
      se setor_paciente = "2" entao
         setor <- 2
      senao
         setor <- 3
      fimse
   fimse
   setor_carac <- setor_paciente
   le_escala(h_ant,d_ant)
   se val_escala = paciente[i,2] entao
      grava_escala(h_ant,d_ant,"Disponivel")
   fimse
   agendamento[agendamento_encontrado,0] <- ""
   agendamento[agendamento_encontrado,1] <- ""
   agendamento[agendamento_encontrado,2] <- ""
   agendamento[agendamento_encontrado,3] <- ""
   reagendando <- verdadeiro
   escreval("Horário anterior liberado. Selecione o novo horário.")
   agenda()
fimprocedimento

inicio
   // Horários
   horario[0] <- "08:00"
   horario[1] <- "09:00"
   horario[2] <- "10:00"
   horario[3] <- "11:00"
   horario[4] <- "12:00"
   horario[5] <- "13:00"
   horario[6] <- "14:00"
   horario[7] <- "15:00"
   horario[8] <- "16:00"
   horario[9] <- "17:00"
   horario[10] <- "18:00"
   horario[11] <- "19:00"

   // Dias
   dia[0] <- "Segunda"
   dia[1] <- "Terça"
   dia[2] <- "Quarta"
   dia[3] <- "Quinta"
   dia[4] <- "Sexta"

   // Dra. Nathane
   doutores[0] <- "Nathane"
   cargos[0] <- "Psicóloga"
   para d de 0 ate 4 faca
      para h de 0 ate 3 faca
         escala_nathane[h,d] <- "Disponivel"
      fimpara
   fimpara

   // Dr. Levi
   doutores[1] <- "Levi"
   cargos[1] <- "Psiquiatra"
   para d de 0 ate 4 faca
      para h de 4 ate 7 faca
         escala_levi[h,d] <- "Disponivel"
      fimpara
   fimpara

   // Dra. Monica
   doutores[2] <- "Monica"
   cargos[2] <- "Terapeuta"
   para d de 0 ate 4 faca
      para h de 8 ate 11 faca
         escala_monica[h,d] <- "Disponivel"
      fimpara
   fimpara

   // Paciente de exemplo 1
   paciente[0,0] <- "Pedro"
   paciente[0,1] <- "07/10/2026"
   paciente[0,2] <- "00002345678"

   agendamento[0,0] <- paciente[0,2]
   agendamento[0,1] <- "3"
   agendamento[0,2] <- dia[0]
   agendamento[0,3] <- horario[9]

   escala_monica[9,0] <- paciente[0,2]

   // Paciente de exemplo 2
   paciente[1,0] <- "Jessica"
   paciente[1,1] <- "07/10/2026"
   paciente[1,2] <- "00012345678"

   agendamento[1,0] <- paciente[1,2]
   agendamento[1,1] <- "1"
   agendamento[1,2] <- dia[1]
   agendamento[1,3] <- horario[0]

   escala_nathane[0,1] <- paciente[1,2]

   // Paciente de exemplo 3
   paciente[2,0] <- "Vinicius"
   paciente[2,1] <- "07/10/2026"
   paciente[2,2] <- "00022345678"

   agendamento[2,0] <- paciente[2,2]
   agendamento[2,1] <- "2"
   agendamento[2,2] <- dia[2]
   agendamento[2,3] <- horario[4]

   escala_levi[4,2] <- paciente[2,2]

   // Paciente de exemplo 4
   paciente[3,0] <- "Izabela"
   paciente[3,1] <- "07/10/2026"
   paciente[3,2] <- "00032345678"

   agendamento[3,0] <- paciente[3,2]
   agendamento[3,1] <- "2"
   agendamento[3,2] <- dia[3]
   agendamento[3,3] <- horario[5]

   escala_levi[5,3] <- paciente[3,2]

   // Paciente de exemplo 5
   paciente[4,0] <- "Yasmin"
   paciente[4,1] <- "07/10/2026"
   paciente[4,2] <- "00042345678"

   agendamento[4,0] <- paciente[4,2]
   agendamento[4,1] <- "1"
   agendamento[4,2] <- dia[4]
   agendamento[4,3] <- horario[2]

   escala_nathane[2,4] <- paciente[4,2]

   // Paciente de exemplo 6
   paciente[5,0] <- "Juan"
   paciente[5,1] <- "07/10/2026"
   paciente[5,2] <- "00052345678"

   agendamento[5,0] <- paciente[5,2]
   agendamento[5,1] <- "3"
   agendamento[5,2] <- dia[1]
   agendamento[5,3] <- horario[8]

   escala_monica[8,1] <- paciente[5,2]

   // Os seis agendamentos de exemplo ocupam as posições 0 a 5
   ultimo_agendamento <- 5

   menu_principal()

fimalgoritmo
