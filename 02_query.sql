
select id_artista, nome, cognome, tipo
    -> from artisti
    -> where paese= 'italia';
+------------+---------+---------+---------+
| id_artista | nome    | cognome | tipo    |
+------------+---------+---------+---------+
|          1 | Marco   | Rossi   | Solista |
|          2 | Luca    | Bianchi | Solista |
|          3 | Anna    | Verdi   | Solista |
|          4 | Sara    | Neri    | Solista |
|          5 | Paolo   | Conti   | Solista |
|          6 | Lorenzo | Ferri   | Solista |
|          7 | Giulia  | Romano  | Solista |
|          8 | Michele | Gallo   | Solista |
|         19 | Golden  | Band    | Band    |
|         20 | Chiara  | Leone   | Solista |
+------------+---------+---------+---------+


select  id_artista, nome, cognome, tipo
    -> from artisti
    -> where paese='italia' and tipo= 'band';
+------------+--------+---------+------+
| id_artista | nome   | cognome | tipo |
+------------+--------+---------+------+
|         19 | Golden | Band    | Band |
+------------+--------+---------+------+


SELECT
    ->     a.nome AS nome_artista,
    ->     a.cognome AS cognome_artista,
    ->     b.titolo AS titolo_brano,
    ->     p.ruolo
    -> FROM
    ->     Partecipa p
    -> JOIN ARTISTI a ON p.id_artista = a.id_artista
    -> JOIN BRANI b ON p.id_brano = b.id_brano
    -> ORDER BY a.id_artista;
+--------------+-----------------+------------------+-------------+
| nome_artista | cognome_artista | titolo_brano     | ruolo       |
+--------------+-----------------+------------------+-------------+
| Marco        | Rossi           | Vivere la notte  | Cantante    |
| Marco        | Rossi           | Sogni lontani    | Cantante    |
| Luca         | Bianchi         | Rock On          | Chitarrista |
| Anna         | Verdi           | Paradise         | Cantante    |
| Sara         | Neri            | Soul Fire        | Cantante    |
| Paolo        | Conti           | Summer Love      | Cantante    |
| Lorenzo      | Ferri           | Italian Voices   | Cantante    |
| Giulia       | Romano          | Urban Groove     | Cantante    |
| Michele      | Gallo           | Classical Mood   | Pianista    |
| DJ           | Max             | Night DJ         | DJ          |
| DJ           | Star            | New Wave         | DJ          |
| DJ           | Wave            | Electronic Dream | DJ          |
| The          | Sound Waves     | Rock On          | Band        |
| Blue         | Notes           | Blue Sky         | Band        |
| RockStars    | -               | Indie Love       | Band        |
| Electro      | Beats           | Electro Beat     | Band        |
| The          | Rebels          | Summer Love      | Band        |
| Soul         | Voices          | Motown Soul      | Band        |
| Indie        | Dreams          | Indie Night      | Band        |
| Golden       | Band            | Electronic Dream | DJ          |
| Chiara       | Leone           | Pop Star         | Cantante    |
+--------------+-----------------+------------------+-------------+

SELECT
    ->     b.titolo AS titolo_brano,
    ->     al.titolo AS titolo_album,
    ->     c.nome AS casa_produttrice
    -> FROM
    ->     BRANI b
    -> JOIN ALBUM al ON b.id_album = al.id_album
    -> JOIN CASE_PRODUTTRICI c ON al.id_casa = c.id_casa
    -> ORDER BY b.id_brano;
+------------------+------------------+------------------+
| titolo_brano     | titolo_album     | casa_produttrice |
+------------------+------------------+------------------+
| Vivere la notte  | Emozioni         | Universal Music  |
| Sogni lontani    | Emozioni         | Universal Music  |
| Rock On          | Rock Revolution  | Warner Music     |
| Paradise         | Pop Paradise     | EMI              |
| Night DJ         | DJ Nights        | BMG              |
| Blue Sky         | Blue Journey     | Island Records   |
| Soul Fire        | Soul Vibes       | Atlantic Records |
| Indie Love       | Indie Waves      | Columbia Records |
| Classical Mood   | Classical Touch  | Virgin Records   |
| Electro Beat     | Electro World    | RCA              |
| Italian Voices   | Voices of Italy  | Polydor          |
| Urban Groove     | Urban Beats      | Decca Records    |
| Golden Song      | Golden Hits      | Capitol Records  |
| New Wave         | New Sounds       | Epic Records     |
| Motown Soul      | Motown Classics  | Motown           |
| Summer Love      | Summer Vibes     | Def Jam          |
| Indie Night      | Indie Dreams     | Chrysalis        |
| Pop Star         | Pop Stars        | EMI Italiana     |
| Electronic Dream | Electronic Beats | Sugar Music      |
| Ricordi Classic  | Ricordi Hits     | Dischi Ricordi   |
+------------------+------------------+------------------+


