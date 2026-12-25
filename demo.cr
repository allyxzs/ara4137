# Command-line demo for ARA 4137 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4137"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4137.summary(lang)
puts Ara4137.privacy_note(lang)
puts
puts "== Ideas =="
Ara4137::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4137.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4137.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4137.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4137::Task.new("venue", true), Ara4137::Task.new("cake")]
guests = [Ara4137::Guest.new("Ana", 1, true), Ara4137::Guest.new("Bob", 1)]
moments = [Ara4137::Moment.new("19:00", "arrival"), Ara4137::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4137.tasks_done(tasks)}/#{tasks.size} (#{Ara4137.progress(Ara4137.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4137.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4137.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4137.budget_share(195.5, guests.size)}"
puts Ara4137.retrospective(moments, lang)
puts Ara4137.welcome("Allyson", lang)
