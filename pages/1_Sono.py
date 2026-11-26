import streamlit as st
import mysql.connector
from datetime import datetime, date, time 
from db import conectar, consultar, escolher_bebe #importa as funções e conectam o banco

st.title("Registrar sono")
bebe_id = escolher_bebe() #seleciona o bebe que vai receber a atualização


with st.form("form_sono"):
    col1, col2 = st.columns(2)
    data_ini = col1.date_input("Data de início", value=date.today())
    hora_ini = col1.time_input("Hora de início", value=time(20, 0))
    data_fim = col2.date_input("Data do fim", value=date.today())
    hora_fim = col2.time_input("Hora do fim", value=time(22, 0))
    obs = st.text_input("Observação")
    enviar = st.form_submit_button("Registrar sono")

if enviar:
    inicio = datetime.combine(data_ini, hora_ini)
    fim = datetime.combine(data_fim, hora_fim)
    conn = None
    try:
        conn = conectar()
        cur = conn.cursor()
        cur.execute("""INSERT INTO sono
                    (inicio_do_sono,
                        fim_do_sono,
                        observacao,
                        bebe_id)
                        VALUES (%s, %s, %s, %s)""",
                        (inicio, fim, obs, bebe_id),
                    )
        conn.commit()
        st.success("Sono registrado!")
    except mysql.connector.Error as err:
        if conn:
            conn.rollback()
        st.error(f"Erro do banco: {err.msg}")
    finally:
        if conn:
            conn.close()

st.subheader("Registros de sono (view vw_sono_duracao)")
st.dataframe(consultar(
    """SELECT * FROM vw_sono_duracao
        WHERE bebe_id = %s
        ORDER BY inicio_do_sono DESC
    """, (bebe_id,),
))