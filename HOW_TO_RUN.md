# How to Run "Radiant"

Since this is a hybrid Rust + Node.js application, you need both toolchains installed.

## 1. Prerequisites
Ensure you have the following installed on your machine:
*   **Rust**: [Install info](https://www.rust-lang.org/tools/install) (Ensure `cargo` is in your PATH).
    *   *Verify*: `cargo --version`
*   **Node.js**: [Install info](https://nodejs.org/) (LTS version recommended).
    *   *Verify*: `node --version`

## 2. One-Time Setup
My environment has already performed the file scaffolding, but you should run these to ensure dependencies are fresh:

```powershell
# 1. Go to the UI folder
cd ./apps/desktop/ui

# 2. Install JavaScript dependencies
npm install
```

## 3. Running in Development Mode
To start the application with Hot Module Reloading (HMR):

```powershell
# From the UI folder: apps/desktop/ui
npx tauri dev
```

*   This will compile the Rust backend (`radiant-core`, etc.).
*   This will start the Svelte frontend server.
*   The application window should appear.

## 4. Building for Release
To create an optimized executable:

```powershell
# From the UI folder
npx tauri build
```

## 5. Running via Docker (Verified)
If you don't have Rust or Node.js locally, you can use the pre-configured Docker environment:

```powershell
# 1. Build the image (if not already built)
docker build -t radiant-client .

# 2. Run the core engine
docker run --rm radiant-client
```

This will run the headless **Void Engine** inside an isolated container.

## Troubleshooting
*   **"cargo not found"**: Reinstall Rust or add `~/.cargo/bin` to your PATH.
*   **"WebView2 not found"**: On Windows, ensure you have the "Evergreen WebView2 Runtime" installed (standard on Win10/11).
*   **Docker build failure**: Ensure you have enough disk space and a working internet connection for dependency downloads.
