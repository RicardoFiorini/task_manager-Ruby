require 'json'
require_relative 'task'

class TaskManager
  FILE_PATH = 'tasks.json'.freeze

  def initialize
    @tasks = load_tasks
  end

  def list_tasks
    if @tasks.empty?
      puts 'Nenhuma tarefa encontrada.'
    else
      puts "Lista de Tarefas:"
      @tasks.each do |task|
        status = task.completed ? '[X]' : '[ ]'
        puts "#{task.id} - #{status} #{task.title}"
      end
    end
  end

  def add_task(title)
    id = (@tasks.map(&:id).max || 0) + 1
    task = Task.new(id: id, title: title)
    @tasks << task
    save_tasks
    puts "Tarefa adicionada com sucesso: #{title}"
  end

  def complete_task(id)
    task = @tasks.find { |t| t.id == id }
    if task
      task.completed = true
      save_tasks
      puts "Tarefa ##{id} marcada como concluída."
    else
      puts "Tarefa com ID #{id} não encontrada."
    end
  end

  def delete_task(id)
    before_count = @tasks.size
    @tasks.reject! { |t| t.id == id }
    if before_count == @tasks.size
      puts "Tarefa com ID #{id} não encontrada."
    else
      save_tasks
      puts "Tarefa ##{id} removida com sucesso."
    end
  end

  private

  def load_tasks
    return [] unless File.exist?(FILE_PATH)

    file_content = File.read(FILE_PATH)
    return [] if file_content.strip.empty?

    json = JSON.parse(file_content)
    json.map { |task_hash| Task.from_hash(task_hash) }
  rescue JSON::ParserError
    puts "Erro ao carregar o arquivo JSON."
    []
  end

  def save_tasks
    json = @tasks.map(&:to_hash)
    File.write(FILE_PATH, JSON.pretty_generate(json))
  end
end

# CLI
manager = TaskManager.new
command = ARGV[0]

case command
when 'add'
  title = ARGV[1..].join(' ')
  if title.strip.empty?
    puts "Uso: ruby task_manager.rb add \"Título da Tarefa\""
  else
    manager.add_task(title)
  end
when 'list'
  manager.list_tasks
when 'complete'
  id = ARGV[1].to_i
  manager.complete_task(id)
when 'delete'
  id = ARGV[1].to_i
  manager.delete_task(id)
else
  puts <<~HELP
    Comandos disponíveis:
      add "tarefa"     - Adiciona uma nova tarefa
      list             - Lista todas as tarefas
      complete ID      - Marca tarefa como concluída
      delete ID        - Remove uma tarefa

    Exemplo de uso:
      ruby task_manager.rb add "Comprar pão"
      ruby task_manager.rb list
      ruby task_manager.rb complete 1
      ruby task_manager.rb delete 2
  HELP
end
