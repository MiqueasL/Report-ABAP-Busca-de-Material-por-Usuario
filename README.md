# Report-ABAP-Busca-de-Material-por-Usuario

Este programa em ABAP Clássico realiza a busca de materiais com base no usuário criador do cadastro, utilizando a tabela padrão do SAP MARA.

Objetivo

Demonstrar a chamada de Function Module customizado e o tratamento de retorno através de sy-subrc.

Lógica do Programa

O usuário informa o nome do criador do material (ERNAM) através do parâmetro:

PARAMETERS: p_user TYPE mara-ernam.

O programa executa o Function Module customizado Z_BUSCA_MAT_01, responsável por:

Receber o usuário como parâmetro de entrada (iv_usuario)

Retornar o material encontrado (ev_material)

Tratar exceção caso nenhum registro seja localizado (NAO_ENCONTRADO)

Após a execução do módulo de função, o sistema valida o retorno utilizando sy-subrc:

sy-subrc = 0  Material encontrado, exibe o resultado na tela

sy-subrc <> 0  Tratamento implícito de erro ou exceção

Conceitos Técnicos Aplicados

PARAMETERS

Chamada de Function Module (CALL FUNCTION)

Parâmetros EXPORTING e IMPORTING

Tratamento de exceções

Controle de fluxo com sy-subrc

Uso da instrução WRITE para saída simples

Objetivo Técnico

Este projeto tem como finalidade praticar:

Modularização através de Function Modules

Separação de responsabilidade entre programa e regra de negócio

Tratamento básico de exceções

Manipulação de dados da tabela padrão MARA

<img width="610" height="503" alt="Captura de tela 2026-03-03 235811" src="https://github.com/user-attachments/assets/cccab052-5fe4-44e5-ba13-43f079bff1a6" />
