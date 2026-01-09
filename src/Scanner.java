import java_cup.runtime.*;
import java.io.*;

class Scanner implements java_cup.runtime.Scanner {
  private StreamTokenizer tokenizer;
  private int yyline = 0;
  private int yycolumn = 0;

  Scanner(Reader in) {
    tokenizer = new StreamTokenizer(in);
    tokenizer.resetSyntax();
    tokenizer.wordChars('a', 'z');
    tokenizer.wordChars('A', 'Z');
    tokenizer.wordChars('0', '9');
    tokenizer.whitespaceChars(0, ' ');
    tokenizer.ordinaryChar('.');
    tokenizer.ordinaryChar('-');
    tokenizer.parseNumbers();
  }

  private Symbol symbol(int type) {
    return new Symbol(type, yyline, yycolumn);
  }

  private Symbol symbol(int type, Object value) {
    return new Symbol(type, yyline, yycolumn, value);
  }

  public Symbol next_token() throws IOException {
    int token = tokenizer.nextToken();

    switch (token) {
      case StreamTokenizer.TT_EOF:
        return null;

      case StreamTokenizer.TT_NUMBER:
        return symbol(sym.NUMBER, tokenizer.nval);

      case StreamTokenizer.TT_WORD:
        String word = tokenizer.sval;
        if (word.equals("sin")) {
          return symbol(sym.SIN);
        } else if (word.equals("cos")) {
          return symbol(sym.COS);
        } else if (word.equals("pow")) {
          return symbol(sym.POW);
        }
        // Try to parse as number if it's numeric
        try {
          double val = Double.parseDouble(word);
          return symbol(sym.NUMBER, val);
        } catch (NumberFormatException e) {
          throw new Error("Unknown identifier: " + word);
        }

      case '+':
        return symbol(sym.PLUS);
      case '-':
        return symbol(sym.MINUS);
      case '*':
        return symbol(sym.MULT);
      case '/':
        return symbol(sym.DIV);
      case '(':
        return symbol(sym.LPAREN);
      case ')':
        return symbol(sym.RPAREN);
      case ',':
        return symbol(sym.COMMA);
      case '.':
        // Handle decimal point - peek ahead
        int next = tokenizer.nextToken();
        if (next == StreamTokenizer.TT_NUMBER) {
          // This is a decimal number
          return symbol(sym.NUMBER, tokenizer.nval);
        }
        tokenizer.pushBack();
        throw new Error("Unexpected character: .");

      default:
        if (token >= 0 && token <= 255) {
          throw new Error("Illegal character: " + (char) token);
        }
        throw new Error("Unknown token: " + token);
    }
  }
}