SELECT
    ->     a.nome AS nome_artista,
    ->     a.cognome AS cognome_artista,
    ->     b.titolo AS titolo_brano,
    ->     al.titolo AS titolo_album
    -> FROM
    ->     ARTISTI a
    -> JOIN Partecipa p ON a.id_artista = p.id_artista
    -> JOIN BRANI b ON p.id_brano = b.id_brano
    -> JOIN ALBUM al ON b.id_album = al.id_album
    -> ORDER BY a.id_artista;
+--------------+-----------------+------------------+------------------+
| nome_artista | cognome_artista | titolo_brano     | titolo_album     |
+--------------+-----------------+------------------+------------------+
| Marco        | Rossi           | Vivere la notte  | Emozioni         |
| Marco        | Rossi           | Sogni lontani    | Emozioni         |
| Luca         | Bianchi         | Rock On          | Rock Revolution  |
| Anna         | Verdi           | Paradise         | Pop Paradise     |
| Sara         | Neri            | Soul Fire        | Soul Vibes       |
| Paolo        | Conti           | Summer Love      | Summer Vibes     |
| Lorenzo      | Ferri           | Italian Voices   | Voices of Italy  |
| Giulia       | Romano          | Urban Groove     | Urban Beats      |
| Michele      | Gallo           | Classical Mood   | Classical Touch  |
| DJ           | Max             | Night DJ         | DJ Nights        |
| DJ           | Star            | New Wave         | New Sounds       |
| DJ           | Wave            | Electronic Dream | Electronic Beats |
| The          | Sound Waves     | Rock On          | Rock Revolution  |
| Blue         | Notes           | Blue Sky         | Blue Journey     |
| RockStars    | -               | Indie Love       | Indie Waves      |
| Electro      | Beats           | Electro Beat     | Electro World    |
| The          | Rebels          | Summer Love      | Summer Vibes     |
| Soul         | Voices          | Motown Soul      | Motown Classics  |
| Indie        | Dreams          | Indie Night      | Indie Dreams     |
| Golden       | Band            | Electronic Dream | Electronic Beats |
| Chiara       | Leone           | Pop Star         | Pop Stars        |
+--------------+-----------------+------------------+------------------+

SELECT
    ->     al.titolo AS titolo_album,
    ->     al.data_pubblicazione
    -> FROM
    ->     ALBUM al
    -> JOIN CASE_PRODUTTRICI c ON al.id_casa = c.id_casa
    -> WHERE
    ->     c.nome = 'Sony Music';
+---------------+--------------------+
| titolo_album  | data_pubblicazione |
+---------------+--------------------+
| Suoni Moderni | 2021-09-20         |
+---------------+--------------------+

SELECT
    ->     a.nome AS nome_artista,
    ->     a.cognome AS cognome_artista,
    ->     b.titolo AS titolo_brano,
    ->     p.ruolo
    -> FROM
    ->     Partecipa p
    -> INNER JOIN ARTISTI a ON p.id_artista = a.id_artista
    -> INNER JOIN BRANI b ON p.id_brano = b.id_brano
    -> ORDER BY a.id_artista;
+--------------+-----------------+------------------+-------------+
| nome_artista | cognome_artista | titolo_brano     | ruolo       |
+--------------+-----------------+------------------+-------------+
| Marco        | Rossi           | Vivere la notte  | Cantante    |
| Marco        | Rossi           | Sogni lontani    | Cantante    |
| Luca         | Bianchi         | Rock On          | Chitarrista |
| Anna         | Verdi           | Paradise         | Cantante    |
| Sara         | Neri            | Soul Fire        | Cantante    |
| Paolo        | Conti           | Summer Love      | Cantante    |
| Lorenzo      | Ferri           | Italian Voices   | Cantante    |
| Giulia       | Romano          | Urban Groove     | Cantante    |
| Michele      | Gallo           | Classical Mood   | Pianista    |
| DJ           | Max             | Night DJ         | DJ          |
| DJ           | Star            | New Wave         | DJ          |
| DJ           | Wave            | Electronic Dream | DJ          |
| The          | Sound Waves     | Rock On          | Band        |
| Blue         | Notes           | Blue Sky         | Band        |
| RockStars    | -               | Indie Love       | Band        |
| Electro      | Beats           | Electro Beat     | Band        |
| The          | Rebels          | Summer Love      | Band        |
| Soul         | Voices          | Motown Soul      | Band        |
| Indie        | Dreams          | Indie Night      | Band        |
| Golden       | Band            | Electronic Dream | DJ          |
| Chiara       | Leone           | Pop Star         | Cantante    |
+--------------+-----------------+------------------+-------------+



