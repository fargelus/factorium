USING: io kernel math math.order prettyprint ;
IN: scratchpad

! This is a comment

! Like Forth, all programming is done by manipulating the stack.
! Stating a literal value pushes it onto the stack.

5 2 3 56 76 23 65 ! No output, but stack is printed out in interactive mode

! Those numbers get added to the stack, from left to right.
! .s prints out the stack non-destructively.

.s

nl ! new line

! Arithmetic works by manipulating data on the stack.
5 4 + ! No output

! `.` pops the top result from the stack and prints it.

. ! 9

nl

! More examples of arithmetic:
6 7 * . ! 42
1360 23 - . ! 1337
12 12 / . ! 1
13 2 mod . ! 1

99 neg . ! -99
-99 abs . ! 99
52 23 max . ! 52
52 23 min . ! 23

! A number of words are provided to manipulate the stack, collectively known as shuffle words.
nl
3 dup - . ! duplicate the top item (1st now equals 2nd): 3 - 3
2 5 swap / . ! swap the top two items and divide: 5 / 2
4 0 drop 2 / . ! drop the top item and divide: 4 / 2
1 2 3 nip . ! remove the first two items from the bottom of the stack: 3 
1 2 3 4 2 pick . ! copy the 2nd item from the top of the stack: 3

! Creating Words
! The `:` word sets Factor into compile mode until it sees the `;` word.

: square ( n -- n ) dup * ; ! This defines a new word called `square` that squares a number.
5 square . ! 25

\ square see ! This shows the definition of the word `square`.

! After the name of the word to create, the declaration between brackets gives the stack effect.
! We can use whatever names we like inside the declaration:
: weirdsquare ( camel -- llama ) dup * ;

! Provided their count matches the word's stack effect:
! : doubledup ( a -- b ) dup dup ; ! Error: Stack effect declaration is wrong
: doubledup ( a -- a a a ) dup dup ; ! Ok
: weirddoubledup ( i -- am a fish ) dup dup ; ! Also Ok

5 doubledup .

! Where Factor differs from Forth is in the use of quotations.
! A quotation is a block of code that is pushed on the stack as a value.
! [ starts quotation mode; ] ends it.
[ 2 + ] ! Quotation that adds 2 is left on the stack
4 swap call . ! 6