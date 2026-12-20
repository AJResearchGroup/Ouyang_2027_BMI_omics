# Read a one-column CSV of withdrawn participant IDs, with or without
# an f.eid/eid header. Fail on unexpected formats rather than silently
# dropping participants. Run only in the authorised data environment.
read_withdrawals <- function(path) {
  x <- read.csv(path, header = FALSE, colClasses = "character",
                na.strings = character(0), fill = FALSE,
                strip.white = TRUE, blank.lines.skip = TRUE)
  if (ncol(x) != 1L) stop("Expected a one-column withdrawal file")
  ids <- trimws(x[[1L]])
  if (length(ids) && tolower(ids[1L]) %in% c("f.eid", "eid")) {
    ids <- ids[-1L]
  }
  if (anyNA(ids) || any(!grepl("^[0-9]+$", ids))) {
    stop("Unexpected format in withdrawal file; verify locally")
  }
  data.frame(f.eid = ids, stringsAsFactors = FALSE)
}
