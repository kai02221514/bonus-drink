class BonusDrink
  def self.total_count_for(amount)
    total_drinks = amount # 最終的に飲めるドリンクの総数（最初は購入した本数と同じ）
    empty_bottles = amount # 購入したドリンクをすべて飲んだ後の空き瓶の本数（最初は購入した本数と同じ）

    # 空き瓶が3本以上あり、新しいドリンクをもらえる判定の間、処理を繰り返す
    while empty_bottles >= 3
      new_drinks = empty_bottles / 3 # 交換でもらえるドリンクの本数を計算
      total_drinks += new_drinks # 交換でもらった本数を総数に加算
      empty_bottles = empty_bottles % 3 + new_drinks # 交換で余った空き瓶と、新しく飲んだ分の空き瓶を合算
    end

    total_drinks  # 最終的に飲めるドリンクの総数を返す
  end
end

# bundle exec ruby -r ./bonus_drink -e 'puts BonusDrink.total_count_for(100)'をターミナルで試した結果
# 149
# よって最初に100本購入した場合、トータルで149本のドリンクを飲むことができる。