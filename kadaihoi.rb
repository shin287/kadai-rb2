hand=["グー","チョキ","パー"]
direction=["上","下","左","右"]

loop do
  puts "じゃんけん…"
  puts "0(グー)1(チョキ)2(パー)3(戦わない)"

  player_hand=gets.to_i

  if player_hand<0 || player_hand>3
    puts "0~3の数字を入力してください"
    next
  end

  if player_hand==3
    puts "終了します"
    break
  end

  com_hand=rand(3)

  puts "ホイ！"
  puts "--------------------------------------"
  puts "あなた：#{hand[player_hand]}を出しました"
  puts "相手：#{hand[com_hand]}を出しました"
  puts "--------------------------------------"

  if player_hand == com_hand
    puts "あいこです。もう一度じゃんけんです。"
    next
  end

  if (player_hand==0 && com_hand==1) ||
     (player_hand==1 && com_hand==2) ||
     (player_hand==2 && com_hand==0)

     puts "あっち向いて～"
     puts "0(上)1(下)2(左)3(右)"
     player_direction=gets.to_i

     if player_direction<0 || player_direction>3
      puts "0~3の数字を入力してください"
      next
     end
    
    com_direction=rand(4)

    puts "ホイ！"
    puts "--------------------------------------"
    puts "あなた：#{direction[player_direction]}"
    puts "相手：#{direction[com_direction]}"
    puts "--------------------------------------"

    if player_direction==com_direction
      puts "あなたの勝ちです！"
      break
    else
      puts "決着がつきませんでした。もう一度じゃんけんです。"
    end

  else
    puts "あっち向いて～"
    puts "0(上)1(下)2(左)3(右)"
    player_direction=gets.to_i

    if player_direction<0 || player_direction>3
      puts "0~3の数字を入力してください"
      next
    end

    com_direction=rand(4)

    puts "ホイ！"
    puts "--------------------------------------"
    puts "あなた：#{direction[player_direction]}"
    puts "相手：#{direction[com_direction]}"
    puts "--------------------------------------"

    if player_direction==com_direction
      puts "相手の勝ちです！"
      break
    else
      puts "決着がつきませんでした。もう一度じゃんけんです。"
    end
  end
end