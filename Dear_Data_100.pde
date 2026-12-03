String[] lines; //<>//
String [] drinks;
String [] date;
String [] time;
String [] uniquedrinks;
String [] dates;
PImage img;
ArrayList<bottle> bottles;
int n = 0;
int m = 0;
void setup()
{
  size(700,500 );
  img = loadImage ("bottle.png");
  img.resize(70,50);
  bottles = new ArrayList<bottle>();
  bottles.add(new bottle(img, 100, 50));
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
  //println(uniquedrinks);
  //println(dates);
  //println(dates.length);
  for (int i = 0; i<100; i++){
    image(img,n,m); 
    n =n+70; 
    if (n>=width){
      m =m+50;
      n =0;
    }
    
    
  }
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
