# Transpose a 'listenv' array by permuting its dimensions

Transpose a 'listenv' array by permuting its dimensions

## Usage

``` r
# S3 method for class 'listenv'
aperm(a, perm = NULL, ...)

# S3 method for class 'listenv'
t(x)
```

## Arguments

- a, x:

  (listenv) The list environment to be transposed

- perm:

  (integer vector) An index vector of length `length(dim(a))`. If `NULL`
  (default), the order of the dimensions is reversed.

- ...:

  Additional arguments passed to
  [`base::aperm()`](https://rdrr.io/r/base/aperm.html).

## Value

Returns a list environment with permuted dimensions

## Modifies the argument

Contrary to [`base::aperm()`](https://rdrr.io/r/base/aperm.html) and
[`base::t()`](https://rdrr.io/r/base/t.html), these functions currently
change the list environment passed to them, in addition to returning it.
This may change in a future release. To keep the original, transpose a
copy, cf. Section 'Reference semantics' in
[`listenv()`](https://listenv.futureverse.org/reference/listenv.md).

## See also

These functions work like
[`base::aperm()`](https://rdrr.io/r/base/aperm.html) and
[`base::t()`](https://rdrr.io/r/base/t.html).

## Examples

``` r
x <- as.listenv(1:6)
dim(x) <- c(2, 3)
dimnames(x) <- list(letters[1:2], LETTERS[1:3])
print(x)
#> A ‘listenv’ matrix with 6 elements (unnamed) arranged in 2x3 rows (‘a’, ‘b’) and columns (‘A’, ‘B’, ‘C’).
print(as.list(x))
#>   A B C
#> a 1 3 5
#> b 2 4 6

x <- t(x)
print(as.list(x))
#>   a b
#> A 1 2
#> B 3 4
#> C 5 6

x <- aperm(x)  ## reverses the dimensions
print(dim(x))  ## 2 3
#> [1] 2 3
```
