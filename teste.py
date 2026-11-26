import streamlit as st
import mysql.connector
import pandas as pd #biblioteca do Pyhton que trabalha com dados em formato de tabelas
from config import SENHA

def conectar():
    return mysql.connector.connect(
        host="localhost", user="root", password=SENHA, database="nena"
    )

st.title("Nena - teste de conexão")

try:
    conn = conectar()
    df = pd.read_sql("SELECT * FROM vw_imc", conn) #executa o select no banco e devolve o resultado em DataFrame
    conn.close()
    st.success("Concetado ao banco!")
    st.dataframe(df) #streamlit mostra o dataFrame como tebela na página
except mysql.connector.Error as err:
    st.error(err.msg)