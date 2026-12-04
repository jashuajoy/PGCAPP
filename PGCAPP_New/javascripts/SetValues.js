// JScript File
function IntOnFOut(sender)
{  
   var dat=sender.value;
    if (dat=="")
    {       
        sender.value = "0";
    }  
}

function FltOnFOut(sender)
{  
   var dat=sender.value;
    if (dat=="")
    {       
        sender.value = "0.00";
    }
    else
    {
        sender.value = parseFloat(dat);
    }
}

function IntOnFocus(sender)
{  
   var dat=sender.value;
    if (dat=="0")
    {       
        sender.value = "";
    }  
}

function FltOnFocus(sender)
{  
   var dat=sender.value;
    if (dat=="0.00")
    {       
        sender.value = "";
    }  
}