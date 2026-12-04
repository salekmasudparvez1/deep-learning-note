def data_loader ():
    with open('products.json', 'r') as f :
        data = json.load(f) 
    return data 
print(type(data_loader()))