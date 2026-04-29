#import "@preview/typslides:1.3.3": *

// Project configuration
#show: typslides.with(
  ratio: "16-9",
  theme: "darky",
  font: "Liberation Serif",
  font-size: 20pt,
  link-style: "color",
  show-progress: false,
)

// The front slide is the first slide of your presentation
#front-slide(
  title: "An Introduction to λ-Calculus",
  subtitle: [Pronounced: _Lambda_ Calculus],
  authors: "Daniel Li",
  info: [MBHS Math Team Lecture 4/29/2026],
)

#slide(title: "What is λ-Calculus?")[
  - Invented by Alonzo Church in the 1930s as a *formal model of computation*, came before electronic computers,

  - Equivalent to Turing machines for mathematical proofs as models for computation: *Church-Turing thesis* on computability/calculability,

  - While Turing machines are built on having a *state/tape*, λ-Calculus is built on *functions*,

  - *Everything is a function*, there are no numbers or loops or data, though those can be represented
]

#slide(title: "Syntax")[
  λ-Calculus is defined to have only three things
  - *Variables*: $x$, $y$, etc.
    - Represent _any valid lambda term_

  - *Abstractions (function definition)*: $lambda x . space t$
    - $lambda$ indicates the start of a abstraction/function
    - $x$ is the _parameter_ variable of the abstraction/function
    - $t$ is a _lambda term_, or the abstraction/function's _body_

  - *Application (calling a function)*: $(f space a)$
    - $f$ and $a$ are lambda terms, $(f space a)$ applies the function $f$ onto the argument $a$

  *Valid* lambda terms are lambda terms that can be obtained from these three rules
]

#slide(title: "Notation Tips and Currying")[
  - Application is left-associative: $f space a space b = ((f space a) space b)$

  - The body of an abstraction extends as far right as possible from the $lambda$: \
    $quad lambda x. space lambda y. space x space y = lambda x. space (lambda y. (x space y))$

  - Multi-Argument functions are done through *currying*, where $lambda$s are nested:
    - If we wanted to create a function that takes in two inputs $x$ and $y$ and returns $x + y$ we would use: $lambda x. space lambda y. space x + y$
    - We can see this working by applying it to 1 and 2: \
       $quad (lambda x. space lambda y. space x + y) space 1 space 2 = (lambda y. space 1 + y) space 2 = 1 + 2$
]

#slide(title: "Alpha, Beta, Eta")[
  λ-Calculus gives us three tools for working with lambda terms:
  
  - *Alpha conversion* ($alpha$-conversion / renaming):
    - $lambda x. space x$ is the same as $lambda y. space y$
    - We can rename variables to avoid reusing and having collisions
  
  - *Beta reduction* ($beta$-reduction / mechanism for evaluation):
    - $(lambda x. space M) space N$ becomes $M [x := N]$
    - The argument $x$ in the abstraction body $M$ is substituted with $N$
    - This is how computing is done, program executions are just $beta$-reductions
    - Example: $(lambda x. space lambda y. space x + y) space 1 space 2 = (lambda y. space 1 + y) space 2 = 1 + 2$

  - *Eta conversion* ($eta$-conversion / extentionality)
    - Eta Reduction: $lambda x. space f space x$ becomes $f$, eliminates unnecessary lambda abstraction
    - Eta Expansion: $f$ becomes $lambda x. space f space x$, used for type matching (more on that later!)
]

// Focus slide
#focus-slide[
  Now, we can build everything, using only \ λ-Calculus!
]

#slide(title: "Booleans (Church Booleans)")[
  We can define TRUE and FALSE to be the following lambda terms:
  
  - $"TRUE" = lambda a. space lambda b. space a$
    - Two args, return first
  
  - $"FALSE" = lambda a. space lambda b. space b$
    - Two args, return second

  We can then make an if else statement like so:
  
  $quad "IFELSE" = lambda b. space lambda t. space lambda f. space b space t space f$

  From here, we can also derive boolean operators: AND, OR, NOT, etc.
  
  Try deriving NOT (hint: this will be a function with one input and output, both of which are booleans)
]

#slide(title: "Boolean Algebra")[
  - $"NOT" = lambda x. space x "FALSE" "TRUE"$

  - $"AND" = lambda x. space lambda y. space x space y "FALSE"$

  - $"OR" = lambda x. space lambda y. space x "TRUE" y$
]

#slide(title: "Natural Numbers (Church Numerals)")[
  We define the natural numbers $NN = {0, 1, 2, dots}$ such that each natural number $n$ is a two argument function that applies the first argument $n$ times to the second:
  - $0 = lambda f. space lambda x. space x$
  - $1 = lambda f. space lambda x. space f space x$
  - $2 = lambda f. space lambda x. space f space f space x$
  - $n = lambda f. space lambda x. space f^n space x$

  We can then do math:
  
  - Define the succession function SUCC, which given $n$ returns $n + 1$, as: \ $quad "SUCC" = lambda n. space lambda f. space lambda x. space f space (n space f space x)$
  
  - Define addition ($m + n$) as repeated succession: \ $quad "PLUS" = lambda m. space lambda n. space m "SUCC" n$

  - Try defining multiplication ($m times n$) as repeated addition.
]

