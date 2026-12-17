library("listenv")

ovars <- ls(envir = globalenv())
if (exists("x")) rm(list = "x")
if (exists("y")) rm(list = "y")

## - - - - - - - - - - - - - - - - - - - - - - - - - -
## Variable in global/parent environment
## - - - - - - - - - - - - - - - - - - - - - - - - - -
message("*** parse_env_subset() on parent environment ...")

target <- parse_env_subset(x, substitute = TRUE)
str(target)
stopifnot(identical(target$envir, environment()),
          target$name == "x", is.na(target$idx), !target$exists)

target <- parse_env_subset("x", substitute = TRUE)
str(target)
stopifnot(identical(target$envir, environment()),
          target$name == "x", is.na(target$idx), !target$exists)

x <- NULL
target <- parse_env_subset(x, substitute = TRUE)
str(target)
stopifnot(identical(target$envir, environment()),
          target$name == "x", is.na(target$idx), target$exists)

target <- parse_env_subset(y, substitute = TRUE)
str(target)
stopifnot(identical(target$envir, environment()),
          target$name == "y", is.na(target$idx), !target$exists)

message("*** parse_env_subset() on parent environment ... DONE")


## - - - - - - - - - - - - - - - - - - - - - - - - - -
## Environment
## - - - - - - - - - - - - - - - - - - - - - - - - - -
message("parse_env_subset() on environment ...")
x <- new.env()

target <- parse_env_subset(x, substitute = TRUE)
str(target)
stopifnot(identical(target$envir, environment()),
          target$name == "x", is.na(target$idx), target$exists)

target <- parse_env_subset(x$a, substitute = TRUE)
str(target)
stopifnot(identical(target$envir, x), target$name == "a",
          is.na(target$idx), !target$exists)

target <- parse_env_subset("a", envir = x, substitute = TRUE)
str(target)
stopifnot(identical(target$envir, x), target$name == "a",
          is.na(target$idx), !target$exists)

target <- parse_env_subset(x[["a"]], substitute = TRUE)
str(target)
stopifnot(identical(target$envir, x), target$name == "a",
          is.na(target$idx), !target$exists)

target <- parse_env_subset("a", envir = x, substitute = TRUE)
str(target)
stopifnot(identical(target$envir, x), target$name == "a",
          is.na(target$idx), !target$exists)

res <- tryCatch(target <- parse_env_subset(1, substitute = FALSE),
                error = identity)
stopifnot(inherits(res, "error"))

res <- tryCatch(target <- parse_env_subset(x[[1]], substitute = TRUE),
                error = identity)
stopifnot(inherits(res, "error"))

x$a <- 1
target <- parse_env_subset(x$a, substitute = TRUE)
str(target)
stopifnot(identical(target$envir, x), target$name == "a",
          is.na(target$idx), target$exists)

## Elements of an environment must not be inherited from parent
## environments, e.g. 'c' in 'base' and 'x' in the calling environment
target <- parse_env_subset(x$c, substitute = TRUE)
str(target)
stopifnot(identical(target$envir, x), target$name == "c", !target$exists)

target <- parse_env_subset(x[["c"]], substitute = TRUE)
str(target)
stopifnot(identical(target$envir, x), target$name == "c", !target$exists)

target <- parse_env_subset(x$x, substitute = TRUE)
str(target)
stopifnot(identical(target$envir, x), target$name == "x", !target$exists)

message("parse_env_subset() on environment ... DONE")


## - - - - - - - - - - - - - - - - - - - - - - - - - -
## List environment
## - - - - - - - - - - - - - - - - - - - - - - - - - -
message("*** parse_env_subset() on listenv ...")

x <- listenv()

target <- parse_env_subset(x, substitute = TRUE)
str(target)
stopifnot(identical(target$envir, environment()),
          target$name == "x", is.na(target$idx), target$exists)

target <- parse_env_subset(x$a, substitute = TRUE)
str(target)
stopifnot(identical(target$envir, x), target$name == "a",
          is.na(target$idx), !target$exists)

