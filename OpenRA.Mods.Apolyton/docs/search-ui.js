(function(){var q=document.getElementById('q'),r=document.getElementById('results');
q.addEventListener('input',function(){var w=q.value.toLowerCase().split(/\s+/).filter(Boolean);r.innerHTML='';if(!w.length)return;
SEARCH_INDEX.filter(function(p){return w.every(function(x){return p.x.indexOf(x)>=0||p.t.toLowerCase().indexOf(x)>=0});}).slice(0,12).forEach(function(p){
var i=p.x.indexOf(w[0]),s=i>=0?p.x.substr(Math.max(0,i-30),80):'';var li=document.createElement('li');
var a=document.createElement('a');a.href=ROOT+p.u;a.textContent=p.t;li.appendChild(a);var sm=document.createElement('small');sm.textContent=s;li.appendChild(sm);r.appendChild(li);});});})();