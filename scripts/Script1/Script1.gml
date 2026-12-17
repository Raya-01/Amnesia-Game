function create_dialog(_messages){
    if (instance_exists(oDialog)) return;
    
    var _inst = instance_create_depth(0, 0, 0, oDialog);
    _inst.messages = _messages;
    _inst.current_message = 0;
}

col_doctor = #403E46
col_NPC = #444231
col_you = #8C2C16
col_text = #221B15

char_colors = {
    "Briar": col_NPC,
    "You": col_you,
    "Doctor": col_doctor
}

dialog_lie = [
    {
        name: "Briar",
        msg: "Top stack is cds we've bought or burned together,( more info on that ig for high context), bottom are movies( weird, obscure, straight up ass, idk). Play them when you feel ready. See if your brain wakes up."
    }
];

dialog_true = [
    {
        name: "Briar",
        msg: "Top stack is cds we've bought or burned together,( more info on that ig for high context), bottom are movies( weird, obscure, straight up ass, idk). Play them when you feel ready. See if your brain wakes up."
    }
];

after_reply_dialog = [ 
{
    name: "Briar",
    msg: "We bought most of these together, this one is from your collection,actually."
},   

{
    name: "You",
    msg: "Uhmm I see.."
},   

{
    name: "Briar",
    msg: "OH, I need to catch you up on everything weve done since 5th grade "
},

{
    name: "You",
    msg: "Id rather n-"
},

{
    name: "Briar",
    msg: "Too bad, listen up. "
},
{
    name: "You",
    msg: "Okay..."
},
]

welcome_dialog = [
{
    name: "Doctor",
    msg: "The physical trauma has healed, so there's no reason to keep you here. What you are dealing with now is amnesia."
}, 
{
    name: "Doctor",
    msg: "You've retained memory of basic functions(?? Read, walk, talk etc.) but your personal memories are currently inaccessible."
}, 
{
    name: "Doctor",
    msg: "Go home. Surround yourself with your own things. Familiar context is usually the safest way to help those memories surface."
}, 
];

friend_dialog = [
{
    name: "Briar",
    msg: "Hey, I wasn't sure if you'd recognize me right away, I'm Briar..we are..were..very close. I know this must be a lot for you to take in so I brought a few things."
}, 

{
        name: "You",
        msg: "What should I reply?",
        after_dialog: after_reply_dialog,
        options: [
            { text: "Hey..?Whats in there?.", next_dialog: dialog_lie },
            { text: "I dont..whats in the box?", next_dialog: dialog_true }
        ] 
},
];
dialog_hate = [
    {
        name: "You",
        msg: "This mug is a shit!"
    }
];

dialog_like = [
    {
        name: "You",
        msg: "I love this mug!"
    }
];

mug1_dialog = [
{
        name: "You",
        msg: "What do you think of the object?",
        options: [
            { text: "I like it.", next_dialog: dialog_like },
            { text: "I don't like it.", next_dialog: dialog_hate }
        ] 
},
]  