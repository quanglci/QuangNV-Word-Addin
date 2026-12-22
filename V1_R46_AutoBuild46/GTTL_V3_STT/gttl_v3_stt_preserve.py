"""Preserve original V3 XLSX parts while inserting an STT column and native cell protection.
Usage: python gttl_v3_stt_preserve.py input.xlsx output.xlsx
Only the exact QuangNV_GTTL V3 structure is accepted.
"""
from pathlib import Path
from zipfile import ZipFile, ZIP_DEFLATED
from copy import deepcopy
from lxml import etree as ET
import re, sys, json
from hashlib import sha256

NS="http://schemas.openxmlformats.org/spreadsheetml/2006/main"
N={"x":NS}
Q=lambda k:f"{{{NS}}}{k}"
REF=re.compile(r"(?<![A-Za-z0-9_.])(?P<d>\$?)(?P<c>[A-Z]{1,3})(?P<r>\$?\d+)(?![A-Za-z0-9_.])")
STR=re.compile(r'("(?:[^"]|"")*")')
BLUE="FFE5F0FC"; WHITE="FFFFFFFF"; HEAD="FFB4D5F2"; AUTOHEAD="FF9FC3E3"
def colnum(s):
    n=0
    for ch in s:n=n*26+ord(ch)-64
    return n
def letter(n):
    s=""
    while n:n,r=divmod(n-1,26);s=chr(65+r)+s
    return s
def shift_ref(m):
    col=colnum(m["c"])
    assert col<=41, f"Unexpected source reference {m[0]}"
    return m["d"]+letter(col+1)+m["r"]
def shift(s):
    if not s:return s
    parts=STR.split(s)
    for j in range(0,len(parts),2):parts[j]=REF.sub(shift_ref,parts[j])
    return "".join(parts)
def parse(z,n):return ET.fromstring(z.read(n))
def encode(r):return ET.tostring(r,encoding="UTF-8",xml_declaration=True,standalone=True)
def add(parent,tag,**attrib):return ET.SubElement(parent,Q(tag),attrib)
def protection(sheet,main=False):
    assert sheet.find("x:sheetProtection",N) is None
    attrs={"sheet":"1","objects":"1","scenarios":"1","selectLockedCells":"0","selectUnlockedCells":"0"}
    if main:attrs.update(autoFilter="0",sort="1",formatRows="0")
    p=ET.Element(Q("sheetProtection"),attrs)
    sheet.insert(sheet.index(sheet.find("x:sheetData",N))+1,p)
