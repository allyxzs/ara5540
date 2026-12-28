# Command-line demo for ARA 5540 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5540"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5540.summary(lang)
puts Ara5540.privacy_note(lang)
puts
puts "== Ideas =="
Ara5540::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5540.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5540.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5540.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5540::Task.new("venue", true), Ara5540::Task.new("cake")]
guests = [Ara5540::Guest.new("Ana", 1, true), Ara5540::Guest.new("Bob", 1)]
moments = [Ara5540::Moment.new("19:00", "arrival"), Ara5540::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5540.tasks_done(tasks)}/#{tasks.size} (#{Ara5540.progress(Ara5540.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5540.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5540.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5540.budget_share(195.5, guests.size)}"
puts Ara5540.retrospective(moments, lang)
puts Ara5540.welcome("Allyson", lang)
