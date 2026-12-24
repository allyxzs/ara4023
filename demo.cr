# Command-line demo for ARA 4023 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4023"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4023.summary(lang)
puts Ara4023.privacy_note(lang)
puts
puts "== Ideas =="
Ara4023::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4023.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4023.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4023.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4023::Task.new("venue", true), Ara4023::Task.new("cake")]
guests = [Ara4023::Guest.new("Ana", 1, true), Ara4023::Guest.new("Bob", 1)]
moments = [Ara4023::Moment.new("19:00", "arrival"), Ara4023::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4023.tasks_done(tasks)}/#{tasks.size} (#{Ara4023.progress(Ara4023.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4023.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4023.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4023.budget_share(195.5, guests.size)}"
puts Ara4023.retrospective(moments, lang)
puts Ara4023.welcome("Allyson", lang)
