if (input_delay > 0)
{
    input_delay--;
    exit;
}

if (current_message < 0) exit;

var _cur = messages[current_message];
var _str = _cur.msg;
var _finished = (current_char >= string_length(_str));
var confirm = keyboard_check_pressed(vk_space) || mouse_check_button_pressed(mb_left) || keyboard_check_pressed(vk_enter)

if (!_finished)
{
    if (confirm)
    {
        current_char = string_length(_str);
    }
    else
    {
        current_char += char_speed;
    }

    draw_message = string_copy(_str, 0, current_char);
}
else
{
    if (variable_struct_exists(_cur, "options") && option_count == 0)
    {
        options = _cur.options;
        option_count = array_length(options);
        current_option = 0;
    }

    if (option_count > 0)
{
    var up = keyboard_check_pressed(up_key);
    var down = keyboard_check_pressed(down_key);
    var change = down - up;

    if (change != 0)
        current_option += change;
        if (current_option < 0) current_option = option_count - 1;
        else if (current_option >= option_count) current_option = 0;

    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);
    var _mouse_clicked_option = false;

    for (var i = 0; i < option_count; i++) 
    {
        var opt_x = option_x;
        var opt_y = option_y - (option_count - i - 1) * option_spacing;

        if (i == current_option) 
        {
            opt_x += option_selection_indent;
        }

        var _opt_text = options[i].text;
        var _opt_w = max(option_width, string_width(_opt_text) + option_text * 2)
        
        var _left = opt_x;
        var _top = opt_y - option_height / 2;
        var _right = opt_x + _opt_w;
        var _bottom = opt_y + option_height / 2;

        if (point_in_rectangle(_mx, _my, _left, _top, _right, _bottom)) 
        {
            current_option = i;

            if (mouse_check_button_pressed(mb_left)) 
            {
                _mouse_clicked_option = true;
            }
        }
    }
    
    if (confirm)
    {
        var _chosen = options[current_option];

        if (variable_struct_exists(_cur, "after_dialog"))
        {
            return_dialog = _cur.after_dialog;
        }
        else
        {
            return_dialog = -1;
        }

        options = [];
        option_count = 0;
        current_option = 0;

        if (_chosen.next_dialog != -1)
        {
            messages = _chosen.next_dialog;
            current_message = 0;
            current_char = 0;
            draw_message = "";
        }
        else if (return_dialog != -1 && is_array(return_dialog))
        {
            messages = return_dialog;
            return_dialog = -1;
            current_message = 0;
            current_char = 0;
            draw_message = "";
        }
        else
        {
            instance_destroy();
        }
    }
}
else if (confirm)
{
    current_message++;

    if (current_message >= array_length(messages))
    {
        if (return_dialog != -1 && is_array(return_dialog))
        {
            messages = return_dialog;
            return_dialog = -1;
            current_message = 0;
            current_char = 0;
            draw_message = "";
        }
        else
        {
            if(target_room !=-1 && room_exists(target_room))
            { 
            var _dest = target_room;
            instance_destroy();
            room_goto(_dest);
            }
            else{
            instance_destroy();    
            }
        }
    }
    else
    {
        current_char = 0;
        draw_message = "";
    }
}
}