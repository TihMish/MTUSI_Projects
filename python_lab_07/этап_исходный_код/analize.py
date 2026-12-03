# Задание 14: исходная функция из методички, НАМЕРЕННО не исправлена.
# Итоговая версия: analyze() в ../code_quality_lab/calculations.py

def analize(a):
    if len(a)==0:
        return None
    s=0
    mx=0
    mn=0
    for x in a:
        s+=x
        if x>mx:
            mx=x
        if x<mn:
            mn=x
    return mn,mx,s/len(a)
