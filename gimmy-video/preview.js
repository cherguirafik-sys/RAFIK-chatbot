const { chromium } = require('playwright');
(async()=>{
  const b = await chromium.launch(); const p = await b.newPage({viewport:{width:1920,height:1080}});
  await p.goto('file://'+__dirname+'/'+(process.env.PAGE||'gimmy.html')); await p.evaluate(()=>document.fonts.ready);
  for (const t of process.argv.slice(3).map(Number)){
    await p.evaluate(t=>seek(t), t);
    await p.screenshot({path:`${process.argv[2]}/f_${t}.jpg`, type:'jpeg', quality:70});
  }
  await b.close();
})();
