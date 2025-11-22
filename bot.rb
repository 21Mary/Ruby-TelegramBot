require 'telegram/bot'

token = ENV['BOT_TOKEN']

Telegram::Bot::Client.run(token) do |bot|
  bot.listen do |message|
    
    case message.text
    when '/start'
      # Вітальне повідомлення
      bot.api.send_message(
        chat_id: message.chat.id,
        text: "Привіт, #{message.from.first_name}! Я ехо-бот. Напиши щось — і я повторю!"
      )
    else
      # Ехо-відповідь на будь-яке повідомлення
      bot.api.send_message(
        chat_id: message.chat.id,
        text: "#{message.text}"
      )
    end

  end
end
