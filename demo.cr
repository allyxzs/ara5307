# Command-line demo for ARA 5307 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5307"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5307.summary(lang)
puts Ara5307.privacy_note(lang)
puts
puts "== Ideas =="
Ara5307::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5307.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5307.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5307.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5307::Task.new("venue", true), Ara5307::Task.new("cake")]
guests = [Ara5307::Guest.new("Ana", 1, true), Ara5307::Guest.new("Bob", 1)]
moments = [Ara5307::Moment.new("19:00", "arrival"), Ara5307::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5307.tasks_done(tasks)}/#{tasks.size} (#{Ara5307.progress(Ara5307.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5307.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5307.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5307.budget_share(195.5, guests.size)}"
puts Ara5307.retrospective(moments, lang)
puts Ara5307.welcome("Allyson", lang)
