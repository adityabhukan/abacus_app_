## Logout	POST /auth/logout	body: refreshToken (optional)
```
1. with body 
{ "refreshToken": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOiI2YTRjZTBjOGVmZWU2OGI4NDY0ZmRkY2IiLCJqdGkiOiJmMjQyNGI5NS02NTJhLTQyZDAtOWExNC1kYTU4ZTJjMWJlZTgiLCJpYXQiOjE3ODM0OTMwNTgsImV4cCI6MTc4NDA5Nzg1OH0.RSRlT6Yi48T08XiONrFcNt918s_p8bC6Fff_Go8oRKo"}

response
{
    "success": true,
    "statusCode": 200,
    "message": "Logged out",
    "data": null
}

2. without body
{
    "success": false,
    "message": "Validation failed",
    "errors": {}
}
```