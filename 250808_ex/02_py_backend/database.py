from sqlalchemy import create_engine

db_id = "root"
db_password = "test"
host = "localhost"
port = 3307
database = "auth"

DATABASE_URL = f"mysql+pymysql://{db_id}:{db_password}@{host}:{port}/{database}"

engine = create_engine(DATABASE_URL, connect_args={})