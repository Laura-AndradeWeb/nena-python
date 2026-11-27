import streamlit as st
import mysql.connector
import pandas as pd #biblioteca do Pyhton que trabalha com dados em formato de tabelas
from config import SENHA

#função que retorna a conexão com o banco
def conectar():
    return mysql.connector.connect(
        host="localhost", user="root", password=SENHA, database="nena"
    )

#função que abre uma conexao, faz uma consulta e devolve um dataFrame(reposta da consulta em tabela)
def consultar(sql, params=None):
    conn = conectar() #conecta com o banco
    df = pd.read_sql(sql, conn, params=params) #df recebe o dataframe da consulta sql
    conn.close() #fecha a conexão
    return df #retorna o dataFrame

def escolher_bebe():
    bebes = consultar("SELECT id, nome FROM bebe") #guarda a consulta do bebe que vem em um dataframe
    #monta um dicionário python com i como chave e n como valor
    nomes = {int(i): n for i, n in zip(bebes["id"], bebes["nome"])}
    return st.selectbox("Bebê", options=list(nomes.keys()),
                           format_func=lambda i: nomes[i])
