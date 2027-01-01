import subprocess,time,os,json,tempfile,ctypes,base64,mss,cv2,numpy as np,threading,http.server
from ctypes import wintypes as W
H=b'<!doctype html><html><head><meta name="theme-color" content="#1B1622"><title>Draftor</title></head><body style="background:#1B1622;color:#fff"><h1>hola</h1></body></html>'
class S(http.server.BaseHTTPRequestHandler):
    def do_GET(s): s.send_response(200);s.send_header('Content-Type','text/html');s.end_headers();s.wfile.write(H)
    def log_message(s,*a):pass
threading.Thread(target=http.server.HTTPServer(('127.0.0.1',8123),S).serve_forever,daemon=True).start()
E=r'C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe';U=ctypes.windll.user32;D=ctypes.windll.dwmapi
color=0x22161B # BGR de #1B1622
def prueba(n,args,pref=None,dwm=False):
    d=tempfile.mkdtemp()
    if pref:
        os.makedirs(d+'/Default');json.dump(pref,open(d+'/Default/Preferences','w'))
    subprocess.Popen([E,'--app=http://127.0.0.1:8123/','--user-data-dir='+d,'--window-size=700,200','--window-position=50,50','--no-first-run',*args])
    time.sleep(9);l=[]
    @ctypes.WINFUNCTYPE(W.BOOL,W.HWND,W.LPARAM)
    def f(h,_):
        t=ctypes.create_unicode_buffer(99);U.GetWindowTextW(h,t,99)
        if U.IsWindowVisible(h) and 'Draftor' in t.value:l.append(h)
        return True
    U.EnumWindows(f,0)
    if dwm and l:
        c=ctypes.c_int(color);o=ctypes.c_int(1);print('dwm',D.DwmSetWindowAttribute(l[0],35,ctypes.byref(c),4),D.DwmSetWindowAttribute(l[0],20,ctypes.byref(o),4))
    time.sleep(2)
    with mss.mss() as s:i=np.array(s.grab({'left':50,'top':50,'width':700,'height':120}))[:,:,:3]
    print(n,len(l),'barra RGB',i[16,350][::-1],'pagina',i[100,600][::-1]);print('@'+n+'@'+base64.b64encode(cv2.imencode('.jpg',i)[1]).decode(),flush=True)
    subprocess.run('taskkill /F /IM msedge.exe',capture_output=True);time.sleep(2)
th={'browser':{'theme':{'color_scheme':2,'color_scheme2':2,'user_color':-14936542,'user_color2':-14936542,'color_variant2':1}},'extensions':{'theme':{'system_theme':0}}}
prueba('nada',[]);prueba('dwm',[],None,True);prueba('oscuro',['--force-dark-mode']);prueba('oscurodwm',['--force-dark-mode'],None,True);prueba('tema',[],th);prueba('modo',['--enable-features=WebAppEnableDarkMode','--force-dark-mode'],th)
