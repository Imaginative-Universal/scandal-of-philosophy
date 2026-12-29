import json, time, urllib.parse, subprocess
def get(url):
    for attempt in range(5):
        out=subprocess.run(["curl","-s","-m","180","-H","User-Agent: research-script/1.0",url],capture_output=True,text=True).stdout
        try:
            j=json.loads(out)
            if isinstance(j,dict) and isinstance(j.get("message"),dict): return j["message"]
        except Exception: pass
        time.sleep(6*(attempt+1))
    return None
def fetch(q, name, pages=2):
    items=[]
    for p in range(pages):
        url="https://api.crossref.org/works?"+urllib.parse.urlencode({
            "query.title":q,"filter":"from-pub-date:1990-01-01,until-pub-date:2026-12-31",
            "rows":1000,"offset":p*1000,"select":"DOI,title,issued,type,container-title,author"})
        m=get(url)
        if not m: print("FAIL",name,p,flush=True); break
        items+=m["items"]; print(name,p,len(m["items"]),m.get("total-results"),flush=True)
        if len(m["items"])<1000: break
        time.sleep(2)
    json.dump(items,open(name+".json","w"))
qs=[("unicity substantial form","d1"),("plurality substantial forms","d2"),("plurality of forms unity of form Aquinas","d3"),("substantial form","d4"),("substantial forms hylomorphism","d5"),
    ("external world skepticism","l1"),("external world scepticism","l2"),("proof of an external world","l3"),("external world","l4"),("knowledge of the external world","l5")]
for q,n in qs:
    fetch(q,n); time.sleep(2)
print("DONE")
