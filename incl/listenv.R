x <- listenv(c = 2, a = 3, d = "hello")
print(names(x))
names(x)[2] <- "A"
x$b <- 5:8

y <- as.list(x)
str(y)

z <- as.listenv(y)
print(z)

## A list environment is not copied on assignment
x <- listenv(a = 1)
y <- x
y$a <- 2
print(x$a)  ## 2

## Make a copy that can be changed independently
z <- as.listenv(as.list(x))
z$a <- 3
print(x$a)  ## still 2
