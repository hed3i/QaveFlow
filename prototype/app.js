const drinks=[['Капучино',220],['Латте',240],['Эспрессо',150]];
let cart=[0,0,0], orders=[{id:100,items:[2,1,1],status:'issued'},{id:101,items:[1,0,0],status:'new'}], page=new URLSearchParams(location.search).get('page')||'client';
const view=document.querySelector('#view');
const count=a=>a.reduce((x,y)=>x+y,0);
const describe=a=>a.map((n,i)=>n?drinks[i][0]+' × '+n:'').filter(Boolean).join(', ');
function render(){
 document.querySelectorAll('nav button').forEach(b=>b.classList.toggle('active',b.dataset.page===page));
 if(page==='client') view.innerHTML='<h1>Меню</h1><p class="muted">Выберите напитки для заказа</p><div class="grid">'+drinks.map(([n,p],i)=>'<section class="card"><h2>'+n+'</h2><p>'+p+' ₽</p><button onclick="add('+i+')">Добавить</button></section>').join('')+'</div><section class="card"><h2>Корзина</h2><p>'+(describe(cart)||'Пока пуста')+'</p><button onclick="submitOrder()">Оформить заказ</button></section>';
 if(page==='barista') view.innerHTML='<h1>Очередь KDS</h1><div class="grid">'+orders.filter(o=>o.status!=='issued').map(o=>'<section class="card"><h2>Заказ №'+o.id+'</h2><p>'+describe(o.items)+'</p><p class="tag">'+({new:'Новый',confirmed:'Подтверждён',ready:'Готов'}[o.status])+'</p><p><button onclick="advance('+o.id+')">'+({new:'Подтвердить',confirmed:'Отметить готовность',ready:'Выдать'}[o.status])+'</button></p></section>').join('')+'</div>';
 if(page==='manager'){let sold=[0,0,0];orders.filter(o=>o.status==='issued').forEach(o=>o.items.forEach((v,i)=>sold[i]+=v));view.innerHTML='<h1>Панель управляющего</h1><div class="grid"><section class="card"><h2>Продано напитков</h2><div class="metric">'+count(sold)+'</div>'+drinks.map(([n],i)=>'<p>'+n+' — '+sold[i]+'</p>').join('')+'</section><section class="card"><h2>Бариста точки</h2><p>Анна</p><p>Иван</p></section></div>'}
}
function add(i){cart[i]++;render()}
function submitOrder(){if(!count(cart))return;orders.push({id:Math.max(...orders.map(o=>o.id))+1,items:[...cart],status:'new'});cart=[0,0,0];page='barista';render()}
function advance(id){let o=orders.find(o=>o.id===id);o.status=({new:'confirmed',confirmed:'ready',ready:'issued'})[o.status];render()}
document.querySelectorAll('nav button').forEach(b=>b.onclick=()=>{page=b.dataset.page;render()});render();
