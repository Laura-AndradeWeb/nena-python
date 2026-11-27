import streamlit as st
import mysql.connector
from datetime import datetime, date, time 
from db import conectar, consultar, escolher_bebe #importa as funções e conectam o banco

st.title("Registrar sono")
bebe_id = escolher_bebe() #seleciona o bebe que vai receber a atualização

#cria um fromulário com duas colunas
with st.form("form_sono"):
    col1, col2= st.columns(2)
    data_ini = col1.date_input("Data de início", value=date.today())
    hora_ini = col1.time_input("Hora de início", value=time(0, 0))
    data_fim = col2.date_input("Data do fim", value=date.today())
    hora_fim = col2.time_input("Hora do fim", value=time(0, 0))
    obs = st.text_input("Observação")
    enviar = st.form_submit_button("Registrar sono")

#quando clicar em enviar
if enviar:
    #junta data e hora em uma variavel de inicio e fim
    inicio = datetime.combine(data_ini, hora_ini)
    fim = datetime.combine(data_fim, hora_fim)
    conn = None
    try:
        conn = conectar() #cria conexão com o banco
        cur = conn.cursor() #cursor é o mensageiro que leva os comandos sql ao banco e traz as respostas
        #envia o comando insert para o banco com os valores coletados no formulário
        cur.execute("""INSERT INTO sono
                    (inicio_do_sono,
                        fim_do_sono,
                        observacao,
                        bebe_id)
                        VALUES (%s, %s, %s, %s)""",
                        (inicio, fim, obs, bebe_id),
                    )
        #nesse momento o trigger trg_sono_validacao dispara, se o fim for antes do inicio ele lança um erro e o Insert é recusado
        conn.commit()
        #só chega aqui se o insert e o commit derem certo
        st.success("Sono registrado!")

    #caso o try não der certo e o banco devolver com erro, como o SIGNAL do trigger
    except mysql.connector.Error as err:
        if conn:
            #desfaz qualquer coisa qu tenha sido feita
            conn.rollback()
        st.error(f"Erro do banco: {err.msg}") #mostra a mensagem de erro

    #caso dê certo ou não ele fecha a conexão no final
    finally:
        if conn:
            conn.close()

#mostra a view que armazena os registros de sono onde o bebe seja o selecionado anteriormente
st.subheader("Registros de sono (view vw_sono_duracao)")
#st.dataframe recebe a tablea que consultar() retorna e a desnha ma pagina
st.dataframe(consultar(
    """SELECT * FROM vw_sono_duracao
        WHERE bebe_id = %s
        ORDER BY inicio_do_sono DESC
    """, (bebe_id,),
))