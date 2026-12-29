
#> switch:suggestions/put
#
# @executed	as the player & at current position
#
# @within	switch:suggestions/give with storage switch:suggestions given
#
# @args		pages (list)
#

$item replace entity @s[scores={switch.lang=0}] hotbar.7 with writable_book[item_name={"text": "Livre de suggestions", "color": "#FFE60A"},lore=[{"text": "Proposez un succès, un bug à corriger", "color": "#E4ECF7", "italic": false}, {"text": "ou un ajustement de jeu", "color": "#E4ECF7", "italic": false}, {"text": "Signez le livre pour l'envoyer", "color": "#E4ECF7", "italic": false}],tooltip_display={split_lines:false},custom_data={"switch":{lobby_gui:true,suggestion:true}},writable_book_content={pages:$(pages)}]
$item replace entity @s[scores={switch.lang=1}] hotbar.7 with writable_book[item_name={"text": "Suggestion book", "color": "#FFE60A"},lore=[{"text": "Suggest an achievement, a bug to fix", "color": "#E4ECF7", "italic": false}, {"text": "or a tweak to a game", "color": "#E4ECF7", "italic": false}, {"text": "Sign the book to send it", "color": "#E4ECF7", "italic": false}],tooltip_display={split_lines:false},custom_data={"switch":{lobby_gui:true,suggestion:true}},writable_book_content={pages:$(pages)}]