target <- parse_env_subset(x[["a"]], substitute = TRUE)
str(target)
stopifnot(identical(target$envir, x), target$name == "a",
          is.na(target$idx), !target$exists)

target <- parse_env_subset("a", envir = x, substitute = TRUE)
str(target)
stopifnot(identical(target$envir, x), target$name == "a",
          is.na(target$idx), !target$exists)

target <- parse_env_subset(x[[1]], substitute = TRUE)
str(target)
stopifnot(identical(target$envir, x), target$name == "", target$idx == 1,
          !target$exists)

target <- parse_env_subset(x[[2]], substitute = TRUE)
str(target)
stopifnot(identical(target$envir, x), target$name == "", target$idx == 2,
          !target$exists)

target <- parse_env_subset(x[], substitute = TRUE)
str(target)
stopifnot(identical(target$envir, x),
          target$name == "",
	  length(target$idx) == 0L, is.numeric(target$idx),
	  length(target$exists) == 0L, is.logical(target$exists))

x$a <- 1
target <- parse_env_subset(x$a, substitute = TRUE)
str(target)
stopifnot(identical(target$envir, x), target$name == "a", target$idx  == 1,
          target$exists)

target <- parse_env_subset("a", envir = x, substitute = TRUE)
str(target)
stopifnot(identical(target$envir, x), target$name == "a", target$idx  == 1,
          target$exists)

stopifnot(x$a == 1)
stopifnot(x[[1]] == 1)

target <- parse_env_subset(x[[c("a", "a")]], substitute = TRUE)
str(target)
stopifnot(identical(target$envir, x),
          length(target$name) == 2L, all(target$name == "a"),
	  length(target$idx) == 2L, all(target$idx  == 1),
          length(target$exists) == 2L, all(target$exists))

target <- parse_env_subset(x[[1]], substitute = TRUE)
str(target)
stopifnot(identical(target$envir, x), target$name == "a", target$idx  == 1,
          target$exists)

target <- parse_env_subset(x[], substitute = TRUE)
str(target)
stopifnot(identical(target$envir, x),
          target$name == "",
	  length(target$idx) == 1L, target$idx == 1,
	  length(target$exists) == 1L, target$exists)

x[[3]] <- 3
target <- parse_env_subset(x[[3]], substitute = TRUE)
str(target)
stopifnot(identical(target$envir, x), target$name == "", target$idx  == 3,
          target$exists)
stopifnot(x[[3]] == 3)
print(names(x))
stopifnot(identical(names(x), c("a", "", "")))

target <- parse_env_subset(x[], substitute = TRUE)
str(target)
stopifnot(identical(target$envir, x),
          target$name == "",
	  length(target$idx) == 3L, all(target$idx == 1:3),
	  length(target$exists) == 3L,
	  all(target$exists == c(TRUE, FALSE, TRUE)))

b <- 1
target <- parse_env_subset(x[[b]], substitute = TRUE)
str(target)
stopifnot(identical(target$envir, x), target$name == "a", target$idx  == 1,
          target$exists)


x <- listenv()
length(x) <- 2

target <- parse_env_subset(x[[1]], substitute = TRUE)
str(target)
stopifnot(!target$exists)

target <- parse_env_subset(x[[2]], substitute = TRUE)
str(target)
stopifnot(!target$exists)

target <- parse_env_subset(x[[3]], substitute = TRUE)
str(target)
stopifnot(!target$exists)
stopifnot(length(x) == 2)

x[[2]] <- 2
target <- parse_env_subset(x[[2]], substitute = TRUE)
str(target)
stopifnot(target$exists)

x[[4]] <- 4
stopifnot(length(x) == 4)

target <- parse_env_subset(x[[3]], substitute = TRUE)
str(target)
stopifnot(!target$exists)

target <- parse_env_subset(x[1:5], substitute = TRUE)
stopifnot(length(target$idx) == 5, all(target$idx == 1:5))
str(target)

target <- parse_env_subset(x[integer(0L)], substitute = TRUE)
stopifnot(length(target$idx) == 0)
str(target)

