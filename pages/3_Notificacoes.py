import streamlit as st
from db import consultar

st.title("Notificações")
st.dataframe(consultar("SELECT * FROM notificacao ORDER BY data_hora DESC"))