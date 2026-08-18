from flask import Flask, render_template
import mysql.connector

app = Flask(__name__)

def conectar_bd():
    conexion = mysql.connector.connect(
        host="localhost",
        user="sara",
        password="12345",
        database="maquillaje"
    )
    return conexion


@app.route("/")
def inicio():
    conexion = conectar_bd()
    cursor = conexion.cursor(dictionary=True)

    cursor.execute("SELECT * FROM tipos_maquillaje")
    maquillajes = cursor.fetchall()

    cursor.close()
    conexion.close()

    return render_template("index.html", maquillajes=maquillajes)


@app.route("/consejos")
def consejos():
    return render_template("consejos.html")


if __name__ == "__main__":
    app.run(debug=True)