#!/usr/bin/python
# -*- coding: utf-8 -*- 

from flask import Flask, url_for, session, render_template, Response, request, flash, redirect, abort, jsonify
from flaskext.mysql import MySQL
import json
import time


mysql = MySQL()

app = Flask(__name__)
app.config.from_object(__name__)
app.config.from_envvar('IROOM_SETTINGS', silent=True)
mysql.init_app(app)
last_value = [0,0,0,0,0]

def event_sensor():
	while True:		   
		conn = mysql.connect()
		cursor = conn.cursor()
		cursor.execute ("select valor from sensors where nombre='temperature' order by time desc")
		temperatura = int(cursor.fetchone()[0])
		if temperatura != last_value[0]:
			sensor = {"tipo":"temperatura", "valor":temperatura}
			data_json = json.dumps(sensor)
			print (sensor)
			yield 'data: %s\n\n' % str(data_json)
			last_value[0] = temperatura
			#flash('Actualizado sensor de temperatura')

		cursor.execute ("select valor from sensors where nombre='humidity' order by time desc")
		humedad = int(cursor.fetchone()[0])
		if humedad != last_value[1]:
			sensor = {"tipo":"humedad", "valor":humedad}
			data_json = json.dumps(sensor)
			print (sensor)
			yield 'data: %s\n\n' % str(data_json)
			last_value[1] = humedad

		cursor.execute ("select valor from sensors where nombre='light' order by time desc")
		luz = int(cursor.fetchone()[0])
		if luz != last_value[2]:
			sensor = {"tipo":"luz", "valor":luz}
			data_json = json.dumps(sensor)
			print (sensor)
			yield 'data: %s\n\n' % str(data_json)
			last_value[2] = luz

		cursor.execute ("select valor from sensors where nombre='sound' order by time desc")
		sound = int(cursor.fetchone()[0])
		if sound != last_value[3]:
			sensor = {"tipo":"sonido", "valor":sound}
			data_json = json.dumps(sensor)
			print (sensor)
			yield 'data: %s\n\n' % str(data_json)
			last_value[3] = sound

		cursor.execute ("select valor from sensors where nombre='motion' order by time desc")
		motion = int(cursor.fetchone()[0])
		if motion != last_value[4]:
			sensor = {"tipo":"movimiento", "valor":motion}
			data_json = json.dumps(sensor)
			print (sensor)
			yield 'data: %s\n\n' % str(data_json)
			last_value[4] = motion


@app.route('/update_sensor')
def sse_request():	  
	return Response(event_sensor(), mimetype='text/event-stream')
	  
@app.route('/')
def main(): 
	return render_template('index.html')
		
@app.route('/sensors')

def sensors():
	if not session.get('logged_in'):
		return redirect(url_for('login'))
	return render_template('sensors.html')

@app.route('/URL/<codigo>')
def recortador(codigo):
	if not session.get('logged_in'):
		return redirect(url_for('login'))
	conn = mysql.connect()
	cursor = conn.cursor()
	
	cursor.execute("SELECT url FROM urls WHERE codigo=%s", (codigo,))
	resultado = cursor.fetchone()
	cursor.close()
	conn.close()
	
	if resultado is None:
		return redirect(url_for('main'))
	return redirect(resultado[0])

@app.route('/urls', methods=['GET', 'POST'])
def urls():
    if not session.get('logged_in'):
        return redirect(url_for('login'))

    error = None
    mensaje = None

    if request.method == 'POST':
        codigo = request.form['codigo']
        url = request.form['url']

        if not codigo or len(codigo) > 20:
            error = "El código debe tener entre 1 y 20 caracteres"

        elif not codigo.isalnum():
            error = "El código solo puede contener letras y números"

        elif len(url) > 2048:
            error = "La dirección es demasiado larga"

        elif not url.startswith(('http://', 'https://')):
            error = "La dirección debe comenzar por http:// o https://"

        else:
            conn = mysql.connect()
            cursor = conn.cursor()

            cursor.execute("SELECT codigo FROM urls WHERE codigo=%s", (codigo,))
            resultado = cursor.fetchone()

            if resultado is None:
                cursor.execute("INSERT INTO urls (codigo, url) VALUES (%s, %s)", (codigo, url))
                conn.commit()
                mensaje = "URL guardada correctamente"
            else:
                error = "El código introducido ya existe"

            cursor.close()
            conn.close()

    return render_template('urls.html', error=error, mensaje=mensaje)

@app.route('/login', methods=['GET', 'POST'])
def login():
	error = None
	if request.method == 'POST':
		if request.form['username'] != app.config['USERNAME']:
			error = 'Invalid username'
		elif request.form['password'] != app.config['PASSWORD']:
			error = 'Invalid password'
		else:
			session['logged_in'] = True
			flash('Has entrado en la sesion')
			return redirect(url_for('sensors'))
	return render_template('login.html', error=error)


@app.route('/logout')
def logout():
	session.pop('logged_in', None)
	flash('Has salido de la sesion')
	return redirect(url_for('main'))


@app.route('/iluminacion')
def iluminacion():
	return render_template('iluminacion.html')
	

@app.route('/setcolor', methods=['GET'])
def setcolor():
	#hueco3 parte 3
	color=request.args.get('color')
	red   = int('0x' + color[1:3], 16)
	green = int('0x'+color[3:5],16)
	blue  = int('0x'+color[5:7],16)
	conn=mysql.connect()
	cursor=conn.cursor()
	cursor.execute ("""INSERT INTO sensors(nombre, valor) values(%s, %s)""", ('red', red))
	cursor.execute ("""INSERT INTO sensors(nombre, valor) values(%s, %s)""", ('green', green))
	cursor.execute ("""INSERT INTO sensors(nombre, valor) values(%s, %s)""", ('blue', blue))
	conn.commit()
	return jsonify({'red': red, 'green': green, 'blue': blue})
if __name__=='__main__':
	with app.test_request_context():
		app.debug = True
		app.run(host ='0.0.0.0')
		
