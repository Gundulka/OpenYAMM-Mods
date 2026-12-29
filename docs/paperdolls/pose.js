const poses=['Open / Open','Open / Shield','Open / Grip','Holding / Open','Holding / Shield','Holding / Grip'];
const roles={body:'Body',open:'Right · Open',hold:'Right · Holding',fingers:'Right · Fingers',left:'Left · Open',shield:'Left · Shield',grip:'Left · Grip'};
const gallery=document.querySelector('#galleryPose'),pose=document.querySelector('#pose'),sprite=document.querySelector('#sprite');
for(const s of [gallery,pose])poses.forEach((v,i)=>s.add(new Option(v,i)));
for(const [r,label] of Object.entries(roles))sprite.add(new Option(label,r));
function partsFor(p){
 return ['body',p<3?'open':'hold',...(p%3===2?[]:[['left','shield'][p%3]]),...(p>=3?['fingers']:[]),...(p%3===2?['grip']:[])];
}
function layerImage(a,alt,lazy=false){
 const img=new Image();
 if(lazy)img.loading='lazy';
 img.alt=alt;img.src='sprites/'+a[0]+'.png';
 return img;
}
const pending=new WeakMap();
const near=new IntersectionObserver(entries=>{
 for(const {target,isIntersecting} of entries)if(isIntersecting){
  near.unobserve(target);
  pending.get(target)?.();
  pending.delete(target)
 }
},{rootMargin:'500px'});
function assemble(id,i,p,lazy){
 const layers=sprites[id][keys[i]],box=document.createElement('canvas');
 box.className='stack';box.setAttribute('role','img');
 box.setAttribute('aria-label',id+' '+forms[i]+' '+poses[p]);
 box.width=350;box.height=756;
 // Paint in game pixels before scaling the finished surface to avoid subpixel seams.
 function draw(){
  const parts=partsFor(p).map(k=>layers[k]);
  box.ready=Promise.all(parts.map(async a=>{
   const img=layerImage(a,'');
   await img.decode();
   return img
  })).then(imgs=>{
   const ctx=box.getContext('2d');
   imgs.forEach((img,n)=>ctx.drawImage(img,parts[n][1],parts[n][2]));
   box.dataset.loaded='true';
   return true
  }).catch(()=>{
   box.setAttribute('aria-label','Sprite unavailable. Select the pose again.');
   const ctx=box.getContext('2d');ctx.fillStyle='#edc886';ctx.font='20px system-ui';
   ctx.fillText('Could not load pose',70,375);
   return false
  })
 }
 if(lazy){pending.set(box,draw);near.observe(box)}else draw();
 return box
}
function showPanel(f,id,i,t){
 const stage=f.querySelector('.stage'),link=f.querySelector('.save'),desc=f.querySelector('.desc'),r=sprite.value;
 const label=id+' '+forms[i],p=t===5?'':pose.value;
 stage.replaceChildren();desc.textContent='';link.onclick=null;link.textContent='↓ PNG';
 stage.classList.toggle('inspect',!!r);
 link.setAttribute('aria-label','Download '+label+' '+(roles[r]||poses[p]||'artwork'));
 if(r){
  const a=sprites[id][keys[i]][r],img=layerImage(a,label+' '+roles[r]);
  stage.append(img);link.href=img.src;link.download=a[5];
  desc.textContent=a[5]+' · '+a[3]+' × '+a[4]+' px · x '+a[1]+' / y '+a[2]
 }else if(p===''){
  const img=new Image();img.src=path(id,i);img.alt=label;stage.append(img);
  link.href=img.src;link.download=id+'-'+forms[i]+'.png'
 }else{
  const box=assemble(id,i,+p,false);stage.append(box);
  link.href='#';link.removeAttribute('download');
  link.onclick=async e=>{
   e.preventDefault();
   try{
    if(!await box.ready)throw Error('Missing layer');
    const c=box;
    const a=document.createElement('a');a.href=c.toDataURL();a.download=id+'-'+forms[i]+'-'+poses[p].replace(' / ','-')+'.png';a.click()
   }catch{desc.textContent='Could not load a sprite. Please retry.'}
  }
 }
}
function controls(t){
 const dragon=t===5;
 for(const o of sprite.options)o.disabled=dragon&&o.value!==''&&o.value!=='body';
 if(dragon&&sprite.value)sprite.value='body';
 pose.disabled=dragon;
 document.querySelector('#hint').textContent=dragon?'Dragons use only the body sprite.':sprite.value?'Sprites are enlarged to fit. Offsets use the top left of a 350 × 756 canvas.':'The character’s right hand is listed first. Both forms use the same pose.';
}
function openDoll(row,i,inspect=false){
 current=row;sides=[0,i||1];pose.value=gallery.value;
 sprite.value=inspect?'body':'';
 compare();modal.showModal()
}
pose.onchange=()=>{sprite.value='';compare()};
sprite.onchange=()=>compare();
gallery.onchange=()=>render();
