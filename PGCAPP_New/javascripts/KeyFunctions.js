// JScript File
function Numeric(e)
{
     return ((e.keyCode == 8) || (e.keyCode > 47 && e.keyCode <58) || e.keyCode == 9); 
}
function Numeric1(e)
{
     return ((e.keyCode == 8) || (e.keyCode > 47 && e.keyCode <58) || e.keyCode == 9 || e.keyCode == 45); 
}

function Currency(e)
{
     return ((e.keyCode == 8) || (e.keyCode > 47 && e.keyCode <58) || (e.keyCode == 9) || (e.keyCode==46)); 
}


function Uppercase(sender)
{
        var str=sender.value;
        var a1 = str.toUpperCase();
        sender.value=a1;
}

function DateEntry(e)
{
     return ((e.keyCode == 8) || (e.keyCode > 47 && e.keyCode <58) || e.keyCode == 9 || e.keyCode==47); 
}

function CompDates(Day1,Mn1,Yr1,Day2,Mn2,Yr2)
{
  var DateVal1 = Mn1 + "/" + Day1 + "/" + Yr1;
  var DateVal2 = Mn2 + "/" + Day2 + "/" + Yr2;  
  var dt1= new Date(DateVal1);
  var dt2= new Date(DateVal2);
  
  if (dt1>dt2)
  {
     return false;
  }
  return true;
}

 function IsValidDate(Day,Mn,Yr)
 {
     var DateVal = Mn + "/" + Day + "/" + Yr;
     var dt = new Date(DateVal);

     if(dt.getDate()!=Day)
     {
        return(false);
     }
     else if(dt.getMonth()!=Mn-1)
     {
      //this is for the purpose JavaScript starts the month from 0
       return(false);
     }
     else if(dt.getFullYear()!=Yr)
     {
       return(false);
     }
        
     return(true);
  }