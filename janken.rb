loop do
  puts "じゃんけん..."

  janken_result = ""
  shout = "ホイ！"

  loop do
    puts "0（グー）1（チョキ）2（パー）3（戦わない）"

    input_str = gets.chomp

    while !["0", "1", "2", "3"].include?(input_str)
      puts "0~3の数字を入力してください"
      puts "0（グー）1（チョキ）2（パー）3（戦わない）"
      input_str = gets.chomp
    end

    player_hand = input_str.to_i

    if player_hand == 3
      puts "じゃんけん終了！またね！"
      exit
    end

    cpu_hand = rand(3)
    jankens = ["グー", "チョキ", "パー"]

    puts shout
    puts "-----------------"
    puts "あなた：#{jankens[player_hand]}を出しました"
    puts "相手：#{jankens[cpu_hand]}を出しました"
    puts "-----------------"

    case [player_hand, cpu_hand]
    when [0, 0], [1, 1], [2, 2]
      puts "あいこで..."
      shout = "ショ！"

    when [0, 1], [1, 2], [2, 0]
      janken_result = "win"
      break

    when [0, 2], [1, 0], [2, 1]
      janken_result = "lose"
      break
    end
  end

  puts "あっち向いて〜"
  puts "0（上）1（下）2（左）3（右）"

  input_direction = gets.chomp

  while !["0", "1", "2", "3"].include?(input_direction)
    puts "0~3の数字を入力してください"
    puts "0（上）1（下）2（左）3（右）"
    input_direction = gets.chomp
  end

  player_direction = input_direction.to_i

  cpu_direction = rand(4)
  directions = ["上", "下", "左", "右"]

  puts "ホイ！"
  puts "-----------------"
  puts "あなた：#{directions[player_direction]}"
  puts "相手：#{directions[cpu_direction]}"
  puts "-----------------"

  if player_direction == cpu_direction
    if janken_result == "win"
      puts "祝！あなたの勝ちです！"
      break
    else
      puts "残念...あなたの負けです..."
      break
    end
  else

  end
end
