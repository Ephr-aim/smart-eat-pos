const { app, BrowserWindow, shell } = require('electron');
const { spawn } = require('child_process');
const path = require('path');
const fs = require('fs');
const http = require('http');

let mainWindow;
let serverProcess;
let isQuitting = false;

// Get the path to Node.js executable
function getNodePath() {
    // In production, Node.js is bundled
    if (app.isPackaged) {
        // For Windows
        const nodeExe = path.join(process.resourcesPath, "app", "node-win", "node.exe");
        if (fs.existsSync(nodeExe)) {
            return nodeExe;
        }
        // Alternative location
        return 'node';
    }
    // Development
    return 'node';
}

// Get the server path
function getServerPath() {
    if (app.isPackaged) {
        return path.join(process.resourcesPath, 'app', 'src', 'server.js');
    }
    return path.join(__dirname, 'src', 'server.js');
}

// Check if server is running
function isServerRunning() {
    return new Promise((resolve) => {
        const req = http.get('http://localhost:3000', (res) => {
            resolve(true);
        });
        req.on('error', () => {
            resolve(false);
        });
        req.setTimeout(2000, () => {
            req.destroy();
            resolve(false);
        });
    });
}

// Start the Node.js server
function startServer() {
    return new Promise((resolve, reject) => {
        const nodePath = getNodePath();
        const serverPath = getServerPath();
        
        console.log('Node path:', nodePath);
        console.log('Server path:', serverPath);
        
        serverProcess = spawn(nodePath, [serverPath], {
            cwd: app.isPackaged ? path.dirname(serverPath) : __dirname,
            stdio: 'pipe',
            shell: "C:\\Windows\\System32\\cmd.exe",
            env: { ...process.env, NODE_ENV: 'production' }
        });

        serverProcess.stdout.on('data', (data) => {
            console.log(`Server: ${data}`);
            if (data.toString().includes('Server running')) {
                resolve(true);
            }
        });

        serverProcess.stderr.on('data', (data) => {
            console.error(`Server error: ${data}`);
        });

        serverProcess.on('error', (err) => {
            console.error('Failed to start server:', err);
            reject(err);
        });

        // Timeout after 15 seconds
        setTimeout(() => resolve(true), 15000);
    });
}

// Create the main window
function createWindow() {
    mainWindow = new BrowserWindow({
        width: 1400,
        height: 900,
        minWidth: 1024,
        minHeight: 768,
        icon: path.join(__dirname, 'public', 'favicon.ico'),
        webPreferences: {
            nodeIntegration: false,
            contextIsolation: true
        },
        titleBarStyle: 'default',
        backgroundColor: '#667eea',
        show: false
    });

    // Load the waiter login page
    mainWindow.loadURL('http://localhost:3000/waiter-login.html');

    mainWindow.once('ready-to-show', () => {
        mainWindow.show();
    });

    mainWindow.webContents.setWindowOpenHandler(({ url }) => {
        shell.openExternal(url);
        return { action: 'deny' };
    });

    mainWindow.on('closed', () => {
        mainWindow = null;
    });
}

// Application ready
app.whenReady().then(async () => {
    // Check if server is running
    const running = await isServerRunning();

    if (!running) {
        console.log('Starting server...');
        await startServer();
    }

    createWindow();
});

app.on('window-all-closed', () => {
    if (process.platform !== 'darwin') {
        if (serverProcess) {
            serverProcess.kill();
        }
        app.quit();
    }
});

app.on('activate', () => {
    if (mainWindow === null) {
        createWindow();
    }
});

app.on('before-quit', () => {
    isQuitting = true;
    if (serverProcess) {
        serverProcess.kill();
    }
});
