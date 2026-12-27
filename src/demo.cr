# Command-line demo for ARA 5250 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5250"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5250.summary(lang)
puts Ara5250.privacy_note(lang)
puts
puts "== Ideas =="
Ara5250::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5250.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5250.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5250.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5250::Task.new("venue", true), Ara5250::Task.new("cake")]
guests = [Ara5250::Guest.new("Ana", 1, true), Ara5250::Guest.new("Bob", 1)]
moments = [Ara5250::Moment.new("19:00", "arrival"), Ara5250::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5250.tasks_done(tasks)}/#{tasks.size} (#{Ara5250.progress(Ara5250.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5250.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5250.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5250.budget_share(195.5, guests.size)}"
puts Ara5250.retrospective(moments, lang)
puts Ara5250.welcome("Allyson", lang)
