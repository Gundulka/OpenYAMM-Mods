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
function assemble(id,i,p,lazy){
 const layers=sprites[id][keys[i]],box=document.createElement('div');
 box.className='stack';box.setAttribute('role','img');
 box.setAttribute('aria-label',id+' '+forms[i]+' '+poses[p]);
 for(const r of partsFor(p)){
  const a=layers[r],img=layerImage(a,'',lazy);
  img.style.cssText='left:'+100*a[1]/350+'%;top:'+100*a[2]/756+'%;width:'+100*a[3]/350+'%;height:'+100*a[4]/756+'%';
  box.append(img)
 }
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
   const imgs=[...box.children],layers=sprites[id][keys[i]];
   try{
    await Promise.all(imgs.map(img=>img.decode()));
    const c=document.createElement('canvas');c.width=350;c.height=756;
    const ctx=c.getContext('2d');
    partsFor(+p).forEach((key,n)=>ctx.drawImage(imgs[n],layers[key][1],layers[key][2]));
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
