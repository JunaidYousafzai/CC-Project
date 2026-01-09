# 📖 Technical Documentation

## Detailed Technical Guide for Scientific Calculator

This document provides in-depth technical information about the calculator's implementation, architecture, and inner workings.

---

## Table of Contents

1. [Compiler Theory Background](#compiler-theory-background)
2. [Lexical Analysis (Scanner)](#lexical-analysis-scanner)
3. [Syntax Analysis (Parser)](#syntax-analysis-parser)
4. [Semantic Actions](#semantic-actions)
5. [Error Handling](#error-handling)
6. [Web Interface](#web-interface)
7. [Performance Considerations](#performance-considerations)

---

## Compiler Theory Background

### Compilation Phases

Our calculator implements the first two phases of a traditional compiler:

```
Input String
     ↓
┌─────────────────────┐
│ Lexical Analysis    │ ← Scanner (JFlex)
│ (Scanning)          │
└──────────┬──────────┘
           │ Token Stream
           ↓
┌─────────────────────┐
│ Syntax Analysis     │ ← Parser (CUP)
│ (Parsing)           │
└──────────┬──────────┘
           │ Parse Tree
           ↓
┌─────────────────────┐
│ Semantic Analysis   │ ← Evaluation
│ (Evaluation)        │
└──────────┬──────────┘
           │
           ▼
        Result
```

---

## Lexical Analysis (Scanner)

### Scanner.jflex Specification

#### Header Section
```jflex
import java_cup.runtime.*;
```
Imports CUP runtime for Symbol class used in token generation.

#### Options Section
```jflex
%class Scanner        // Generated class name
%unicode              // Unicode support
%cup                  // CUP compatibility mode
%line                 // Track line numbers
%column               // Track column numbers
```

#### User Code Section
```jflex
%{
  private Symbol symbol(int type) {
    return new Symbol(type, yyline, yycolumn);
  }
  
  private Symbol symbol(int type, Object value) {
    return new Symbol(type, yyline, yycolumn, value);
  }
%}
```

Helper methods to create Symbol objects with position information.

#### Macro Definitions
```jflex
LineTerminator = \r|\n|\r\n
WhiteSpace     = {LineTerminator} | [ \t\f]
Number         = [0-9]+(\.[0-9]+)?
```

Regular expressions for common patterns.

#### Lexical Rules
```jflex
<YYINITIAL> {
  "sin"          { return symbol(sym.SIN); }
  "cos"          { return symbol(sym.COS); }
  "pow"          { return symbol(sym.POW); }
  "+"            { return symbol(sym.PLUS); }
  "-"            { return symbol(sym.MINUS); }
  "*"            { return symbol(sym.MULT); }
  "/"            { return symbol(sym.DIV); }
  "("            { return symbol(sym.LPAREN); }
  ")"            { return symbol(sym.RPAREN); }
  ","            { return symbol(sym.COMMA); }
  {Number}       { return symbol(sym.NUMBER, Double.valueOf(yytext())); }
  {WhiteSpace}   { /* ignore */ }
}

[^]              { throw new Error("Illegal character <"+yytext()+">"); }
```

### Token Generation Process

**Example**: Input `"3 + 4 * 2"`

1. Scanner reads `3` → Matches `{Number}` → Returns `Symbol(NUMBER, 3.0)`
2. Scanner reads ` ` → Matches `{WhiteSpace}` → Ignored
3. Scanner reads `+` → Matches `"+"` → Returns `Symbol(PLUS)`
4. Scanner reads ` ` → Matches `{WhiteSpace}` → Ignored
5. Scanner reads `4` → Matches `{Number}` → Returns `Symbol(NUMBER, 4.0)`
6. Scanner reads ` ` → Matches `{WhiteSpace}` → Ignored
7. Scanner reads `*` → Matches `"*"` → Returns `Symbol(MULT)`
8. Scanner reads ` ` → Matches `{WhiteSpace}` → Ignored
9. Scanner reads `2` → Matches `{Number}` → Returns `Symbol(NUMBER, 2.0)`

**Token Stream**: `[NUMBER(3.0), PLUS, NUMBER(4.0), MULT, NUMBER(2.0)]`

---

## Syntax Analysis (Parser)

### Parser.cup Specification

#### Terminal Declarations
```cup
terminal Double NUMBER;
terminal PLUS, MINUS, MULT, DIV, LPAREN, RPAREN, COMMA;
terminal SIN, COS, POW;
```

Declares all terminal symbols (tokens from scanner).

#### Non-Terminal Declarations
```cup
non terminal Double expr;
```

Declares non-terminal symbols (grammar variables).

#### Precedence and Associativity
```cup
precedence left PLUS, MINUS;
precedence left MULT, DIV;
```

Defines operator precedence (higher = tighter binding) and left associativity.

#### Start Symbol
```cup
start with expr;
```

Specifies the grammar's start symbol.

#### Production Rules

**Binary Operations:**
```cup
expr ::= expr:e1 PLUS expr:e2
         {: RESULT = e1 + e2; :}
       | expr:e1 MINUS expr:e2
         {: RESULT = e1 - e2; :}
       | expr:e1 MULT expr:e2
         {: RESULT = e1 * e2; :}
       | expr:e1 DIV expr:e2
         {: RESULT = e1 / e2; :}
```

**Parentheses:**
```cup
       | LPAREN expr:e RPAREN
         {: RESULT = e; :}
```

**Scientific Functions:**
```cup
       | SIN LPAREN expr:e RPAREN
         {: RESULT = Math.sin(e); :}
       | COS LPAREN expr:e RPAREN
         {: RESULT = Math.cos(e); :}
       | POW LPAREN expr:b COMMA expr:e RPAREN
         {: RESULT = Math.pow(b, e); :}
```

**Number Literal:**
```cup
       | NUMBER:n
         {: RESULT = n; :}
```

### Parse Tree Example

**Input**: `3 + 4 * 2`

```
         expr
         /  \
      expr  PLUS  expr
       |           / \
    NUMBER(3)  expr MULT expr
                 |         |
              NUMBER(4) NUMBER(2)
```

**Evaluation** (bottom-up):
1. `NUMBER(4)` → `4.0`
2. `NUMBER(2)` → `2.0`
3. `expr MULT expr` → `4.0 * 2.0` → `8.0`
4. `NUMBER(3)` → `3.0`
5. `expr PLUS expr` → `3.0 + 8.0` → `11.0`

**Result**: `11.0`

---

## Semantic Actions

Semantic actions are Java code executed during parsing to compute results.

### Action Syntax
```cup
expr ::= expr:e1 PLUS expr:e2
         {: RESULT = e1 + e2; :}
```

- `expr:e1` - Labels first expr as `e1`
- `expr:e2` - Labels second expr as `e2`
- `{: ... :}` - Semantic action block
- `RESULT` - Special variable for production result

### Evaluation Strategy

**Bottom-Up Evaluation**: CUP uses LR parsing, evaluating from leaves to root.

**Example**: `sin(0) + cos(0)`

```
1. NUMBER(0) → 0.0
2. SIN LPAREN expr(0.0) RPAREN → Math.sin(0.0) → 0.0
3. NUMBER(0) → 0.0
4. COS LPAREN expr(0.0) RPAREN → Math.cos(0.0) → 1.0
5. expr(0.0) PLUS expr(1.0) → 0.0 + 1.0 → 1.0
```

---

## Error Handling

### Scanner Errors

**Illegal Character Detection:**
```jflex
[^]  { throw new Error("Illegal character <"+yytext()+">"); }
```

Catches any character not matched by other rules.

**Example**:
- Input: `3 + @ 4`
- Error: `Illegal character <@>`

### Parser Errors

**Custom Error Reporting:**
```java
public void report_error(String message, Object info) {
    StringBuilder m = new StringBuilder("Error");
    if (info instanceof java_cup.runtime.Symbol) {
        java_cup.runtime.Symbol s = ((java_cup.runtime.Symbol) info);
        if (s.left >= 0) {
            m.append(" in line "+(s.left+1));
            if (s.right >= 0)
                m.append(", column "+(s.right+1));
        }
    }
    m.append(" : "+message);
    System.err.println(m);
}
```

**Example**:
- Input: `3 + * 4`
- Error: `Error in line 1, column 5 : Syntax error`

---

## Web Interface

### Architecture

```
┌─────────────────────────────────────┐
│     calculator_ui.html              │
│  ┌───────────────────────────────┐  │
│  │  HTML Structure               │  │
│  │  • Calculator layout          │  │
│  │  • History panel              │  │
│  │  • Code viewer                │  │
│  └───────────────────────────────┘  │
│  ┌───────────────────────────────┐  │
│  │  CSS Styling                  │  │
│  │  • macOS-inspired theme       │  │
│  │  • Dark mode colors           │  │
│  │  • Circular buttons           │  │
│  └───────────────────────────────┘  │
│  ┌───────────────────────────────┐  │
│  │  JavaScript Logic             │  │
│  │  • Expression building        │  │
│  │  • Calculation (eval)         │  │
│  │  • History management         │  │
│  │  • Code display               │  │
│  └───────────────────────────────┘  │
└─────────────────────────────────────┘
```

### Key Functions

**Expression Building:**
```javascript
function addToExpression(value) {
    currentExpression += value;
    document.getElementById('expression').textContent = currentExpression;
}
```

**Calculation:**
```javascript
function calculate() {
    if (!currentExpression) return;
    
    try {
        let result = evaluateExpression(currentExpression);
        document.getElementById('result').textContent = formatResult(result);
        addToHistory(currentExpression, result);
    } catch (error) {
        document.getElementById('result').textContent = 'Error';
    }
}
```

**Expression Evaluation:**
```javascript
function evaluateExpression(expr) {
    // Convert to JavaScript Math functions
    let jsExpr = expr
        .replace(/sin\(/g, 'Math.sin(')
        .replace(/cos\(/g, 'Math.cos(')
        .replace(/pow\(/g, 'Math.pow(');
    
    return eval(jsExpr);
}
```

**History Management:**
```javascript
function addToHistory(expr, result) {
    history.unshift({ expr, result });
    if (history.length > 20) history.pop();
    renderHistory();
}
```

---

## Performance Considerations

### Scanner Performance

**DFA-Based Matching**: JFlex generates a Deterministic Finite Automaton (DFA) for efficient pattern matching.

**Time Complexity**: O(n) where n is input length

**Space Complexity**: O(1) for scanner state

### Parser Performance

**LR Parsing**: CUP generates an LR(1) parser with shift-reduce operations.

**Time Complexity**: O(n) for valid inputs

**Space Complexity**: O(n) for parse stack

### Web Interface Performance

**DOM Updates**: Minimized by batching updates

**History Limit**: Capped at 20 items to prevent memory bloat

**Code Highlighting**: Pre-generated HTML to avoid runtime processing

---

## Advanced Topics

### Extending the Grammar

**Adding Square Root:**

1. **Add token to Scanner.jflex:**
```jflex
"sqrt"  { return symbol(sym.SQRT); }
```

2. **Add terminal to Parser.cup:**
```cup
terminal SQRT;
```

3. **Add production rule:**
```cup
expr ::= SQRT LPAREN expr:e RPAREN
         {: RESULT = Math.sqrt(e); :}
```

4. **Regenerate and recompile**

### Custom Operators

**Adding Modulo (%):**

1. **Scanner.jflex:**
```jflex
"%"  { return symbol(sym.MOD); }
```

2. **Parser.cup:**
```cup
terminal MOD;
precedence left MOD;

expr ::= expr:e1 MOD expr:e2
         {: RESULT = e1 % e2; :}
```

---

## Debugging Tips

### Scanner Debugging

**Print Tokens:**
```java
Symbol token;
while ((token = scanner.next_token()) != null) {
    System.out.println("Token: " + token);
}
```

### Parser Debugging

**Enable CUP Debug Mode:**
```bash
java -jar lib/cup-generator.jar -dump -destdir src -parser Parser -symbols sym src/Parser.cup
```

Generates `Parser.output` with state machine details.

---

## References

- [JFlex Manual](https://jflex.de/manual.html)
- [CUP Manual](http://www2.cs.tum.edu/projects/cup/manual.html)
- [Compiler Design Principles](https://en.wikipedia.org/wiki/Compilers:_Principles,_Techniques,_and_Tools)

---

**Last Updated**: December 2025
