USE streaming_db;

-- KPIs gerais do streaming
SELECT COUNT(*) AS total_sessoes
FROM sessions;

SELECT SUM(duration_watched) AS tempo_total_consumido
FROM sessions;

SELECT AVG(duration_watched) AS media_tempo_sessao
FROM sessions;

-- Analise dos usuarios

SELECT country, COUNT(*) AS total_usuarios
FROM users
GROUP BY country
ORDER BY total_usuarios DESC;

SELECT AVG(age) AS idade_media
FROM users;

SELECT subscription_status, COUNT(*) AS quantidade
FROM users
GROUP BY subscription_status;

-- Análise de vídeos e gêneros

SELECT v.genre, COUNT(s.session_id) AS total_views
FROM sessions s
JOIN videos v ON s.video_id = v.video_id
GROUP BY v.genre
ORDER BY total_views DESC;

SELECT v.genre, SUM(s.duration_watched) AS tempo_total
FROM sessions s
JOIN videos v ON s.video_id = v.video_id
GROUP BY v.genre
ORDER BY tempo_total DESC;

SELECT v.language_spoken, COUNT(*) AS total_views
FROM videos v
JOIN sessions s ON s.video_id = v.video_id
GROUP BY v.language_spoken;

-- Análise de dispositivos

SELECT d.device_type, COUNT(s.session_id) AS uso
FROM sessions s
JOIN devices d ON s.device_id = d.device_id
GROUP BY d.device_type
ORDER BY uso DESC;

SELECT d.device_type, AVG(s.duration_watched) AS tempo_medio
FROM sessions s
JOIN devices d ON s.device_id = d.device_id
GROUP BY d.device_type
ORDER BY tempo_medio DESC;

-- Qualidade de reprodução e engajamento

SELECT playback_quality, 
       AVG(duration_watched) AS tempo_medio
FROM sessions
GROUP BY playback_quality
ORDER BY tempo_medio DESC;

SELECT v.genre,
       AVG(s.interaction_events) AS media_interacoes
FROM sessions s
JOIN videos v ON s.video_id = v.video_id
GROUP BY v.genre
ORDER BY media_interacoes DESC;

SELECT rating, 
       AVG(duration_watched) AS tempo_medio
FROM sessions
GROUP BY rating
ORDER BY rating;

-- Consultas avançadas

SELECT u.user_id, COUNT(s.session_id) AS total_sessoes, 
       SUM(s.duration_watched) AS tempo_total
FROM users u
JOIN sessions s ON u.user_id = s.user_id
GROUP BY u.user_id
ORDER BY tempo_total DESC
LIMIT 5;

SELECT v.video_id, v.genre,
       AVG(s.rating) AS nota_media,
       AVG(s.interaction_events) AS engajamento_medio
FROM videos v
JOIN sessions s ON v.video_id = s.video_id
GROUP BY v.video_id, v.genre
ORDER BY engajamento_medio DESC, nota_media DESC;

SELECT u.country, d.device_type,
       AVG(s.duration_watched) AS media_tempo
FROM sessions s
JOIN users u ON s.user_id = u.user_id
JOIN devices d ON s.device_id = d.device_id
GROUP BY u.country, d.device_type
ORDER BY u.country, media_tempo DESC;

SELECT u.country, v.genre,
       COUNT(*) AS total
FROM sessions s
JOIN users u ON s.user_id = u.user_id
JOIN videos v ON s.video_id = v.video_id
GROUP BY u.country, v.genre
ORDER BY u.country, total DESC;



