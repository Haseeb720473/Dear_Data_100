int screen = 2; //<>//
String[] lines;
String [] drinks;
String [] date;
String [] time;
String [] uniquedrinks;
String [] dates;
PImage img;
PImage pepsiM, cola, rb, rbIce, rbPeach, straw, robins, choco, shake, colaD, colaZ, fanta;
ArrayList<bottle> bottles;
int n = 0;
int m = 0;
void setup()
{
  size(700, 700);
  img = loadImage ("bottle.png");
  pepsiM = loadImage ("pepsi_max.png");
  pepsiM.resize(70, 0);
  cola = loadImage ("coca_cola.png");
  cola.resize(70, 0);
  rb = loadImage ("rb.png");
  rb.resize(70, 0);
  rbIce = loadImage("rb_ice.png");
  rbIce.resize(70, 0);
  rbPeach = loadImage("rb_peach.png");
  rbPeach.resize(70, 0);
  straw = loadImage("strawberry.png");
  straw.resize(70, 0);
  robins = loadImage("blackcurrant.png");
  robins.resize(70, 0);
  choco = loadImage("hot_chocolate.png");
  choco.resize(70, 0);
  shake = loadImage("milkshake.png");
  shake.resize(70, 0);
  colaD = loadImage("diet_cola.png");
  colaD.resize(70, 0);
  colaZ = loadImage("cola_zero.png");
  colaZ.resize(70, 0);
  fanta = loadImage("fanta.png");
  fanta.resize(70, 0);

  img.resize(70, 0);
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
  if(screen == 2){
  visual();
  }
  else{
  background(255);
  }
    
  noLoop();
}


String[] sorting(String[] x, String[] y) {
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
void keyPressed(){
  if(key =='1'){
  screen = 1;
  }
  
  if (key =='2'){
  screen = 2;
  m = 0;
  n = 0;
   
  }
  redraw();
}
  
void visual(){
  for (int i = 0; i<drinks.length; i++) {
  if (drinks[i].equals("Nothing")) {
  image(img, n, m);};
  if (drinks[i].equals("Pepsi Max")) {
  image(pepsiM, n, m);};
  if (drinks[i].equals("Red Bull Ice Edition")) {
  image(rbIce, n, m);};
  if (drinks[i].equals("Red Bull Peach Edition")) {
  image(rbPeach, n, m);};
  if (drinks[i].equals("Red Bull")) {
  image(rb, n, m);};
  if (drinks[i].equals("Coca Cola")) {
  image(cola, n, m);};
  if (drinks[i].equals("Strawberry Boba")) {
  image(straw, n, m);};
  if (drinks[i].equals("Robinsons Blackcurrant")) {
  image(robins, n, m);};
  if (drinks[i].equals("Hot Chocolate")) {
  image(choco, n, m);};
  if (drinks[i].equals("Millionaire Shake")) {
  image(shake, n, m);};
  if (drinks[i].equals("Diet Coca Cola")) {
  image(colaD, n, m);};
  if (drinks[i].equals("Coca Cola Zero")) {
  image(colaZ, n, m);};
  if (drinks[i].equals("Fanta Fruit Twist")) {
  image(fanta, n, m);}; 
    n =n+70;
    if (n>=width) {
      m =m+70;
      n =0;
    }
}
}
