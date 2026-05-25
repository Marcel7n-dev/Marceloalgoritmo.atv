//Marcelo de Magalhães Machado
programa
{
	caracter tabuleiro[3][3]
	inteiro placarX = 0
	inteiro placarO = 0
	inteiro velha = 0

	funcao iniciarjogovelha()
	{
		inteiro a
		inteiro b

		para(a = 0; a < 3; a++)
		{
			para(b = 0; b < 3; b++)
			{
				tabuleiro[a][b] = ' '
			}
		}
	}

	funcao jogodavelha()
	{
		escreva("\n")
		escreva("   1   2   3\n")

		escreva("1 ")
		escreva(tabuleiro[0][0], " | ")
		escreva(tabuleiro[0][1], " | ")
		escreva(tabuleiro[0][2], "\n")

		escreva("2 ")
		escreva(tabuleiro[1][0], " | ")
		escreva(tabuleiro[1][1], " | ")
		escreva(tabuleiro[1][2], "\n")

		escreva("3 ")
		escreva(tabuleiro[2][0], " | ")
		escreva(tabuleiro[2][1], " | ")
		escreva(tabuleiro[2][2], "\n")
	}

	funcao logico posicaovazia(inteiro linha, inteiro coluna)
	{
		se(tabuleiro[linha][coluna] == ' ')
		{
			retorne verdadeiro
		}

		retorne falso
	}

	funcao caracter verificarVencedor()
	{

		para(inteiro a = 0; a < 3; a++)
		{
			se(tabuleiro[a][0] != ' ' e tabuleiro[a][0] == tabuleiro[a][1] e tabuleiro[a][1] == tabuleiro[a][2])
			{
				retorne tabuleiro[a][0]
			}
		}

		para(inteiro a = 0; a < 3; a++)
		{
			se(tabuleiro[0][a] != ' ' e tabuleiro[0][a] == tabuleiro[1][a] e tabuleiro[1][a] == tabuleiro[2][a])
			{
				retorne tabuleiro[0][a]
			}
		}

		se(tabuleiro[0][0] != ' ' e tabuleiro[0][0] == tabuleiro[1][1] e tabuleiro[1][1] == tabuleiro[2][2])
		{
			retorne tabuleiro[0][0]
		}

		se(tabuleiro[0][2] != ' ' e tabuleiro[0][2] == tabuleiro[1][1] e tabuleiro[1][1] == tabuleiro[2][0])
		{
			retorne tabuleiro[0][2]
		}

		retorne ' '
	}

	funcao logico tabuleiroCheio()
	{
		inteiro a
		inteiro b

		para(a = 0; a < 3; a++)
		{
			para(b = 0; b < 3; b++)
			{
				se(tabuleiro[a][b] == ' ')
				{
					retorne falso
				}
			}
		}

		retorne verdadeiro
	}

	funcao realizarJogada(caracter jogador)
	{
		inteiro linha
		inteiro coluna

		faca
		{
			escreva("\nJogador ", jogador, "\n")

			escreva("Linha (1 a 3): ")
			leia(linha)

			escreva("Coluna (1 a 3): ")
			leia(coluna)

			linha = linha - 1
			coluna = coluna - 1

			se(linha >= 0 e linha < 3 e coluna >= 0 e coluna < 3)
			{
				se(posicaovazia(linha, coluna))
				{
					tabuleiro[linha][coluna] = jogador
					pare
				}
				senao
				{
					escreva("Posição ocupada!\n")
				}
			}
			senao
			{
				escreva("Posição inválida!\n")
			}

		} enquanto(verdadeiro)
	}

	funcao jogar()
	{
		caracter jogador
		caracter vencedor

		jogador = 'X'
		vencedor = ' '

		iniciarjogovelha()

		enquanto(vencedor == ' ' e nao tabuleiroCheio())
		{
			jogodavelha()

			realizarJogada(jogador)

			vencedor = verificarVencedor()

			se(vencedor == ' ')
			{
				se(jogador == 'X')
				{
					jogador = 'O'
				}
				senao
				{
					jogador = 'X'
				}
			}
		}

		jogodavelha()

		se(vencedor == 'X')
		{
			escreva("\nXzinho venceu!\n")
			placarX++
		}
		senao
		{
			se(vencedor == 'O')
			{
				escreva("\nBolinha venceu!\n")
				placarO++
			}
			senao
			{
				escreva("\nVelha!\n")
				velha++
			}
		}
	}

	funcao mostrarPlacar()
	{
		escreva("PLACAR:\n")
		escreva("Vitórias do xiznho (X): ", placarX, "\n")
		escreva("Vitórias do bolinha (O): ", placarO, "\n")
		escreva("Quantidade de empates (Velha): ", velha, "\n")
	}

	funcao inicio()
	{
		inteiro opcao

		faca
		{
			escreva("\nMENU:\n")
			escreva("1-Jogar\n")
			escreva("2-Ver placar\n")
			escreva("3-Sair\n")
			escreva("Digite a opção escolhida:")

			leia(opcao)

			escolha(opcao)
			{
				caso 1:
					jogar()
				pare

				caso 2:
					mostrarPlacar()
				pare

				caso 3:
					escreva("Jogo encerrado.\n")
				pare

				caso contrario:
					escreva("Opção inválida!\n")
			}

		} enquanto(opcao != 3)
	}
}


/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 30; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */