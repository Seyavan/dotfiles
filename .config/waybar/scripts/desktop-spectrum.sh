#!/bin/sh
cava -p "$HOME/.config/cava/desktop.conf" | awk -F';' '
function oval(x,y,cx,cy,rx,ry) {
  return ((x-cx)/rx)^2+((y-cy)/ry)^2;
}
function min(a,b) { return a<b?a:b }
{
  n=0; peak=0; total=0;
  for(i=1;i<=NF;i++) if($i ~ /^[0-9]+$/) {
    v=$i+0; n++; total+=v; if(v>peak) peak=v;
  }
  target=(0.65*peak+0.35*total/(n?n:1))/8;
  level=0.45*level+0.55*target;
  phase+=0.045;
  if(level<0.015) { print "{\"text\":\"\"}"; fflush(); next }
  cx=24+3*sin(phase*0.7);
  s=0.48+0.90*level;
  printf "{\"text\":\"";
  for(y=0;y<10;y++) {
    for(x=0;x<48;x++) {
      d=oval(x,y,cx,5.5,17*s,2.6*s);
      d=min(d,oval(x,y,cx-7*s,4.5,9*s,2.8*s));
      d=min(d,oval(x,y,cx+2*s,3.6,8*s,3.0*s));
      d=min(d,oval(x,y,cx+10*s,4.9,7*s,2.4*s));
      grain=((x*37+y*67)%100)/100;
      ch=" ";
      if(d<0.48) ch=(grain<0.85?"8":" ");
      else if(d<0.82 && grain<0.72) ch="8";
      else if(d<1.05 && grain<0.30) ch="8";
      printf "%s",ch;
    }
    if(y<9) printf "\\n";
  }
  printf "\"}\n"; fflush();
}'
