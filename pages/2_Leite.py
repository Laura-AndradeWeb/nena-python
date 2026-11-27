import streamlit as st
import mysql.connector
from datetime import datetime, date, timedelta
from db import conectar, consultar

st.title("Banco de leite materno")

#seleciona o id e o nome dos responsáveis e faz uma caixa de seleção com eles
resp = consultar("SELECT id, nome FROM responsaveis")
nomes_resp = {int(i): n for i, n in zip(resp["id"], resp["nome"])}
resp_id = st.selectbox("Responsável", options=list(nomes_resp.keys()),
                       format_func=lambda i: nomes_resp[i])

#seleciona o id e o nome do tipo de armazenamento e faz uma caixa de seleção
tipos = consultar("SELECT id, nome FROM tipo_armazenamento")
nomes_tipo = {int(i): n for i, n in zip(tipos["id"], tipos["nome"])}

#faz um formulário do estoque de leite
with st.form("form_leite"):
    quantidade = st.number_input("Quantidade (ml)", min_value=1.0, step=10.0)
    tipo_id = st.selectbox("Armazenamento", options=list(nomes_tipo.keys()),
                           format_func=lambda i: nomes_tipo[i])
    col1, col2 = st.columns(2)
    data_ext = col1.date_input("Data da extração", value=date.today())
    hora_ext = col2.time_input("Hora da extração", value=(datetime.now() - timedelta(hours=1)).time())
    enviar = st.form_submit_button("Registrar leite")

if enviar:
    extracao = datetime.combine(data_ext, hora_ext)
    conn = None
    try:
        conn = conectar()
        cur = conn.cursor()
        cur.callproc("sp_registrar_leite", 
                     (float(quantidade), extracao, resp_id, tipo_id))
        conn.commit()
        st.success("Leite registrado!")
    except mysql.connector.Error as err:
        if conn:
            conn.rollback()
        st.error(f"Erro do banco: {err.msg}")
    finally:
        if conn:
            conn.close()
    
st.subheader("Leite no estoque (tabela leite_armazenado)")
st.dataframe(consultar(
    """SELECT l.id, l.quantidade, t.nome as armazenamento, l.data_extracao,
    l.data_validade, l.data_utilizacao
    FROM leite_armazenado l
    JOIN tipo_armazenamento t ON t.id = l.tipo_armazenamento_id
    WHERE l.responsaveis_id = %s ORDER BY l.data_extracao DESC""",
    (resp_id,),
))

st.subheader("Saldo de leite válido (view vw_saldo_leite)")
st.dataframe(consultar(
    "SELECT * FROM vw_saldo_leite WHERE responsaveis_id = %s", (resp_id,)))

st.subheader("Leite perto de vencer (view vw_leite_vencendo)")
st.dataframe(consultar(
    "SELECT * FROM vw_leite_vencendo WHERE responsaveis_id = %s", (resp_id,)))