#slide(title: "Multiplication")[
  Answer: We repeatedly add $n$ to 0, $m$ times.

  $quad "MULT" = lambda m. space lambda n. space m ("PLUS" n) space 0$
]
#slide(title: "Recursion")[
  "What if we want to implement loops or recursion?"

  Let's try to implement the factorial function FAC:
  ```python
def FAC(n: int) -> int:
  if (n == 0):
    return 1
  else:
    return n * FAC(n - 1)
  ```

  To deal with the base case, let's say we have a function IS_ZERO that returns TRUE when applied to 0 and FALSE when it is applied to another number. When IS_ZERO of $n$ is TRUE, FAC returns 1, otherwise it returns $n$ times FAC of $n - 1$:
  
  $quad "FAC" = lambda n. space ("IS_ZERO" n) space 1 space (times n space ("FAC" (n - 1)))$

  But λ-Calculus does not allow for this kind of self-referential function definition!
]

#slide(title: "Fixed Points")[
  For real numbered functions $f: RR -> RR$, a fixed point is an $x in RR$ such that $x = f(x)$.
  
  A *fixed-point/fixpoint combinator* is a function that can find these fixed points. Taking in a function as an argument, a fixpoint combinator returns a fixed point of that argument function.
  
  i.e. for a fixed point combinator $"fix"$ and the function $f$, then $("fix" f)$ is a fixed point of $f$:

  $quad "fix" f = f space ("fix" f)$

  The function $sin(x)$ has one fixed point at $x = 0$, the function $x$ has infinitely many, and the function $x^2 + 1$ has none.
  
  We will see however, in λ-Calculus, every function has exactly one fixed point, and we can find it by defining a fixpoint combinator in λ-Calculus: the Y Combinator.
]

#slide(title: "The Y Combinator")[
  We define Haskell Curry's Y Combinator to be the following function

  $quad "Y" = lambda f. space (lambda x. space f space (x space x))(lambda x. space f space (x space x))$

  Let us confirm it is a fixpoint combinator by applying it to the function $g$

  $quad "Y" g &= (lambda f. space (lambda x. space f space (x space x))(lambda x. space f space (x space x))) space g \
              &=_beta (lambda x. space g space (x space x))(lambda x. space g space (x space x)) \
              &=_beta g space (lambda x. space g space (x space x))(lambda x. space g space (x space x)) \
              &equiv g space ("Y" g)$
  
  Thus Y is a fixpoint combinator in λ-Calculus for any function: $"Y" g = g space ("Y" g)$
]

#slide(title: "Recursion Using The Y Combinator")[
  Recall our attempted definition of FAC:

  $quad "FAC" = lambda n. space ("IS_ZERO" n) space 1 space (times n space ("FAC" (n - 1)))$

  Now we define the function F to be:
  
  $quad "F" = lambda f. space (lambda n. space ("IS_ZERO" n) space 1 space (times n space (f space (n - 1))))$

  Applying the Y Combinator we get:

  $quad "Y" "F" = "F" ("Y" "F") =_beta lambda n. space ("IS_ZERO" n) space 1 space (times n space (("Y" "F") space (n - 1)))$

  *Y F is FAC!* We can therefore define *recursive functions*, and thus *loops*, in λ-Calculus!
]

// Focus slide
#focus-slide[
  Why does this matter?
]

#slide(title: "Functional Programming")[
  Functional programming is built around λ-calculus and the idea that computation happens by *evaluating expressions* instead of executing instructions in sequence (that would be imperative programming).

  In functional programming languages like Haskell, OCaml, and F\#, functions are just lambda terms with nicer syntax.

  These languages are based on λ-calculus concepts:
  - *Functions are first-class values*: so they can be passed as arguments, returned from functions, and stored in variables.
  - *Immutability*: there is no state, variables cannot change, computation is done through subsititution into functions ($beta$-reduction). This results in deterministic and *safe* programs.
  - There are higher order functions that take in functions as inputs: `map`, `filter`, `fold`

  Even imperative languages like Python, JavaScript (ew!), and Rust have taken inspiration.
]

#slide(title: "Example in Haskell")[
 One functional programming language is *Haskell*, named after mathematician and computer scientist Haskell Curry, after whom currying is also named.

  Here is the implementation of factorial using the Y Combinator in the Haskell Interpreter:

  ```haskell
    $ ghci
    GHCi, version 9.8.4: https://www.haskell.org/ghc/  :? for help
    ghci> let y g = g (y g)
    ghci> let almostFactorial f n = if n == 0 then 1 else n * f(n - 1)
    ghci> let factorial = y almostFactorial
    ghci> factorial 3
    6
    ghci> factorial 5
    120
    ghci> factorial 10
    3628800
    ghci>
  ```
]

#slide(title: "The Curry-Howard Correspondence and LEAN")[
  Using functional programming, we can even do math proofs, in languages such as LEAN. This is based on the *Curry-Howard correspondence*, which is a direct relationship between mathematical proofs and computer programs.
  
  _*Propositions are types, Proofs are programs*_
  
#table(
  columns: (1fr, 1fr),
  stroke: (x, y) => if y == 0 {
    (bottom: 0.7pt + black)
  },
  table.header([*Logic*], [*Programming*]),
  [Proposition of `A`], [Type `A`],
  [Proof of `A`], [Term of type `A`],
  [`A -> B` (implication)], [Function type `A -> B`],
  [`A ∧ B` (and)], [Product type `(A, B)`],
  [`A ∨ B` (or)], [Sum type `A | B`],
)

LEAN is a proof assistant, which is a functional programming language where the *type checker enforces mathematical consistency*. If the code compiles, the proof is correct, and *if a function of type `A` can be created, then the proposition of `A` is true.*
]

// Focus slide
#focus-slide[
  A monad is just a monoid in the category of endofunctors
]