def apply(src,dst):
    src,dst=Path(src),Path(dst)
    assert src.resolve()!=dst.resolve() and not dst.exists()
    modified={}
    with ZipFile(src) as z:
        assert z.testzip() is None
        sh=parse(z,"xl/worksheets/sheet1.xml"); cat=parse(z,"xl/worksheets/sheet2.xml")
        st=parse(z,"xl/styles.xml"); tb=parse(z,"xl/tables/table1.xml"); wb=parse(z,"xl/workbook.xml")
        sstrings=parse(z,"xl/sharedStrings.xml")
        shared=["".join(t.text or "" for t in x.iter(Q("t"))) for x in sstrings]
        sheets=wb.xpath("//x:sheet",namespaces=N)
        assert [s.get("name") for s in sheets]==["Du_lieu","Danh_muc"]
        tc=tb.find("x:tableColumns",N);headers=[x.get("name") for x in tc]
        assert tb.get("name")=="QuangNV_GTTL" and tb.get("ref")=="A1:AO201" and len(headers)==41
        assert headers[0]=="HoTen" and headers[12]=="CanCuDieuDong" and headers[24:26]==["TongLuong","TongLuongBangChu"] and headers[40]=="QNV_TienSo"
        assert sh.find("x:dimension",N).get("ref")=="A1:AO201"
        fills=st.find("x:fills",N);xfs=st.find("x:cellXfs",N)
        orig_xfs=[deepcopy(x) for x in xfs]
        def fill_id(color):
            for i,fill in enumerate(fills):
                fg=fill.find("x:patternFill/x:fgColor",N)
                if fg is not None and fg.get("rgb")==color:return i
            f=add(fills,"fill");pf=add(f,"patternFill",patternType="solid");add(pf,"fgColor",rgb=color);add(pf,"bgColor",indexed="64")
            fills.set("count",str(len(fills)));return len(fills)-1
        colors={c:fill_id(c) for c in [BLUE,WHITE,HEAD,AUTOHEAD]}
        memo={}
        def style(old,color,locked,center=False):
            key=old,color,locked,center
            if key in memo:return memo[key]
            x=deepcopy(orig_xfs[old]);x.set("fillId",str(colors[color]));x.set("applyFill","1")
            p=x.find("x:protection",N)
            if p is not None:x.remove(p)
            if center:
                a=x.find("x:alignment",N)
                if a is None:a=add(x,"alignment")
                a.set("horizontal","center");a.set("vertical","center");x.set("applyAlignment","1")
            x.set("applyProtection","1")
            add(x,"protection",locked="1" if locked else "0")
            idx=len(xfs);xfs.append(x);xfs.set("count",str(len(xfs)));memo[key]=idx;return idx
        cols=sh.find("x:cols",N)
        for c in cols:
            c.set("min",str(int(c.get("min"))+1));c.set("max",str(int(c.get("max"))+1))
        cols.insert(0,ET.Element(Q("col"),{"min":"1","max":"1","width":"9","customWidth":"1"}))
        rows=sh.xpath("//x:sheetData/x:row",namespaces=N);assert len(rows)==201
        number=0;name_count=0;old_formula_count=0
        for row in rows:
            r=int(row.get("r"));existing=list(row.findall("x:c",N));assert len(existing)==41
            assert row.get("spans")=="1:41";row.set("spans","1:42")
            # Cache STT from the original name input; Excel re-evaluates automatically on opening.
            nm=existing[0];v=nm.find("x:v",N)
            name=(shared[int(v.text)] if nm.get("t")=="s" and v is not None else (v.text or "") if v is not None else "")
            color=BLUE if r%2==0 else WHITE
            for c in existing:
                match=REF.fullmatch(c.get("r"));assert match
                original=colnum(match["c"]);c.set("r",shift(c.get("r")))
                f=c.find("x:f",N)
                if f is not None:
                    assert r>1 and original in (13,26,41);old_formula_count+=1
                    assert not f.text or "!" not in f.text
                    if f.text:f.text=shift(f.text)
                    if f.get("ref"):f.set("ref",shift(f.get("ref")))
                original_style=int(c.get("s","0"))
                isauto=original in (13,26,41)
                if r==1:c.set("s",str(style(original_style,AUTOHEAD if isauto else HEAD,True)))
                else:
                    assert (f is not None)==isauto
                    c.set("s",str(style(original_style,color,isauto)))
            if r==1:
                c=ET.Element(Q("c"),{"r":"A1","s":str(style(7,AUTOHEAD,True,True)),"t":"inlineStr"})
                add(add(c,"is"),"t").text="STT"
            else:
                if name.strip():number+=1;name_count+=1
                c=ET.Element(Q("c"),{"r":"A"+str(r),"s":str(style(13,color,True,True))})
                add(c,"f").text=f'IF(TRIM(B{r})="","",MAX($A$1:A{r-1})+1)'
                if name.strip():add(c,"v").text=str(number)
                else:c.set("t","str");add(c,"v")
            row.insert(0,c)
        assert old_formula_count==600
        sh.find("x:dimension",N).set("ref","A1:AP201")
        # Keep existing top-row freeze; start at first data row so STT/name are visible.
        for sel in sh.xpath("//x:selection",namespaces=N):sel.set("activeCell","B2");sel.set("sqref","B2")
        for cf in sh.xpath("//x:conditionalFormatting",namespaces=N):
            cf.set("sqref",shift(cf.get("sqref")))
            for f in cf.xpath(".//x:formula",namespaces=N):f.text=shift(f.text)
        for dv in sh.xpath("//x:dataValidation",namespaces=N):dv.set("sqref",shift(dv.get("sqref")))
        protection(sh,True);protection(cat)
        for f in tc.xpath(".//x:calculatedColumnFormula",namespaces=N):f.text=shift(f.text)
        new=ET.Element(Q("tableColumn"),{"id":"42","name":"STT"})
        add(new,"calculatedColumnFormula").text='IF(TRIM(B2)="","",MAX($A$1:A1)+1)'
        tc.insert(0,new);tc.set("count","42")
        tb.set("ref","A1:AP201");tb.find("x:autoFilter",N).set("ref","A1:AP201")
        ti=tb.find("x:tableStyleInfo",N);ti.set("name","TableStyleLight1");ti.set("showRowStripes","0");ti.set("showColumnStripes","0")
        calc=wb.find("x:calcPr",N);calc.set("calcMode","auto");calc.set("fullCalcOnLoad","1");calc.set("forceFullCalc","1")
        # Remove optional stale calc chain and references; Excel rebuilds from the unchanged formulas.
        rel=parse(z,"xl/_rels/workbook.xml.rels")
        removed=[x for x in rel if x.get("Type","").endswith("/calcChain")]
        assert len(removed)==1;rel.remove(removed[0])
        content=parse(z,"[Content_Types].xml")
        removed=[x for x in content if x.get("PartName")=="/xl/calcChain.xml"]
        assert len(removed)==1;content.remove(removed[0])
        for path,root in [("xl/worksheets/sheet1.xml",sh),("xl/worksheets/sheet2.xml",cat),("xl/styles.xml",st),("xl/tables/table1.xml",tb),("xl/workbook.xml",wb),("xl/_rels/workbook.xml.rels",rel),("[Content_Types].xml",content)]:modified[path]=encode(root)
        dst.parent.mkdir(parents=True,exist_ok=True)
        with ZipFile(dst,"w",ZIP_DEFLATED) as out:
            for item in z.infolist():
                if item.filename=="xl/calcChain.xml":continue
                out.writestr(item,modified.get(item.filename,z.read(item.filename)))
    print(json.dumps({"file":dst.name,"records_with_names":name_count,"rows_ready":200,"preserved_old_formulas":600,"locked_columns":["A","N","AA","AP"],"new_formula_count":200,"sha256":sha256(dst.read_bytes()).hexdigest()},ensure_ascii=False))
if __name__=="__main__":apply(*sys.argv[1:])