## Zero-length subsets are invalid for [[, as for lists
res <- tryCatch(parse_env_subset(x[[integer(0L)]], substitute = TRUE),
                error = identity)
stopifnot(inherits(res, "error"))

target <- parse_env_subset(x[0], substitute = TRUE)
stopifnot(length(target$idx) == 0)
str(target)

target <- parse_env_subset(x[-1], substitute = TRUE)
stopifnot(length(target$idx) == length(x) - 1)
str(target)

## Symbols are evaluated for [ and [[, but not for $
y <- listenv(a = 1, b = 2)
k <- 2L
target <- parse_env_subset(y[k], substitute = TRUE)
str(target)
stopifnot(target$name == "b", target$idx == 2L, target$exists)

target <- parse_env_subset(y[[k]], substitute = TRUE)
str(target)
stopifnot(target$name == "b", target$idx == 2L, target$exists)

target <- parse_env_subset(y$k, substitute = TRUE)
str(target)
stopifnot(target$name == "k", is.na(target$idx), !target$exists)

k <- "a"
target <- parse_env_subset(y[k], substitute = TRUE)
str(target)
stopifnot(target$name == "a", target$idx == 1L, target$exists)
rm(list = c("y", "k"))

## Multiple names, where some do not exist
y <- listenv(a = 1, b = 2)
target <- parse_env_subset(y[c("a", "zz")], substitute = TRUE)
str(target)
stopifnot(identical(target$name, c("a", "zz")),
          identical(target$idx, c(1L, NA_integer_)),
          identical(unname(target$exists), c(TRUE, FALSE)))

y <- listenv()
length(y) <- 2L
target <- parse_env_subset(y[c("a", "b")], substitute = TRUE)
str(target)
stopifnot(identical(target$name, c("a", "b")),
          all(is.na(target$idx)),
          !any(target$exists))
rm(list = "y")

## Fractional indices are truncated toward zero, as for lists
y <- listenv(a = 1, b = 2, c = 3)
target <- parse_env_subset(y[[1.5]], substitute = TRUE)
str(target)
stopifnot(target$name == "a", target$idx == 1L, target$exists)

target <- parse_env_subset(y[c(0.5, 2.9)], substitute = TRUE)
str(target)
stopifnot(identical(target$name, "b"), target$idx == 2L, target$exists)

target <- parse_env_subset(y[-1.5], substitute = TRUE)
str(target)
stopifnot(identical(target$name, c("b", "c")), all(target$idx == 2:3))

res <- tryCatch(parse_env_subset(y[[0.5]], substitute = TRUE), error = identity)
stopifnot(inherits(res, "error"),
          grepl("zero", conditionMessage(res)))
rm(list = "y")

## An empty subset selects all elements for [, but a NULL subset
## selects nothing, as for lists
y <- listenv(a = 1, b = 2)
target <- parse_env_subset(y[], substitute = TRUE)
str(target)
stopifnot(all(target$idx == 1:2), all(target$exists))

target <- parse_env_subset(y[NULL], substitute = TRUE)
str(target)
stopifnot(length(target$idx) == 0L, length(target$exists) == 0L)

i <- NULL
target <- parse_env_subset(y[i], substitute = TRUE)
str(target)
stopifnot(length(target$idx) == 0L, length(target$exists) == 0L)

## ... whereas both are invalid for [[, as for lists
res <- tryCatch(parse_env_subset(y[[]], substitute = TRUE), error = identity)
stopifnot(inherits(res, "error"))

res <- tryCatch(parse_env_subset(y[[NULL]], substitute = TRUE),
                error = identity)
stopifnot(inherits(res, "error"))

res <- tryCatch(parse_env_subset(y[[i]], substitute = TRUE), error = identity)
stopifnot(inherits(res, "error"))
rm(list = c("y", "i"))

## Odds and ends
#target <- parse_env_subset(x[[""]], substitute = TRUE)
#str(target)
#stopifnot(length(target$idx) == 1L, !target$exists)

