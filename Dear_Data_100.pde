String[] lines; //<>//
String [] drinks;
String [] date;
String [] time;
String [] uniquedrinks;
String [] dates;
PImage bottle;
void setup()
{
  size(210, 379);
  bottle = loadImage ("bottle.png");
  
  lines = loadStrings("drinks.txt");
  drinks = new String[lines.length];
  date = new String[lines.length];
  time = new String[lines.length];
  uniquedrinks = new String[drinks.length];
  dates = new String[date.length];
  for (int i=0; i<lines.length; i=i+1)
  {
    String[] values = split(lines[i], ",");

    drinks[i] = values[0];
    date[i] = values[1];
    time[i] = values[2];
  }
  uniquedrinks = sorting(drinks, uniquedrinks);
  dates = sorting(date, dates);
}

void draw() {
  image(bottle,0,0);
  println(uniquedrinks);
  println(dates);

  noLoop();
}

String[] sorting(String[] x, String[] y){
  int count =0;
    for (int i = 1; i < x.length; i++) {

    boolean found = false;

    for (int j = 0; j < count; j++) {

      if (x[i].equals(y[j])) {
        found = true;
      }
    }

    if (found == false) {
      y[count] = x[i];
      count++;
    }
  }
  return subset(y, 0, count);
}
