# Command-line demo for ARA 4115 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4115"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4115.summary(lang)
puts Ara4115.privacy_note(lang)
puts
puts "== Ideas =="
Ara4115::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4115.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4115.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4115.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4115::Task.new("venue", true), Ara4115::Task.new("cake")]
guests = [Ara4115::Guest.new("Ana", 1, true), Ara4115::Guest.new("Bob", 1)]
moments = [Ara4115::Moment.new("19:00", "arrival"), Ara4115::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4115.tasks_done(tasks)}/#{tasks.size} (#{Ara4115.progress(Ara4115.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4115.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4115.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4115.budget_share(195.5, guests.size)}"
puts Ara4115.retrospective(moments, lang)
puts Ara4115.welcome("Allyson", lang)
