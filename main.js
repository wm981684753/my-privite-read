const { app, BrowserWindow, ipcMain, screen, globalShortcut } = require('electron');
const path = require('path');

let mainWindow;
let autoHideEnabled = false;
let mouseCheckInterval = null;

function createWindow() {
  mainWindow = new BrowserWindow({
    width: 1000,
    height: 700,
    minWidth: 300,
    minHeight: 200,
    transparent: true,
    frame: true,
    titleBarStyle: 'hiddenInset',
    alwaysOnTop: false,
    webPreferences: {
      nodeIntegration: true,
      contextIsolation: false,
      webviewTag: true
    }
  });

  mainWindow.loadFile('index.html');
  
  // 注册老板键
  registerBossKey();
  
  // 监听透明度变化
  ipcMain.on('set-opacity', (event, opacity) => {
    mainWindow.setOpacity(opacity);
  });

  // 监听自动隐藏开关
  ipcMain.on('toggle-auto-hide', (event, enabled) => {
    autoHideEnabled = enabled;
    
    if (enabled) {
      startMouseTracking();
    } else {
      stopMouseTracking();
      mainWindow.show();
    }
  });

  // 监听置顶开关
  ipcMain.on('toggle-always-on-top', (event, enabled) => {
    mainWindow.setAlwaysOnTop(enabled);
  });
}

function registerBossKey() {
  // 注册老板键 Control+Space
  globalShortcut.register('Control+Space', () => {
    if (mainWindow.isVisible()) {
      mainWindow.hide();
    } else {
      mainWindow.show();
      mainWindow.focus();
    }
  });
}

function startMouseTracking() {
  if (mouseCheckInterval) return;
  
  mouseCheckInterval = setInterval(() => {
    if (!autoHideEnabled || !mainWindow) return;
    
    const mousePos = screen.getCursorScreenPoint();
    const windowBounds = mainWindow.getBounds();
    
    const isMouseInWindow = 
      mousePos.x >= windowBounds.x &&
      mousePos.x <= windowBounds.x + windowBounds.width &&
      mousePos.y >= windowBounds.y &&
      mousePos.y <= windowBounds.y + windowBounds.height;
    
    if (isMouseInWindow) {
      if (!mainWindow.isVisible()) {
        mainWindow.show();
      }
    } else {
      if (mainWindow.isVisible()) {
        mainWindow.hide();
      }
    }
  }, 100);
}

function stopMouseTracking() {
  if (mouseCheckInterval) {
    clearInterval(mouseCheckInterval);
    mouseCheckInterval = null;
  }
}

app.whenReady().then(createWindow);

app.on('window-all-closed', () => {
  stopMouseTracking();
  globalShortcut.unregisterAll();
  if (process.platform !== 'darwin') {
    app.quit();
  }
});

app.on('activate', () => {
  if (BrowserWindow.getAllWindows().length === 0) {
    createWindow();
  }
});

app.on('before-quit', () => {
  stopMouseTracking();
  globalShortcut.unregisterAll();
});

app.on('will-quit', () => {
  globalShortcut.unregisterAll();
});
