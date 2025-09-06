<?php
// === Настройки ===
// Скрытый токен (не публикуйте его)
$botToken = '7781928414:AAEGJH_gMBE8smdUFq8Uu4c8t29TVDHKyIc';
// Администратор: указываем числовой ID группы/чата
$adminChatId = -4656324747; // <-- ВАШ chat_id

// Функция для отправки сообщения через Telegram API
function sendTelegramMessage($chatId, $text, $botToken) {
    $url = "https://api.telegram.org/bot$botToken/sendMessage";
    $post_fields = [
        'chat_id'    => $chatId,
        'text'       => $text,
        'parse_mode' => 'HTML'
    ];
    $ch = curl_init(); 
    curl_setopt($ch, CURLOPT_HTTPHEADER, ["Content-Type:multipart/form-data"]);
    curl_setopt($ch, CURLOPT_URL, $url); 
    curl_setopt($ch, CURLOPT_RETURNTRANSFER, 1); 
    curl_setopt($ch, CURLOPT_POSTFIELDS, $post_fields); 
    $output = curl_exec($ch);
    curl_close($ch);
    return $output;
}

// Если запрос пришёл с сайта (например, при отправке заявки)
if ($_SERVER['REQUEST_METHOD'] === 'POST' && isset($_POST['source']) && $_POST['source'] === 'website_form') {
    // Извлекаем данные формы
    $name    = htmlspecialchars(trim($_POST['fname'] ?? ''));
    $phone   = htmlspecialchars(trim($_POST['phone'] ?? ''));
    $message = htmlspecialchars(trim($_POST['message'] ?? ''));
    
    // Формируем текст сообщения
    $text = "Новая заявка с сайта:\n\n";
    $text .= "Имя: <b>$name</b>\n";
    $text .= "Телефон: <b>$phone</b>\n";
    $text .= "Сообщение: <b>$message</b>";

    // Отправляем сообщение в группу/чат
    sendTelegramMessage($adminChatId, $text, $botToken);
    
    // Возвращаем ответ (JSON)
    header('Content-Type: application/json');
    echo json_encode(['status' => 'ok']);
    exit;
}

// Если запрос пришёл от Telegram (обновление от бота)
$content = file_get_contents("php://input");
$update = json_decode($content, true);
if (!$update) {
    exit;
}

// Обработка входящего сообщения от пользователя боту
if (isset($update['message'])) {
    $message = $update['message'];
    // Получаем данные отправителя
    $userName = '';
    if (isset($message['from']['username'])) {
        $userName = '@' . $message['from']['username'];
    } else {
        $userName = $message['from']['first_name'] . (isset($message['from']['last_name']) ? " " . $message['from']['last_name'] : "");
    }
    
    // Формируем уведомление админу с ссылкой на чат с пользователем
    $userChatId = $message['chat']['id'];
    $text = "Новое сообщение от пользователя <b>$userName</b>.\n";
    $text .= "Чтобы ответить, перейдите в чат: <a href=\"https://t.me/Vitalum_manager_bot?start=$userChatId\">Открыть чат</a>";
    
    // Отправляем уведомление (тоже в вашу группу)
    sendTelegramMessage($adminChatId, $text, $botToken);
}

// Обязательно возвращаем ответ (200 OK)
http_response_code(200);
echo 'OK';
?>
