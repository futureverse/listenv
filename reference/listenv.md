# Create a list environment

Create a list environment

## Usage

``` r
listenv(...)

as.listenv(...)
```

## Arguments

- ...:

  (optional) Named and/or unnamed objects to be assigned to the list
  environment.

## Value

An environment of class `listenv`.

## Reference semantics

A list environment is an environment, so assigning it to another
variable, or passing it to a function, does not copy it. Changes to its
elements, names, length, or dimensions are seen by all references. To
get a copy that can be changed independently, use
`y <- as.listenv(as.list(x))`. This is a shallow copy; nested list
environments and other environments are still shared. Note that
`as.listenv(x)` returns `x` itself when `x` is already a list
environment. Making such a copy evaluates any pending delayed
assignments, e.g. it waits for unresolved `%<-%` futures.

## Examples

``` r
x <- listenv(c = 2, a = 3, d = "hello")
print(names(x))
#> [1] "c" "a" "d"
names(x)[2] <- "A"
x$b <- 5:8

y <- as.list(x)
str(y)
#> List of 4
#>  $ c: num 2
#>  $ A: num 3
#>  $ d: chr "hello"
#>  $ b: int [1:4] 5 6 7 8

z <- as.listenv(y)
print(z)
#> A ‘listenv’ vector with 4 elements (‘c’, ‘A’, ‘d’, ‘b’).

## A list environment is not copied on assignment
x <- listenv(a = 1)
y <- x
y$a <- 2
print(x$a)  ## 2
#> [1] 2

## Make a copy that can be changed independently
z <- as.listenv(as.list(x))
z$a <- 3
print(x$a)  ## still 2
#> [1] 2
```
