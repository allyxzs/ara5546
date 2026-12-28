# Command-line demo for ARA 5546 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5546"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5546.summary(lang)
puts Ara5546.privacy_note(lang)
puts
puts "== Ideas =="
Ara5546::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5546.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5546.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5546.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5546::Task.new("venue", true), Ara5546::Task.new("cake")]
guests = [Ara5546::Guest.new("Ana", 1, true), Ara5546::Guest.new("Bob", 1)]
moments = [Ara5546::Moment.new("19:00", "arrival"), Ara5546::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5546.tasks_done(tasks)}/#{tasks.size} (#{Ara5546.progress(Ara5546.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5546.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5546.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5546.budget_share(195.5, guests.size)}"
puts Ara5546.retrospective(moments, lang)
puts Ara5546.welcome("Allyson", lang)
