var myroom = asset_get_index(room)

if mouse_check_button_pressed(mb_left)
{
	if (room == myroom)
	{
		room_goto(rm_notebook);
	}
	if (room == rm_notebook)
	{
		room_goto(Room1);
	}
}