message("*** parse_env_subset() on listenv ... DONE")


## - - - - - - - - - - - - - - - - - - - - - - - - - -
## Exception handling
## - - - - - - - - - - - - - - - - - - - - - - - - - -
message("*** parse_env_subset() - exceptions ...")

x <- new.env()
x$a <- 1

res <- tryCatch({
  parse_env_subset(x[], substitute = TRUE)
}, error = identity)
stopifnot(inherits(res, "error"))

res <- tryCatch({
  parse_env_subset(x[[]], substitute = TRUE)
}, error = identity)
stopifnot(inherits(res, "error"))

res <- tryCatch({
  parse_env_subset(x[""], substitute = TRUE)
}, error = identity)
stopifnot(inherits(res, "error"))

res <- tryCatch({
  parse_env_subset(x[[""]], substitute = TRUE)
}, error = identity)
stopifnot(inherits(res, "error"))

res <- tryCatch({
  parse_env_subset(x[[1]], substitute = TRUE)
}, error = identity)
stopifnot(inherits(res, "error"))

res <- tryCatch({
  parse_env_subset(x[[TRUE]], substitute = TRUE)
}, error = identity)
stopifnot(inherits(res, "error"))

res <- tryCatch({
  parse_env_subset(x[[c("a", "a")]], substitute = TRUE)
}, error = identity)
stopifnot(inherits(res, "error"))


x <- listenv()

res <- tryCatch({
  parse_env_subset(x[""], substitute = TRUE)
}, error = identity)
stopifnot(inherits(res, "error"))

res <- tryCatch({
  parse_env_subset(x[[""]], substitute = TRUE)
}, error = identity)
stopifnot(inherits(res, "error"))

res <- tryCatch(target <- parse_env_subset(x[[0]], substitute = TRUE),
                error = identity)
stopifnot(inherits(res, "error"))

## Any name is a valid variable name, as for assign(), including
## non-syntactic names, e.g. listenv("1a" = 1)
ys <- list(
  listenv("1a" = 1, "_a" = 2, "a b" = 3),
  as.listenv(list("1a" = 1, "_a" = 2, "a b" = 3))
)
for (y in ys) {
  for (name in names(y)) {
    target <- parse_env_subset(name, envir = y, substitute = FALSE)
    stopifnot(identical(target$envir, y), target$name == name,
              target$idx == match(name, names(y)), target$exists)

    target <- parse_env_subset(as.symbol(name), envir = y, substitute = FALSE)
    stopifnot(identical(target$envir, y), target$name == name,
              target$idx == match(name, names(y)), target$exists)
  }
}
rm(list = "ys")

target <- parse_env_subset("_a", substitute = TRUE)
stopifnot(target$name == "_a", !target$exists)

## Argument 'is_variable' is ignored
target <- parse_env_subset("_a", substitute = TRUE, is_variable = FALSE)
stopifnot(target$name == "_a", !target$exists)

res <- tryCatch(target <- parse_env_subset(1:10, envir = x, substitute = FALSE),
                error = identity)
stopifnot(inherits(res, "error"))

res <- tryCatch(
  target <- parse_env_subset(c("a", "b"), envir = x, substitute = FALSE),
  error = identity)
stopifnot(inherits(res, "error"))

res <- tryCatch(target <- parse_env_subset(x@a, substitute = TRUE),
                error = identity)
stopifnot(inherits(res, "error"))

## Object not found
if (exists("nonexistent_obj_xyz", envir = globalenv())) {
  rm("nonexistent_obj_xyz", envir = globalenv())
}
res <- tryCatch(parse_env_subset(nonexistent_obj_xyz[["a"]], substitute = TRUE),
                error = identity)
stopifnot(inherits(res, "error"))

## Object not an environment
z_not_env <- 42
res <- tryCatch(parse_env_subset(z_not_env[["a"]], substitute = TRUE),
                error = identity)
stopifnot(inherits(res, "error"))
rm(z_not_env)

