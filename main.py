import sys
from pathlib import Path
from PySide6.QtCore import QObject, Slot
from PySide6.QtQml import QQmlApplicationEngine
from PySide6.QtWidgets import QApplication, QFileDialog

class Bridge(QObject):
    @Slot(result=str)
    def choose_video(self):
        path,_=QFileDialog.getOpenFileName(None,"Select video","","Videos (*.mp4 *.mov *.avi *.mkv)")
        return path

app=QApplication(sys.argv)
engine=QQmlApplicationEngine()
bridge=Bridge()
engine.rootContext().setContextProperty("bridge",bridge)
base=Path(getattr(sys,"_MEIPASS",Path(__file__).parent))
engine.load(base/"ui"/"Main.qml")
if not engine.rootObjects(): sys.exit(1)
sys.exit(app.exec())