mysql> SELECT
    ->     al.titolo AS titolo_album,
    ->     b.titolo AS titolo_brano
    -> FROM
    ->     ALBUM al
    -> LEFT JOIN BRANI b ON al.id_album = b.id_album
    -> ORDER BY al.id_album;
+------------------+------------------+
| titolo_album     | titolo_brano     |
+------------------+------------------+
| Emozioni         | Vivere la notte  |
| Emozioni         | Sogni lontani    |
| Suoni Moderni    | NULL             |
| Rock Revolution  | Rock On          |
| Pop Paradise     | Paradise         |
| DJ Nights        | Night DJ         |
| Blue Journey     | Blue Sky         |
| Soul Vibes       | Soul Fire        |
| Indie Waves      | Indie Love       |
| Classical Touch  | Classical Mood   |
| Electro World    | Electro Beat     |
| Voices of Italy  | Italian Voices   |
| Urban Beats      | Urban Groove     |
| Golden Hits      | Golden Song      |
| New Sounds       | New Wave         |
| Motown Classics  | Motown Soul      |
| Summer Vibes     | Summer Love      |
| Indie Dreams     | Indie Night      |
| Pop Stars        | Pop Star         |
| Electronic Beats | Electronic Dream |
| Ricordi Hits     | Ricordi Classic  |
+------------------+------------------+

 SELECT
    ->     b.titolo AS titolo_brano,
    ->     al.titolo AS titolo_album
    -> FROM
    ->     ALBUM al
    -> RIGHT JOIN BRANI b ON b.id_album = al.id_album
    -> ORDER BY b.id_brano;
+------------------+------------------+
| titolo_brano     | titolo_album     |
+------------------+------------------+
| Vivere la notte  | Emozioni         |
| Sogni lontani    | Emozioni         |
| Rock On          | Rock Revolution  |
| Paradise         | Pop Paradise     |
| Night DJ         | DJ Nights        |
| Blue Sky         | Blue Journey     |
| Soul Fire        | Soul Vibes       |
| Indie Love       | Indie Waves      |
| Classical Mood   | Classical Touch  |
| Electro Beat     | Electro World    |
| Italian Voices   | Voices of Italy  |
| Urban Groove     | Urban Beats      |
| Golden Song      | Golden Hits      |
| New Wave         | New Sounds       |
| Motown Soul      | Motown Classics  |
| Summer Love      | Summer Vibes     |
| Indie Night      | Indie Dreams     |
| Pop Star         | Pop Stars        |
| Electronic Dream | Electronic Beats |
| Ricordi Classic  | Ricordi Hits     |
+------------------+------------------+

SELECT
    ->     a.nome AS nome_artista,
    ->     a.cognome AS cognome_artista,
    ->     c.nome AS casa_produttrice
    -> FROM
    ->     ARTISTI a
    -> LEFT JOIN Partecipa p ON a.id_artista = p.id_artista
    -> LEFT JOIN BRANI b ON p.id_brano = b.id_brano
    -> LEFT JOIN ALBUM al ON b.id_album = al.id_album
    -> LEFT JOIN CASE_PRODUTTRICI c ON al.id_casa = c.id_casa
    -> ORDER BY a.id_artista;
+--------------+-----------------+------------------+
| nome_artista | cognome_artista | casa_produttrice |
+--------------+-----------------+------------------+
| Marco        | Rossi           | Universal Music  |
| Marco        | Rossi           | Universal Music  |
| Luca         | Bianchi         | Warner Music     |
| Anna         | Verdi           | EMI              |
| Sara         | Neri            | Atlantic Records |
| Paolo        | Conti           | Def Jam          |
| Lorenzo      | Ferri           | Polydor          |
| Giulia       | Romano          | Decca Records    |
| Michele      | Gallo           | Virgin Records   |
| DJ           | Max             | BMG              |
| DJ           | Star            | Epic Records     |
| DJ           | Wave            | Sugar Music      |
| The          | Sound Waves     | Warner Music     |
| Blue         | Notes           | Island Records   |
| RockStars    | -               | Columbia Records |
| Electro      | Beats           | RCA              |
| The          | Rebels          | Def Jam          |
| Soul         | Voices          | Motown           |
| Indie        | Dreams          | Chrysalis        |
| Golden       | Band            | Sugar Music      |
| Chiara       | Leone           | EMI Italiana     |
+--------------+-----------------+------------------+