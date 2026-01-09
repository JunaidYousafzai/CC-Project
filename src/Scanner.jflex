import java_cup.runtime.*;

%%

%class Scanner
%unicode
%cup
%line
%column

%{
  private Symbol symbol(int type) {
    return new Symbol(type, yyline, yycolumn);
  }
  private Symbol symbol(int type, Object value) {
    return new Symbol(type, yyline, yycolumn, value);
  }
%}

LineTerminator = \r|\n|\r\n
WhiteSpace     = {LineTerminator} | [ \t\f]
Number         = [0-9]+(\.[0-9]+)?

%%

<YYINITIAL> {
  /* keywords */
  "sin"          { return symbol(sym.SIN); }
  "cos"          { return symbol(sym.COS); }
  "pow"          { return symbol(sym.POW); }

  /* operators */
  "+"            { return symbol(sym.PLUS); }
  "-"            { return symbol(sym.MINUS); }
  "*"            { return symbol(sym.MULT); }
  "/"            { return symbol(sym.DIV); }
  "("            { return symbol(sym.LPAREN); }
  ")"            { return symbol(sym.RPAREN); }
  ","            { return symbol(sym.COMMA); }

  /* numeric literals */
  {Number}       { return symbol(sym.NUMBER, Double.valueOf(yytext())); }

  /* whitespace */
  {WhiteSpace}   { /* ignore */ }
}

/* error fallback */
[^]              { throw new Error("Illegal character <"+yytext()+">"); }
