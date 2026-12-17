messages = [];
current_message = -1;
current_char = 0;
draw_message = "";

char_speed = 0.5;
input_key = vk_space;
up_key = vk_up;
down_key = vk_down;
input_delay = 1;

gui_w = display_get_gui_width();
gui_h = display_get_gui_height();

option_spacing = 50;
option_selection_indent = 24;
option_width = 300;
option_height = 40;
option_text = 10;
option_text_color = c_black;
option_x = option_spacing;
option_y = gui_h * 0.7 - option_height - option_spacing;

options = [];
current_option = 0;
option_count = 0;
return_dialog = -1;

col_text = #221B15;
target_room = -1