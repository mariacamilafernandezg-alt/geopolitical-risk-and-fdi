# Independent reconstruction using base R. Run inside the project directory.
d <- read.csv("panel.csv")
stopifnot(nrow(d)==441, !anyDuplicated(d[c("country","year")]))
# Hold essay Table 4.4 cutoffs fixed across samples.
d$shock <- as.integer(d$vol > .5158)
d$broad <- as.integer(d$vol > .3667)
stopifnot(sum(d$shock)==6, sum(d$broad)==9, sum(complete.cases(d))==434)
controls <- c("logGDP","inflation","trade_open","polyarchy")
estimate <- function(label, terms, target, data=d){
  fit <- lm(reformulate(c(terms,"factor(country)","factor(year)"),"fdi"),data)
  X <- model.matrix(fit)
  id <- model.frame(fit)[["factor(country)"]]
  scores <- rowsum(X*resid(fit),id)
  G <- nrow(scores)
  N <- nrow(X)
  # Country clusters, with nested country effects excluded from parameter count.
  K <- ncol(X)-G+1
  bread <- solve(crossprod(X))
  V <- bread %*% crossprod(scores) %*% bread * G/(G-1)*(N-1)/(N-K)
  se <- sqrt(V[target,target])
  b <- unname(coef(fit)[target])
  data.frame(model=label,term=target,N,clusters=G,estimate=b,se,
             p=2*pt(-abs(b/se),G-1))
}
a <- c("vol",controls)
out <- rbind(estimate("Baseline","gpr","gpr"),
 estimate("Adjusted",c("gpr",controls),"gpr"),
 estimate("Volatility",a,"vol"),
 estimate("Extreme",c(a,"shock"),"shock"),
 estimate("Without Russia",c(a,"shock"),"shock",subset(d,country!="RUS")),
 estimate("Broader threshold",c(a,"broad"),"broad"))
print(out)
write.csv(out,"results.csv",row.names=FALSE)
