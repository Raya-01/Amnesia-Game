if (!already_interacted)
{
    create_dialog(dialog);  
    already_interacted = true;
    
    if(instance_exists(oDialog))
    {
        oDialog.target_room = next_room;
    }    
}
else {
   
}