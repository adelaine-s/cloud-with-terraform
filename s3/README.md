Lab 2

### Steps

1. Create bucket
2. Go to Permissions tab -> block public access
3. Bucket policy:

```yaml
{
  "Version": "2012-10-17",
  "Statement":
    [
      {
        "Sid": "PublicReadGetObject",
        "Effect": "Allow",
        "Principal": "*",
        "Action": "s3:GetObject",
        "Resource": "arn:aws:s3:::YOUR_BUCKET_NAME/*",
      },
    ],
}
```

This bucket policy is essential for declaring permissions. `Principal: *` allows anyone read and downdload the files, this is needed for a public website. Bucket permissions are tailored to the purpose of the bucket

4. Add .html files
5. Go to properties tab
6. Enable static website hosting

7. In properties tab, copy the bucket web endpoint to open in browser

### CORS

What makes two locations "different origins," and why a browser blocks the request by default. Cross Origin Resource Sharing

By default browsers block the request because it's one of its security mechanisms as it blocks access to different origins without explicit permission. It essentially tells the browser that it's safe to fetch data from a particular source. CORS doesn't stop the server from receiving the request but it stops a foreign website's script from reading the sensitive response data.

CORS only matters when a page tries to fetch
something from a different origin:

8. Create a new bucket
9. Add content to bucket (e.g. data.json file)
10. Unblock all public access
11. Add bucket policy same with the first

12. Add fetch request to your website
13. Reload website (it will show error)
14. Add CORS permission

```yaml
[
  {
    "AllowedHeaders": ["*"],
    "AllowedMethods": ["GET"],
    "AllowedOrigins": ["*"],
    "ExposeHeaders": [],
  },
]
```
