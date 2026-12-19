def sig(z):
    #this is a bit-shift version of sigmoid, this just gives the data which we plug into the testbench to verify the 
    #hardware neuron's results
    a = abs(z)
    p = 256 if a >= 1280 else (a>>5)+216 if a >= 608 else (a>>3)+160 if a >= 256 else (a>>2)+128
    return p if z >= 0 else 256 - p

def neuron(x1, x2, w1=-1669, w2=-1683, b=645):
    z = (w1*x1 + w2*x2 + (b << 8) + 128) >> 8
    return sig(z)

for a, c in [(0,0),(0,1),(1,0),(1,1),(-1,0),(0.5,0),(0.5,-0.5)]:
    print(a, c, neuron(int(a*256), int(c*256)))