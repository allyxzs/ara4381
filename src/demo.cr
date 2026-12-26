# Command-line demo for ARA 4381 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4381"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4381.summary(lang)
puts Ara4381.privacy_note(lang)
puts
puts "== Ideas =="
Ara4381::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4381.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4381.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4381.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4381::Task.new("venue", true), Ara4381::Task.new("cake")]
guests = [Ara4381::Guest.new("Ana", 1, true), Ara4381::Guest.new("Bob", 1)]
moments = [Ara4381::Moment.new("19:00", "arrival"), Ara4381::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4381.tasks_done(tasks)}/#{tasks.size} (#{Ara4381.progress(Ara4381.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4381.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4381.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4381.budget_share(195.5, guests.size)}"
puts Ara4381.retrospective(moments, lang)
puts Ara4381.welcome("Allyson", lang)
