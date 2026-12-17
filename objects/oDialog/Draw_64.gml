var _dx = 0;
var _dy = gui_h * 0.7;
var _boxw = gui_w;
var _boxh = gui_h - _dy;

draw_sprite_stretched(Spr_box, 0, _dx, _dy, _boxw, _boxh);

_dx += 16
_dy += 16

draw_set_font(Font1);

var _name = messages[current_message].name;
draw_set_colour(global.char_colors[$ _name])
draw_text(_dx, _dy, _name);
draw_set_colour(col_text)

_dy += 40;

draw_text_ext(_dx, _dy, draw_message, -1, _boxw - _dx * 2);

// Options
var _finished = (current_char >= string_length(messages[current_message].msg));

if (_finished && option_count > 0)
{
    draw_set_valign(fa_middle);
    draw_set_color(option_text_color);

    for (var i = 0; i < option_count; i++)
    {
        var _opt_text = options[i].text;
        var _opt_w = max(option_width, string_width(_opt_text) + option_text * 2)
        
        var opt_x = option_x;
        var opt_y = option_y - (option_count - i - 1) * option_spacing;
        
        var _text_offset_x = option_text;

        if (i == current_option)
        {
            opt_x += option_selection_indent;
            draw_sprite(Sprite11, 0, opt_x, opt_y);
        }

        draw_sprite_stretched(Spr_options, 0, opt_x, opt_y - option_height / 2, _opt_w, option_height);
        draw_text(opt_x + _text_offset_x, opt_y, _opt_text);
    }

    draw_set_valign(fa_top);
    draw_set_color(col_text);
}
