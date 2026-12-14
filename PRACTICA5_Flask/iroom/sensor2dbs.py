#!/usr/bin/python
# -*- coding: utf-8 -*-

import os
import time
import json
import urllib3
import mysql.connector

db = mysql.connector.connect(host = "localhost", user = "adroom", passwd = "adminroom", db = "iroom")

type_sensor = ['temperature', 'humidity', 'light', 'sound', 'motion']
#MEJORA:limitte cada sensor
limite=[21,55,90,70,1]
last_value = [0,0,0,0,0,0,0,0]

#PONER LA IP DE LA MÁQUINA VIRTUAL EN LA QUE ESTÉ CORRIENDO EL EMULADpOR
server = 'http://127.0.0.1:8000/'
#server = 'http://10.0.21.132:8000/'
http = urllib3.PoolManager()
def updateSensor(code):
	value = 0
	try:
		#HUECO 1:leer valor sensor con API REST 
		response=http.request('GET', server+type_sensor[code])
		data=json.loads(response.data)
		value = data[type_sensor[code]]

	except ValueError:
		print ('Error de leer dato de sensor')
	if value != last_value[code]:
		try:
			#HUECO 2:guardar el valor si la base datos cambia
			cursor.execute ("""INSERT INTO sensors(nombre, valor) values(%s, %s)""", (type_sensor[code], value))
			db.commit()
			last_value[code]=value
			print (type_sensor[code] + ': ' + str(value))
			#MEJORA: alerta si el valor supera limite sensor
			if value> limite[code]:
				print('ALERTA: valor de sensor ' + type_sensor[code] +  '= '+ str(value) + ' supera limite:' + str(limite[code]))
				cursor.execute ("""INSERT INTO alertas(nombre, valor, limite) values(%s, %s, %s)""", (type_sensor[code], value, limite[code]))
				db.commit()
		except ValueError:
			print ('Error al insertar en base de datos')

def controlLightColor():
	try:
		cursor.execute ("""SELECT valor FROM sensors WHERE nombre='red' order by time desc""")
		red = int(cursor.fetchone()[0])
		if (red != last_value[5]):
			last_value[5] = red
			print ("red:" + str(red))
			response = http.request('PUT', server+'red/'+str(red))
	except ValueError:
		print ('Error al consultar de base de datos o conectar con iroom')

		#""" PARTE 1: COMPLETAR AQUI EL RESTO DE CÓDIGO PARA PROCESAR EL COLOR VERDE Y AZUL"""
	try:
			cursor.execute ("""SELECT valor FROM sensors WHERE nombre='green' order by time desc""")
			green = int(cursor.fetchone()[0])
			if (green != last_value[6]):
				last_value[6] = green
				print ("green:" + str(green))
				response = http.request('PUT', server+'green/'+str(green))
	except ValueError:
		print ('Error al consultar de base de datos o conectar con iroom')
	try:
			cursor.execute ("""SELECT valor FROM sensors WHERE nombre='blue' order by time desc""")
			blue = int(cursor.fetchone()[0])
			if (blue != last_value[7]):
				last_value[7] = blue
				print ("blue:" + str(blue))
				response = http.request('PUT', server+'blue/'+str(blue))
	except ValueError:
		print ('Error al consultar de base de datos o conectar con iroom')

if __name__ == "__main__":
	cursor=db.cursor(buffered=True)
	cursor.execute ("""DROP table sensors""")
	cursor.execute ("""create table sensors( time TIMESTAMP DEFAULT CURRENT_TIMESTAMP, nombre VARCHAR(15), valor INTEGER)""")
	cursor.execute ("""INSERT INTO sensors(nombre, valor) values(%s, %s)""", ('temperature', 20))
	cursor.execute ("""INSERT INTO sensors(nombre, valor) values(%s, %s)""", ('humidity', 40))
	cursor.execute ("""INSERT INTO sensors(nombre, valor) values(%s, %s)""", ('light', 30))
	cursor.execute ("""INSERT INTO sensors(nombre, valor) values(%s, %s)""", ('sound', 10))
	cursor.execute ("""INSERT INTO sensors(nombre, valor) values(%s, %s)""", ('motion', 0))
	cursor.execute ("""INSERT INTO sensors(nombre, valor) values(%s, %s)""", ('red', 20))
	cursor.execute ("""INSERT INTO sensors(nombre, valor) values(%s, %s)""", ('blue', 20))
	cursor.execute ("""INSERT INTO sensors(nombre, valor) values(%s, %s)""", ('green', 20))
	db.commit()
	print ('Base de datos creada, comienza la consulta de sensores')
	while True:
		for code in range(0, 5):
			updateSensor(code)
			time.sleep(1)
		controlLightColor()
