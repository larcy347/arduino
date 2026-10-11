# Pool Alarm Project Website

This folder contains the website, the Python server, both MakeCode programs,
and the 3D-printable enclosure files.

## Run locally

1. Install Python 3 if it is not already installed.
2. Open a terminal in this folder.
3. Run `python app.py`.
4. Open `http://127.0.0.1:8000/` in a browser.
5. Press `Ctrl+C` in the terminal to stop the server.

The server uses only Python's standard library; no pip packages are needed.
If port 8000 is already in use, run `python app.py --port 8080`.

## Website files

- `index.html` contains the interactive 3D viewer, wiring schematic, and code.
- The STL models load automatically when served through `app.py`.
- `PoolAlarmTransmitter.ts` and `PoolAlarmReceiver.ts` are the MakeCode programs.
- `PoolAlarmFloat.scad` is the editable enclosure source.
- The electronics STL is a visual mockup for the 3D viewer, not a part to print.

For public hosting, these static files can also be uploaded to a static website
host; the Python server is only needed for local preview or a Python-based host.

This is an educational prototype, not a certified pool-safety device.
