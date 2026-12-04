# test postgres volume persistence

podman compose up -d --build
Start-Sleep -Seconds 15


# add a test user
curl.exe -X POST http://localhost:5001/api/users/register -H "Content-Type: application/json" -d '{\"name\":\"vol test\",\"email\":\"vol@test.com\",\"phone\":\"0100000000\",\"password\":\"pass123\"}'

podman exec db psql -U postgres -d packagetracking -c "select id, email from users;"



# stop and remove containers then check volume
podman compose down
podman volume ls


# start again and check if user is still there
podman compose up -d
Start-Sleep -Seconds 15

podman exec db psql -U postgres -d packagetracking -c "select id, email from users;"
