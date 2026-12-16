# 07 · Python, JupyterLab y R

Crea un entorno aislado para análisis de datos. Ejecuta los comandos en orden y detente si alguno falla.

```bash
sudo apt install python3-venv r-base
mkdir -p ~/proyectos/datos
cd ~/proyectos/datos
python3 -m venv .venv
source .venv/bin/activate
python -m pip install jupyterlab pandas matplotlib openpyxl networkx
python -m pip freeze > requirements.txt
python -m jupyterlab
```

En JupyterLab crea un cuaderno Python y prueba el cálculo de una ruta.

```python
import networkx as nx
red = nx.Graph()
red.add_weighted_edges_from([("A","B",3),("B","C",2),("A","C",8)])
print(nx.shortest_path(red,"A","C",weight="weight"))
```

El resultado debe pasar por B. Cierra el servidor con Ctrl + C y confirma. Para volver otro día usa este bloque.

```bash
cd ~/proyectos/datos && source .venv/bin/activate && python -m jupyterlab
```

En otra terminal comprueba R.

```bash
Rscript -e 'print(mean(c(2,4,6)))'
```

El resultado esperado es 4. Mantén privados los enlaces de Jupyter con token.

---

[Índice](README.md) · [Siguiente · QGIS, GDAL y PostGIS](08-geomatica.md)
