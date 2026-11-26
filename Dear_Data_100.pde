String[] lines; //<>//
String [] drinks;
String [] date;
String [] time;
String [] uniquedrinks;
int count =0;
void setup()
{
  size(500, 500);
  lines = loadStrings("drinks.txt");
  drinks = new String[lines.length];
  date = new String[lines.length];
  time = new String[lines.length];
  uniquedrinks = new String[drinks.length];
  for (int i=0; i<lines.length; i=i+1)
  {
    String[] values = split(lines[i], ",");

    drinks[i] = values[0];
    date[i] = values[1];
    time[i] = values[2];
  }
  for (int i = 1; i < drinks.length; i++) {

    boolean found = false;

    for (int j = 0; j < count; j++) {

      if (drinks[i].equals(uniquedrinks[j])) {
        found = true;
      }
    }

    if (found == false) {
      uniquedrinks[count] = drinks[i];
      count++;
    }
  }
  uniquedrinks = subset(uniquedrinks, 0, count);
}

void draw() {


  noLoop();
}
