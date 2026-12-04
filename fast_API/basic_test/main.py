from fastapi import FastAPI, Path, Query,Body ,HTTPException ;
from pydantic import Field, BaseModel;
import json;

app = FastAPI();

def data_loader ():
    with open('products.json', 'r') as f :
        data = json.load(f) 
    return data 



@app.get ('/')
def hello_word ():
    return 'System is running well'

# get all products 
@app.get('/products')
def view_products ():
    data = data_loader()
    return data
# get a single product 




@app.get('/product/{id}')
def single_product (
    id : str = Path(
        ...,
        title="Product Id",
        description="This is single product fetch method using only id"
        )
    ):
    data = (data_loader())
    # print(data['products'])
    for product in data['products']:

        if int(product['id'])==int(id) :
            return product
        raise HTTPException(
            status_code = 404,
            detail =  'product not found'
            )
    



