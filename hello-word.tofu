resource "local_file" "first_file" {
    content = "Hello, world, my name is Valerie"
    filename = "${random_string.random.result}.txt"
}

resource "random_string" "random" {
    length= 17
    special= false
}