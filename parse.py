import os



with open('data') as f:
    for line in f.read().split('\n'):
        l = line.split()
        url = l[0]
        for i in l[1:]:
            with open('pub/'+i, 'w') as w:
                w.write(f'<head><meta http-equiv="refresh" content="0;url={url}"></head>')