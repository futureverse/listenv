#' Transpose a 'listenv' array by permuting its dimensions
#'
#' @param a,x (listenv) The list environment to be transposed
#'
#' @param perm (integer vector) An index vector of length `length(dim(a))`.
#' If `NULL` (default), the order of the dimensions is reversed.
#'
#' @param \ldots Additional arguments passed to [base::aperm()].
#'
#' @return Returns a list environment with permuted dimensions
#'
#' @section Modifies the argument:
#' Contrary to [base::aperm()] and [base::t()], these functions currently
#' change the list environment passed to them, in addition to returning it.
#' This may change in a future release. To keep the original, transpose a
#' copy, cf. Section 'Reference semantics' in [listenv()].
#'
#' @seealso
#' These functions work like [base::aperm()] and [base::t()].
#'
#' @examples
#' x <- as.listenv(1:6)
#' dim(x) <- c(2, 3)
#' dimnames(x) <- list(letters[1:2], LETTERS[1:3])
#' print(x)
#' print(as.list(x))
#'
#' x <- t(x)
#' print(as.list(x))
#'
#' x <- aperm(x)  ## reverses the dimensions
#' print(dim(x))  ## 2 3
#'
#' @aliases t.listenv
#' @export
aperm.listenv <- function(a, perm = NULL, ...) {
  dim <- dim(a)
  if (is.null(dim)) {
    stop("Argument 'a' must be a matrix or an array")
  }
  ndim <- length(dim)

  ## Reverse the order of the dimensions by default, as base::aperm() does
  if (is.null(perm)) perm <- rev(seq_len(ndim))

  if (length(perm) != ndim) {
    stopf("Length of argument 'perm' does not match the dimension of 'a': %s != %s", length(perm), ndim)
  }

  if (any(perm < 1 | perm > ndim)) {
    stop("Argument 'perm' specified dimensions out of range")
  }

  if (anyDuplicated(perm) > 0L) {
    stop("Argument 'perm' must not contain duplicates")
  }

  ## Nothing to do?
  if (all(perm == seq_len(ndim))) return(a)

  ## Remap
  idxs <- seq_len(prod(dim))
  dim(idxs) <- dim
  dimnames(idxs) <- dimnames(a)
  idxs <- aperm(idxs, perm = perm, ...)
  map <- mapping(a)
  map <- map[idxs]
  mapping(a) <- map
  map <- NULL

  attr(a, "dim.") <- dim(idxs)
  attr(a, "dimnames.") <- dimnames(idxs)
  idxs <- NULL
  
  a
}

#' @rdname aperm.listenv
#' @export
t.listenv <- function(x) {
  dim <- attr(x, "dim.")
  ndim <- length(dim)
  if (ndim == 0L) {
    attr(x, "dim.") <- c(1L, length(x))
    attr(x, "dimnames.") <- list(NULL, names(x))
  } else if (ndim == 1L) {
    attr(x, "dim.") <- c(1L, dim)
    attr(x, "dimnames.") <- list(NULL, attr(x, "dimnames.")[[1]])
  } else if (ndim == 2L) {
    dim <- rev(dim)
    idxs <- matrix(seq_len(prod(dim)), nrow = dim[1], ncol = dim[2], byrow = TRUE)
    map <- mapping(x)
    map <- map[idxs]
    mapping(x) <- map
    map <- NULL
    attr(x, "dim.") <- dim
    attr(x, "dimnames.") <- rev(attr(x, "dimnames."))
  } else {
    stop("Argument 'x' is not a matrix")
  }
  x
}