## [[ with non-existing symbol in envir
x <- listenv()
res <- tryCatch(parse_env_subset(x[[nonexistent_var_xyz]], substitute = TRUE),
                error = identity)
stopifnot(inherits(res, "error"))

## NA in subset
x <- listenv()
x[[1]] <- 1
res <- tryCatch(parse_env_subset(x[[NA]], substitute = TRUE), error = identity)
stopifnot(inherits(res, "error"))

## Unknown dimnames in multi-dim
x <- as.listenv(1:6)
dim(x) <- c(2, 3)
dimnames(x) <- list(c("a", "b"), c("c", "d", "e"))
res <- tryCatch(parse_env_subset(x[["z", "c"]], substitute = TRUE),
                error = identity)
stopifnot(inherits(res, "error"))

## Negative indices with [[ on multi-dim
res <- tryCatch(parse_env_subset(x[[-1, 1]], substitute = TRUE),
                error = identity)
stopifnot(inherits(res, "error"))

## Mixed pos/neg in multi-dim [
res <- tryCatch(parse_env_subset(x[c(-1, 1), 1], substitute = TRUE),
                error = identity)
stopifnot(inherits(res, "error"))

## Negative indices in 1D [[
x <- listenv()
x[1:3] <- 1:3
res <- tryCatch(parse_env_subset(x[[-1]], substitute = TRUE), error = identity)
stopifnot(inherits(res, "error"))

## Mixed pos/neg in 1D [
res <- tryCatch(parse_env_subset(x[c(-1, 1)], substitute = TRUE),
                error = identity)
stopifnot(inherits(res, "error"))

## Multi-dim subset on non-listenv environment
x <- new.env()
res <- tryCatch(parse_env_subset(x[1, 2], substitute = TRUE), error = identity)
stopifnot(inherits(res, "error"))

## Numeric index with listenv 'envir'
x <- listenv(a = 1, b = 2)
res <- parse_env_subset(1, envir = x, substitute = TRUE)
stopifnot(identical(res$name, "a"), res$idx == 1, res$exists)

## Unsupported operator
x <- listenv()
res <- tryCatch(parse_env_subset(foo(x, 1), substitute = TRUE),
                error = identity)
stopifnot(inherits(res, "error"))

## Operator '$' with more than two arguments
expr <- call("$", quote(x), quote(a), quote(b))
res <- tryCatch(parse_env_subset(expr, substitute = FALSE), error = identity)
stopifnot(inherits(res, "error"))

## Non-existing symbol used as subscript
x <- listenv(a = 1)
res <- tryCatch(parse_env_subset(x[non_existing_symbol], substitute = TRUE),
                error = identity)
stopifnot(inherits(res, "error"))

## Expressions that do not specify a target give an informative error
a <- 1
exprs <- list(
  quote(f()),
  quote(TRUE),
  quote(NULL),
  quote(NA),
  quote(f(a)),
  quote(-a),
  quote((a)),
  quote(!a)
)
for (expr in exprs) {
  code <- paste(deparse(expr), collapse = "")
  res <- tryCatch(parse_env_subset(expr, substitute = FALSE), error = identity)
  stopifnot(
    inherits(res, "error"),
    grepl("Invalid syntax", conditionMessage(res), fixed = TRUE),
    grepl(sQuote(code), conditionMessage(res), fixed = TRUE),
    is.null(conditionCall(res))
  )
}
rm(list = "a")

message("*** parse_env_subset() - zero-length subset of a regular environment ...")

e <- new.env()
expr <- quote(e[character(0)])
res <- tryCatch(parse_env_subset(expr, substitute = FALSE), error = identity)
stopifnot(
  inherits(res, "error"),
  grepl("Invalid subset", conditionMessage(res), fixed = TRUE),
  is.null(conditionCall(res))
)
rm(list = c("e", "expr", "res"))

message("*** parse_env_subset() - zero-length subset of a regular environment ... DONE")

message("*** parse_env_subset() - exceptions ... DONE")


## Cleanup
rm(list = setdiff(ls(envir = globalenv()), ovars), envir = globalenv())
