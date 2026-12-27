# Command-line demo for ARA 5458 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5458"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5458.summary(lang)
puts Ara5458.privacy_note(lang)
puts
puts "== Ideas =="
Ara5458::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5458.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5458.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5458.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5458::Task.new("venue", true), Ara5458::Task.new("cake")]
guests = [Ara5458::Guest.new("Ana", 1, true), Ara5458::Guest.new("Bob", 1)]
moments = [Ara5458::Moment.new("19:00", "arrival"), Ara5458::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5458.tasks_done(tasks)}/#{tasks.size} (#{Ara5458.progress(Ara5458.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5458.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5458.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5458.budget_share(195.5, guests.size)}"
puts Ara5458.retrospective(moments, lang)
puts Ara5458.welcome("Allyson", lang)
