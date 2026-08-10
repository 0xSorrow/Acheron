# Acheron Framework

A professional, low-overhead post-exploitation and adversarial simulation framework. Acheron utilizes a multi-threaded, asynchronous Python listening engine coupled with an independent, template-driven native Windows C++ endpoint agent communicating over a structured, validated binary layer.

---

## 📊 Project Metadata & Tooling

[![Language: C++](https://shields.io)](https://cppreference.com)
[![Language: Python](https://shields.io)](https://python.org)
[![Platform: Windows Target](https://shields.io)](https://microsoft.com)
[![License: MIT](https://shields.io)](LICENSE)

---

## 🧬 Framework Architecture

Acheron decouples compilation orchestration from tracking networks. The ecosystem is explicitly divided into three standalone, independent vectors:

```text
       [ Operator CLI Terminal ]
                   │
                   ▼
  ┌─────────────────────────────────┐
  │      Acheron Python C2 Server   │ ◄─── [ Read: config.json ]
  └─────────────────────────────────┘
                   ▲
                   │  (Custom Binary Protocol)
                   │  (Opcodes: 100, 101, 102)
                   ▼
  ┌─────────────────────────────────┐
  │     Native Windows C++ Agent    │ ◄─── [ Generated via generator.cpp ]
  └─────────────────────────────────┘
```

1. **The Management Server (`server.py`)**: An asynchronous, multi-threaded interface engine that provisions active socket ports, enforces network connection bounds, validates transaction tokens, and routes tasks to single-tenant channels.
2. **The Source Compiler (`generator.cpp`)**: A standalone standard compliance configuration tool. It parses operator properties directly from environmental targets to output optimized, custom C++ source payloads.
3. **The Data Matrix Layout (`config.json`)**: Encapsulates unique global variables, static listener strings, session keys, and verification parameters.

---

## 🛠️ Workspace Anatomy

Below is the directory architecture for the Acheron framework:

* `config.json` — Operational property arrays defining transport and verification markers.
* `server.py` — Multi-threaded network socket engine and operator interaction terminal interface.
* `generator.cpp` — Dynamic text-stream parsing application used to configure specific endpoint payloads.
* `start_c2.sh` — Bash automation handler checking workspace parameters prior to core instantiation.
* `requirements.txt` — Environment locking index for external Python parsing libraries.
* `PROTOCOL.md` — Detailed protocol mapping document logging payload byte offsets and transaction codes.
* `LICENSE` — Open-source MIT software permission metrics file.

---

## ⚙️ Compilation & Deployment Instructions

Follow these instructions to establish the tracking listener environment and securely compile customized binaries for target testing.

### Prerequisites & Dependencies

Before executing the toolchains, guarantee your underlying environment houses the required compilation platforms.

#### Linux / Debian Operations
```bash
sudo apt update && sudo apt install -y build-essential mingw-w64 python3 python3-pip
```

#### Windows / Development Environments
* Install [Visual Studio Toolsets](https://microsoft.com) matching C++17 Desktop Compilation standards.
* Install Python 3.10+ and add executable path targets to your Environment Variables.

---

### Step 1: Establish Environment Profiles
Open your `config.json` file to establish your exact listener destinations, monitoring ports, and network validation metrics:

```json
{
  "network": {
    "listener_host": "0.0.0.0",
    "agent_target_host": "127.0.0.1",
    "port": 4444
  },
  "security": {
    "session_token_id": 994821
  }
}
```

### Step 2: Initialize the Control Post
Execute the bootstrap shell routine to clean local state interfaces and host the socket management framework:

```bash
chmod +x start_c2.sh
./start_c2.sh
```
Upon verification, the system will output operational properties and lock focus onto the `Acheron-Shell>` administrative panel.

### Step 3: Compile and Cross-Compile the Endpoint Target
To keep tracking operations discrete and platform-independent, compile your `generator.cpp` locally. Use it to construct specialized client files, then cross-compile the results for Windows execution.

```bash
# 1. Compile the framework generator utility
g++ -std=c++17 generator.cpp -o generator

# 2. Run the application to prompt and generate your dedicated code
./generator

# 3. Cross-compile the generated C++ code into an optimized Windows binary
x86_64-w64-mingw32-g++ acheron_agent.cpp -o acheron_agent.exe -lws2_32 -s -O3 -mwindows
```
#### Compiler Flag Specifications:
* `-std=c++17`: Formats compilation constraints to match structural modern standard types.
* `-lws2_32`: Binds the compiled binary against the native Windows Sockets 2 network kernel library.
* `-s`: Strips internal symbol layouts, debugging tables, and trace indices to ensure minimal footprint.
* `-O3`: Instructs the optimization layer to maximize code loop performance.
* `-mwindows`: Completely detaches the application from standard terminal window allocations, allowing it to run natively in the background.

---

## 🛰️ Operational Console Syntax Matrix

Once the agent executes on the testing device, it contacts the network, matches tokens, and updates status indicators. Use the following interactive directives from your terminal:

* **`help`** — Review the active terminal commands interface mapping matrix.
* **`info`** — Instructs the remote thread runner to capture machine identification variables and host information.
* **`exec <system_command>`** — Instructs the target machine to launch an anonymous Win32 sub-process channel to execute the specified shell parameters.
* **`exit`** — Triggers programmatic session termination, clearing open sockets and dropping runtime memory allocations safely.

---

## ⚖️ Ethical Use & Disclaimer
Acheron is developed exclusively for legitimate security research, formal professional security assessments, educational tracking analysis, and authorized red-teaming engagements. Testing targets must be fully owned or explicitly governed by signed, written authorization prior to tool execution. Unauthorized use across public infrastructure is strictly prohibited.
