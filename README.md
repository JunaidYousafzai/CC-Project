# 🧮 Advanced Scientific Calculator

A beautiful, modern scientific calculator built with **Compiler Construction** principles using **JFlex** (lexical analyzer) and **CUP** (parser generator). Features a stunning glassmorphic UI with purple-pink gradients and comprehensive mathematical functions.

![Calculator Preview](https://img.shields.io/badge/Status-Active-success?style=for-the-badge)
![Java](https://img.shields.io/badge/Java-17+-orange?style=for-the-badge&logo=java)
![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white)
![CSS3](https://img.shields.io/badge/CSS3-1572B6?style=for-the-badge&logo=css3&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black)

---

## ✨ Features

### 🎨 **Modern UI Design**
- **Glassmorphic Interface** - Semi-transparent frosted glass effect with backdrop blur
- **Vibrant Gradient Background** - Stunning purple-to-pink gradient with animated dot pattern
- **macOS-Inspired Design** - Window controls, circular buttons, and smooth animations
- **Dark Mode** - Easy on the eyes with premium dark theme
- **Responsive Layout** - Works perfectly on all screen sizes

### 🔢 **Mathematical Functions**

#### Basic Operations
- ➕ Addition
- ➖ Subtraction
- ✖️ Multiplication
- ➗ Division
- 📊 Percentage
- ➕➖ Sign Toggle

#### Scientific Functions
- **sin(x)** - Sine function
- **cos(x)** - Cosine function
- **tan(x)** - Tangent function
- **√x** - Square root
- **x^y** - Power function
- **log(x)** - Logarithm (base 10)
- **ln(x)** - Natural logarithm
- **π** - Pi constant (3.14159...)

### 🎯 **Additional Features**
- 📜 **Calculation History** - View and reuse previous calculations
- ⌨️ **Keyboard Support** - Full keyboard input support
- 🔄 **Mode Toggle** - Switch between Basic and Scientific modes
- 🎨 **Smooth Animations** - Hover effects and transitions
- 💾 **Auto-Save History** - Keeps last 20 calculations

---

## 🏗️ Architecture

This project demonstrates **Compiler Construction** concepts by implementing a mathematical expression parser:

```
┌─────────────────────────────────────────────────────────┐
│                    User Input                           │
│                  "sin(30) + 5 * 2"                      │
└────────────────────┬────────────────────────────────────┘
                     │
                     ▼
┌─────────────────────────────────────────────────────────┐
│              LEXICAL ANALYSIS (Scanner)                 │
│                    JFlex Scanner                        │
│  • Tokenizes input into meaningful symbols              │
│  • Recognizes numbers, operators, functions             │
│  Output: [SIN, LPAREN, NUMBER(30), RPAREN, PLUS, ...]  │
└────────────────────┬────────────────────────────────────┘
                     │
                     ▼
┌─────────────────────────────────────────────────────────┐
│              SYNTAX ANALYSIS (Parser)                   │
│                     CUP Parser                          │
│  • Builds parse tree from tokens                        │
│  • Validates grammar rules                              │
│  • Handles operator precedence                          │
└────────────────────┬────────────────────────────────────┘
                     │
                     ▼
┌─────────────────────────────────────────────────────────┐
│              SEMANTIC ANALYSIS                          │
│                  Evaluation Engine                      │
│  • Evaluates parse tree                                 │
│  • Performs mathematical operations                     │
│  • Returns final result                                 │
└────────────────────┬────────────────────────────────────┘
                     │
                     ▼
                  Result: 15.5
```

---

## 🛠️ Technology Stack

### Backend (Compiler)
| Technology | Purpose | Description |
|------------|---------|-------------|
| **Java** | Core Language | Main programming language for the compiler |
| **JFlex** | Lexical Analyzer | Generates scanner from `.jflex` specification |
| **CUP** | Parser Generator | Generates LALR parser from `.cup` grammar |

### Frontend (UI)
| Technology | Purpose | Description |
|------------|---------|-------------|
| **HTML5** | Structure | Semantic markup for calculator interface |
| **CSS3** | Styling | Modern styling with gradients, glassmorphism, animations |
| **JavaScript** | Logic | Expression building, evaluation, history management |

---

## 📁 Project Structure

```
CC_Assignment_Calculator/
│
├── 📄 calculator_ui.html          # Main web interface (standalone)
├── 📄 index.html                  # Landing page
│
├── 📂 src/                        # Java source files
│   ├── Scanner.jflex              # Lexical analyzer specification
│   ├── Parser.cup                 # Grammar specification
│   ├── Main.java                  # Entry point for CLI
│   ├── Scanner.java               # Generated scanner (auto-generated)
│   ├── Parser.java                # Generated parser (auto-generated)
│   └── sym.java                   # Symbol definitions (auto-generated)
│
├── 📂 lib/                        # External libraries
│   ├── jflex-full-1.9.1.jar      # JFlex generator
│   ├── cup-generator.jar          # CUP generator
│   └── cup-runtime.jar            # CUP runtime
│
├── 📄 build.bat                   # Build script (Windows)
├── 📄 run.bat                     # Run script (Windows)
├── 📄 calculate.bat               # CLI calculator script
├── 📄 calculate.ps1               # PowerShell calculator script
│
├── 📄 README.md                   # This file
├── 📄 DOCUMENTATION.md            # Technical documentation
├── 📄 DEPLOYMENT.md               # Deployment guide
└── 📄 LICENSE                     # MIT License
```

---

## 🚀 Getting Started

### Prerequisites

- **Java JDK 8+** - [Download here](https://www.oracle.com/java/technologies/downloads/)
- **Web Browser** - Any modern browser (Chrome, Firefox, Edge, Safari)

### Quick Start (Web Interface)

The easiest way to use the calculator:

1. **Simply open the HTML file:**
   ```bash
   # Navigate to the project folder and open
   calculator_ui.html
   ```
   
2. **Or use a local server:**
   ```bash
   # Python 3
   python -m http.server 8000
   
   # Then open: http://localhost:8000/calculator_ui.html
   ```

That's it! The calculator is ready to use. 🎉

### Building from Source (Optional)

If you want to modify the compiler or run the CLI version:

1. **Clone or download the project**

2. **Build the project:**
   ```bash
   # Windows
   build.bat
   
   # This will:
   # 1. Generate Scanner.java from Scanner.jflex
   # 2. Generate Parser.java and sym.java from Parser.cup
   # 3. Compile all Java files
   ```

3. **Run the CLI calculator:**
   ```bash
   # Windows
   calculate.bat
   
   # Or PowerShell
   .\calculate.ps1
   ```

---

## 💡 How to Use

### Web Interface

1. **Basic Calculations:**
   - Click number buttons to build your expression
   - Click operators (+, -, ×, ÷) to perform operations
   - Press `=` or Enter to calculate

2. **Scientific Functions:**
   - Toggle to "Scientific" mode (default)
   - Use functions like `sin(`, `cos(`, `tan(`, `sqrt(`, etc.
   - Example: `sin(30) + sqrt(16)` → Result: `-0.988 + 4 = 3.012`

3. **Using History:**
   - Previous calculations appear in the history panel
   - Click any history item to reload that expression
   - History shows last 5 calculations (stores up to 20)

4. **Keyboard Shortcuts:**
   - `0-9` - Numbers
   - `+ - * /` - Operators
   - `( )` - Parentheses
   - `.` - Decimal point
   - `Enter` - Calculate
   - `Escape` - Clear

### CLI Interface

```bash
# Run the calculator
calculate.bat

# Enter expressions when prompted
Enter expression: 5 + 3 * 2
Result: 11.0

Enter expression: sin(0) + cos(0)
Result: 1.0

Enter expression: pow(2, 8)
Result: 256.0
```

---

## 🎓 Compiler Construction Concepts

This project demonstrates key compiler concepts:

### 1. **Lexical Analysis (Tokenization)**
- **File:** `Scanner.jflex`
- **Purpose:** Breaks input string into tokens
- **Example:** `"3 + 4"` → `[NUMBER(3), PLUS, NUMBER(4)]`

### 2. **Syntax Analysis (Parsing)**
- **File:** `Parser.cup`
- **Purpose:** Validates grammar and builds parse tree
- **Grammar Rules:**
  ```
  expr → expr + expr
  expr → expr - expr
  expr → expr * expr
  expr → expr / expr
  expr → sin(expr)
  expr → cos(expr)
  expr → pow(expr, expr)
  expr → (expr)
  expr → NUMBER
  ```

### 3. **Semantic Analysis (Evaluation)**
- **Purpose:** Evaluates the parse tree to compute results
- **Strategy:** Bottom-up evaluation using semantic actions

### 4. **Error Handling**
- **Lexical Errors:** Illegal characters
- **Syntax Errors:** Invalid expressions
- **Semantic Errors:** Division by zero, invalid operations

---

## 🎨 UI Customization

### Color Scheme

The calculator uses a vibrant purple-pink gradient theme:

```css
/* Background Gradient */
background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%);

/* Operator Buttons */
background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);

/* Equals Button */
background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);

/* Accent Color */
color: #a78bfa; /* Purple for history results */
```

### Glassmorphism Effect

```css
.calculator {
    background: rgba(44, 44, 46, 0.85);
    backdrop-filter: blur(20px);
    -webkit-backdrop-filter: blur(20px);
    border: 1px solid rgba(255, 255, 255, 0.1);
    box-shadow: 0 20px 60px rgba(0, 0, 0, 0.5),
                0 0 0 1px rgba(255, 255, 255, 0.1) inset;
}
```

---

## 🔧 Extending the Calculator

### Adding New Functions

Want to add a new mathematical function? Here's how:

#### Example: Adding `abs(x)` (Absolute Value)

1. **Update Scanner.jflex:**
   ```jflex
   "abs"  { return symbol(sym.ABS); }
   ```

2. **Update Parser.cup:**
   ```cup
   terminal ABS;
   
   expr ::= ABS LPAREN expr:e RPAREN
            {: RESULT = Math.abs(e); :}
   ```

3. **Update calculator_ui.html:**
   ```html
   <button class="btn-function" onclick="addToExpression('abs(')">|x|</button>
   ```
   
   ```javascript
   function evaluateExpression(expr) {
       let jsExpr = expr
           // ... existing replacements ...
           .replace(/abs\(/g, 'Math.abs(');
       return eval(jsExpr);
   }
   ```

4. **Rebuild:**
   ```bash
   build.bat
   ```

---

## 📊 Performance

- **Lexical Analysis:** O(n) - Linear time complexity
- **Parsing:** O(n) - LR parsing with linear time
- **Evaluation:** O(n) - Bottom-up tree traversal
- **Memory:** O(n) - Parse stack and history storage

---

## 🐛 Troubleshooting

### Common Issues

**Issue:** Calculator buttons not working
- **Solution:** Make sure JavaScript is enabled in your browser

**Issue:** Scientific functions showing "Error"
- **Solution:** Ensure you're using parentheses correctly: `sin(30)` not `sin 30`

**Issue:** Build fails
- **Solution:** Check that Java JDK is installed and in PATH
  ```bash
  java -version
  javac -version
  ```

**Issue:** History not showing
- **Solution:** Perform at least one calculation by pressing `=`

---

## 📚 Learning Resources

### Compiler Construction
- [Dragon Book - Compilers: Principles, Techniques, and Tools](https://en.wikipedia.org/wiki/Compilers:_Principles,_Techniques,_and_Tools)
- [JFlex Documentation](https://jflex.de/manual.html)
- [CUP Manual](http://www2.cs.tum.edu/projects/cup/)

### Web Development
- [MDN Web Docs](https://developer.mozilla.org/)
- [CSS Tricks - Glassmorphism](https://css-tricks.com/glassmorphism/)
- [JavaScript Math Object](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Math)

---

## 🤝 Contributing

This is an educational project, but improvements are welcome!

### Ideas for Enhancement
- [ ] Add more scientific functions (factorial, combinations, etc.)
- [ ] Support for complex numbers
- [ ] Variable storage (memory functions)
- [ ] Graph plotting capability
- [ ] Unit conversion
- [ ] Export calculation history
- [ ] Multiple themes
- [ ] Mobile app version

---

## 📄 License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## 👨‍💻 Author

Created as a **Compiler Construction** course project demonstrating:
- Lexical analysis with JFlex
- Syntax analysis with CUP
- Modern web UI design
- Mathematical expression evaluation

---

## 🙏 Acknowledgments

- **JFlex Team** - For the excellent lexical analyzer generator
- **CUP Team** - For the powerful parser generator
- **macOS Design** - For UI inspiration
- **Modern Web Design Community** - For glassmorphism and gradient trends

---

## 📞 Support

If you have questions or need help:

1. Check the [DOCUMENTATION.md](DOCUMENTATION.md) for technical details
2. Review the [DEPLOYMENT.md](DEPLOYMENT.md) for deployment options
3. Open an issue on the project repository

---

## 🎯 Project Goals Achieved

✅ Implemented lexical analyzer using JFlex  
✅ Implemented parser using CUP  
✅ Handled operator precedence correctly  
✅ Supported scientific functions  
✅ Created beautiful, modern UI  
✅ Added calculation history  
✅ Implemented keyboard support  
✅ Comprehensive error handling  
✅ Full documentation  

---

<div align="center">

**Made with ❤️ using Compiler Construction principles**

⭐ Star this project if you found it helpful!

</div>
