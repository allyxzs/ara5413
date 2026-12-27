# Command-line demo for ARA 5413 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5413"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5413.summary(lang)
puts Ara5413.privacy_note(lang)
puts
puts "== Ideas =="
Ara5413::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5413.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5413.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5413.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5413::Task.new("venue", true), Ara5413::Task.new("cake")]
guests = [Ara5413::Guest.new("Ana", 1, true), Ara5413::Guest.new("Bob", 1)]
moments = [Ara5413::Moment.new("19:00", "arrival"), Ara5413::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5413.tasks_done(tasks)}/#{tasks.size} (#{Ara5413.progress(Ara5413.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5413.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5413.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5413.budget_share(195.5, guests.size)}"
puts Ara5413.retrospective(moments, lang)
puts Ara5413.welcome("Allyson", lang)
