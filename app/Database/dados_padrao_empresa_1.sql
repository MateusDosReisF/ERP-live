-- Registros que o cadastro de empresa (Empresas::store) cria e o seed AutoInsertDev nao traz.
INSERT INTO clientes (tipo,nome,cpf,id_uf,id_municipio,id_empresa) VALUES (1,'CONSUMIDOR FINAL','S/N',17,1,1);
INSERT INTO vendedores (nome,status,id_empresa) VALUES ('GERAL','Ativo',1);
INSERT INTO tecnicos (nome,id_uf,id_municipio,id_empresa) VALUES ('GERAL',17,1,1);
INSERT INTO servicos (nome,id_empresa) VALUES ('Normal',1),('Ifood',1),('To no lucro',1),('Chefinho delivery',1);
INSERT INTO configuracoes_do_painel (tamanho_da_senha,cor_da_senha,tamanho_ultimas_senhas,tamanho_letreiro,cor_do_letreiro,cor_do_fundo_painel,texto_do_letreiro,id_empresa) VALUES (350,'red',50,120,'blue','white','Adicione um texto para passar no letreiro.',1);
INSERT INTO entregadores (status,nome,id_empresa) VALUES ('Ativo','GERAL',1);
INSERT INTO painel (senha,id_empresa) VALUES (1,1);
UPDATE empresas SET tpAmb_NFe=2,tpAmb_NFCe=2,nNF_homologacao=1,nNF_producao=1,nNFC_homologacao=1,nNFC_producao=1,natOp='VENDA DE MERCADORIAS' WHERE id_empresa=1;
