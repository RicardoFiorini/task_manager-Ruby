# 📝 Gerenciador de Tarefas CLI em Ruby / Task Manager CLI in Ruby

Um gerenciador de tarefas simples de linha de comando (CLI), desenvolvido em Ruby puro, com persistência local usando JSON.  
A simple command-line (CLI) task manager built in pure Ruby with local JSON storage.

---

## 🌍 Sumário / Table of Contents

- [🚀 Funcionalidades / Features](#-funcionalidades--features)
- [🧠 Tecnologias / Tech Stack](#-tecnologias--tech-stack)
- [📂 Estrutura / Project Structure](#-estrutura--project-structure)
- [⚙️ Como Usar / How to Use](#️-como-usar--how-to-use)
- [📌 Exemplo de Saída / Output Example](#-exemplo-de-saída--output-example)
- [📬 Contribuições / Contributing](#-contribuições--contributing)
- [📄 Licença / License](#-licença--license)

---

## 🚀 Funcionalidades / Features

- ✅ Adicionar nova tarefa / Add new task  
- 📋 Listar todas as tarefas / List all tasks  
- ✔️ Marcar tarefa como concluída / Mark task as completed  
- ❌ Remover tarefa / Delete task  
- 💾 Armazenamento local com `tasks.json` / Local storage with `tasks.json`

---

## 🧠 Tecnologias / Tech Stack

- Ruby puro / Pure Ruby
- Orientação a Objetos (OO) / Object-Oriented Programming (OOP)
- Manipulação de arquivos com `File` / File handling via `File`
- Serialização com `JSON` / JSON serialization
- Entrada de comandos com `ARGV` / Command-line arguments via `ARGV`

---

## 📂 Estrutura / Project Structure

```
task_manager/
├── task_manager.rb   # Script principal / Main CLI logic
├── task.rb           # Classe da tarefa / Task class
└── tasks.json        # Armazenamento / Local task storage
```

---

## ⚙️ Como Usar / How to Use

1. Verifique o Ruby instalado / Check Ruby:
   ```bash
   ruby -v
   ```

2. Clone o repositório / Clone the repository:
   ```bash
   git clone https://github.com/seu-usuario/task_manager.git
   cd task_manager
   ```

3. Execute os comandos / Run commands:

### ➕ Adicionar Tarefa / Add Task
```bash
ruby task_manager.rb add "Estudar Ruby"
```

### 📄 Listar Tarefas / List Tasks
```bash
ruby task_manager.rb list
```

### ✅ Marcar como Concluída / Mark as Completed
```bash
ruby task_manager.rb complete 1
```

### 🗑️ Remover Tarefa / Delete Task
```bash
ruby task_manager.rb delete 1
```

---

## 📌 Exemplo de Saída / Output Example

```
Lista de Tarefas / Task List:
1 - [ ] Estudar Ruby / Study Ruby
2 - [X] Fazer exercícios / Do exercises
```

---

## 📬 Contribuições / Contributing

Sinta-se livre para abrir issues ou pull requests.  
Feel free to open issues or pull requests.

---

## 📄 Licença / License

Distribuído sob a licença MIT. Veja `LICENSE` para mais informações.  
Distributed under the MIT License. See `LICENSE` for details.
