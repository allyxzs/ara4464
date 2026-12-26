# Command-line demo for ARA 4464 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4464"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4464.summary(lang)
puts Ara4464.privacy_note(lang)
puts
puts "== Ideas =="
Ara4464::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4464.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4464.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4464.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4464::Task.new("venue", true), Ara4464::Task.new("cake")]
guests = [Ara4464::Guest.new("Ana", 1, true), Ara4464::Guest.new("Bob", 1)]
moments = [Ara4464::Moment.new("19:00", "arrival"), Ara4464::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4464.tasks_done(tasks)}/#{tasks.size} (#{Ara4464.progress(Ara4464.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4464.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4464.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4464.budget_share(195.5, guests.size)}"
puts Ara4464.retrospective(moments, lang)
puts Ara4464.welcome("Allyson", lang)
